#!/usr/bin/env bash
# check.sh: the build gate. Run it from anywhere:  bash build/check.sh
#
# It scans for damaged files, compiles every volume in volumes.json, extracts each
# book's feed and compares it with the recorded one, and checks the layout, the
# Hebrew mark order, the fonts, the captions and the page references.
#   --volume <slug>   check one book while you work on it
#   --only <name>,..  run named sections; --list prints the names
# A partial run is never the gate. Known, accepted layout findings are listed in
# tests/accepted-layout.json, each with its reason; anything else fails the run.
set -uo pipefail
SECTIONS=(
  nul
  git             # uncommitted churn is visible
  git_integrity
  presence
  compile
  resolver
  feed
  spread
  ink
  furniture
  lane_coverage
  geometry
  severance
  shofar_full
  content
  tofu
  markorder
  xref
  xref_resolver
  marker
  caption
  apostrophe
  bleed
  font
)
SECTIONS_READ_COMPILE="feed geometry severance shofar_full content xref_resolver marker lane_coverage font"
SECTIONS_BEFORE_LANE="nul git git_integrity presence"
while [ $# -gt 0 ]; do
  case "$1" in
    --volume)
      [ -n "${2:-}" ] || { echo "usage: bash build/check.sh --volume <slug>"; exit 2; }
      export CHECK_ONLY_VOLUME="$2"; shift 2 ;;
    --only)
      [ -n "${2:-}" ] || { echo "usage: bash build/check.sh --only <section>[,<section>...]"; exit 2; }
      export CHECK_ONLY_SECTIONS="$2"; shift 2 ;;
    --list)
      printf '%s
' "${SECTIONS[@]}"; exit 0 ;;
    *) break ;;
  esac
done
if [ -n "${CHECK_ONLY_SECTIONS:-}" ]; then
  for _ck_sec in ${CHECK_ONLY_SECTIONS//,/ }; do
    case " ${SECTIONS[*]} " in *" $_ck_sec "*) ;; *)
      echo "check.sh: no section named '$_ck_sec' -- bash build/check.sh --list names them"; exit 2 ;;
    esac
  done
fi
if [ -z "${CHECK_EXIT_HONEST:-}" ]; then
  _tally="${TMPDIR:-/tmp}/check-tally-$$.log"
  CHECK_EXIT_HONEST=1 bash "$0" "$@" 2>&1 | tee "$_tally"
  _rc=${PIPESTATUS[0]}
  _f=$(grep -cE "(^|[[:space:]])FAIL" "$_tally" || true)
  _o=$(grep -cE "(^|[[:space:]])OK" "$_tally" || true)
  _resid="$_f"
  _exreport=""
  if [ -f "$(dirname "$0")/tools/gate_exemptions.py" ]; then
    _exreport=$(python3 "$(dirname "$0")/tools/gate_exemptions.py" --log "$_tally" \
                  --exemptions "$(dirname "$0")/tests/accepted-layout.json" 2>&1)
    _r=$(printf '%s\n' "$_exreport" | sed -n 's/^RESIDUAL=//p' | tail -1)
    case "$_r" in ''|*[!0-9]*) _r="" ;; esac
    if [ -n "$_r" ]; then
      _resid="$_r"
      echo "== declared exemptions =="
      printf '%s\n' "$_exreport" | grep -v '^RESIDUAL='
    fi
  fi
  _exempted=$(( _f - _resid ))
  rm -f "$_tally"
  echo "== exit =="
  if [ "$_resid" -gt 0 ] && [ "$_rc" -eq 0 ]; then
    echo "   NOTE check/exit-honesty — the run returned 0 while printing $_resid unexempted"
    echo "        failure line(s). The exit code is forced nonzero (R-0803-508(1)); the"
    echo "        section that printed them did not set its own flag."
    _rc=1
  fi
  if [ "$_resid" -eq 0 ] && [ "$_rc" -ne 0 ] && [ "$_exempted" -gt 0 ]; then
    echo "   NOTE check/exit-honesty — no unexempted failure line printed, and the inner"
    echo "        run's own flag is attributed to the $_exempted exempted line(s) above"
    echo "        (R-0920-code-1). The exit is 0."
    _rc=0
  fi
  echo "   exit $_rc  ($_resid unexempted failure line(s), $_exempted exempted, $_o passing line(s), tallied from this run)"
  if [ -n "${CHECK_ONLY_SECTIONS:-}" ]; then
    echo "   PARTIAL RUN — only section(s) $CHECK_ONLY_SECTIONS${CHECK_ONLY_VOLUME:+ on $CHECK_ONLY_VOLUME} ran. This is not a gate result; the gate is: bash build/check.sh"
  elif [ -n "${CHECK_ONLY_VOLUME:-}" ]; then
    echo "   PARTIAL RUN — only $CHECK_ONLY_VOLUME was checked. This is not a gate result; the gate is: bash build/check.sh"
  fi
  exit $_rc
fi
cd "$(dirname "$0")"
fail=0
if [ -n "${CHECK_ONLY_VOLUME:-}" ]; then
  echo "== PARTIAL RUN (--volume $CHECK_ONLY_VOLUME) =="
  echo "   only $CHECK_ONLY_VOLUME is checked below. Not a gate result."
  if ! python3 -c "import tools.volumes as V; V.load()" 2>&1; then
    echo "   FAIL volume — '$CHECK_ONLY_VOLUME' is not a buildable slug in volumes.json"; exit 1
  fi
fi
if [ -n "${CHECK_ONLY_SECTIONS:-}" ]; then
  echo "== PARTIAL RUN (--only $CHECK_ONLY_SECTIONS) =="
  echo "   only those sections run below, plus what they read. Not a gate result."
fi

PAR=$(mktemp -d "${TMPDIR:-/tmp}/check-par-XXXXXX")
CHECK_JOBS="${CHECK_JOBS:-$(nproc 2>/dev/null || echo 2)}"
par_slot() {
  echo "$1" >> "$PAR/order"
  while [ "$(jobs -rp | wc -l)" -ge "$CHECK_JOBS" ]; do wait -n 2>/dev/null || break; done
}
pfail() { : > "$PAR/$slug.fail"; }
par_done() { : > "$PAR/$slug.done"; }
par_collect() {
  wait
  local s
  while IFS= read -r s; do
    [ -f "$PAR/$s.out" ] && cat "$PAR/$s.out"
    [ -f "$PAR/$s.fail" ] && fail=1
    if [ ! -f "$PAR/$s.done" ]; then
      echo "   FAIL fanout — $s: the per-volume job did not finish; its section above is incomplete"
      fail=1
    fi
  done < "$PAR/order"
  rm -f "$PAR"/*
}
volumes_tsv() {
  python3 - "$@" <<'PY'
import sys, tools.volumes
def field(v, name):
    f = v.get("feed") or {}
    if name == "allowance":
        return f.get("pageAllowance", "") or "-"
    if name == "allowlist":
        return ",".join(str(x) for x in f.get("folioAllowlist", [])) or "-"
    if name == "miId":
        return f.get("miId", "") or "-"
    return v[name]
for v in tools.volumes.load():
    print("\t".join(str(field(v, n)) for n in sys.argv[1:]))
PY
}
pdf_pages() {
  f="$1"; n=""
  if [ -f "$f" ]; then
    n=$(python3 tools/pdftext.py "$f" --count 2>/dev/null)
    case "$n" in ''|*[!0-9]*) n="" ;; esac
    if [ -z "$n" ] && command -v pdfinfo >/dev/null; then
      n=$(pdfinfo "$f" 2>/dev/null | awk '/^Pages/{print $2}')
      case "$n" in ''|*[!0-9]*) n="" ;; esac
    fi
  fi
  printf '%s' "$n"
}
restore_selector() {
  bash select-mi-shebeirach.sh >/dev/null 2>&1 || true
  bash select-reading-translations.sh >/dev/null 2>&1 || true
}
cleanup_exit() {
  restore_selector
  [ -n "${FEED_RUN_DIR:-}" ] && rm -rf "$FEED_RUN_DIR"
  return 0
}
PNGDIR=$(mktemp -d "${TMPDIR:-/tmp}/check-png-XXXXXX")
sec_nul() {
echo "== NUL scan =="
while IFS= read -r -u 9 f; do
  if grep -qaP '\x00' "$f" 2>/dev/null; then echo "NUL BYTES: $f"; fail=1; fi
done 9< <(
  find typst -name '*.typ' 2>/dev/null
  find .. -maxdepth 1 -name '*.md' 2>/dev/null
  find ../critiques ../planning ../research ../liturgy-map ../archive -name '*.md' 2>/dev/null
) </dev/null
[ $fail -eq 0 ] && echo "clean"
}
sec_git() {
echo "== git =="
git -C .. status --short | head -20
}
sec_git_integrity() {
echo "== git integrity =="
if [ -n "${CHECK_ONLY_VOLUME:-}" ]; then
  echo "   SKIP fsck — repo-wide, not about one volume; the full gate runs it (one-volume run)"
elif git -C .. fsck --no-dangling --no-progress >/tmp/fsck.out 2>&1; then
  echo "   OK   fsck — object database intact"
else
  echo "   FAIL fsck — object database reports errors:"
  sed 's/^/          /' /tmp/fsck.out; fail=1
fi
gitdir=$(git -C .. rev-parse --absolute-git-dir 2>/dev/null)
lock="$gitdir/index.lock"
if [ -e "$lock" ]; then
  age=$(( $(date +%s) - $(stat -c %Y "$lock" 2>/dev/null || echo 0) ))
  sz=$(stat -c %s "$lock" 2>/dev/null || echo '?')
  echo "   WARNING: $lock present (${sz}B, ~${age}s old) — if no git process is running this is stale residue; remove it before committing"
else
  echo "   OK   no index.lock"
fi
}
sec_presence() {
echo "== volume presence =="
python3 - <<'PY'
import tools.volumes as V
declared, buildable, gone = V.declared(), V.load(), V.absent()
print("   declared %d volume(s); buildable on this clone %d"
      % (len(declared), len(buildable)))
for slug, cdir, lane in gone:
    print("   SKIP %s — contentDir '%s' is absent (%s lane)." % (slug, cdir, lane))
    print("        Declared in volumes.json, content not in this clone, so every gate")
    print("        below skips it. That is a licence boundary, not a broken tree.")
if not gone:
    print("   OK   volumes/presence — every declared volume's content is on this clone")
PY
}
sec_compile() {
echo "== compile =="
bash select-mi-shebeirach.sh
bash select-reading-translations.sh
[ -x /tmp/typst-bin/typst ] || bash setup.sh >/dev/null

while IFS=$'\t' read -r -u 9 slug entry pdf; do
  [ -n "$slug" ] || continue
  echo "-- $slug ($entry) --"
  t0=$SECONDS
  if /tmp/typst-bin/typst compile --ignore-system-fonts --font-path fonts "$entry" "/tmp/check-$slug.pdf"; then
    dt=$((SECONDS - t0))
    pages=$(pdf_pages "/tmp/check-$slug.pdf")
    if [ -n "$pages" ]; then
      echo "   OK — ${pages} pages, ${dt}s"
    else
      echo "   FAIL — compiled in ${dt}s but NO page count could be measured"; fail=1
    fi
  else
    echo "   COMPILE FAILED"; fail=1
  fi
done 9< <(volumes_tsv slug entry pdf) </dev/null
}
sec_resolver() {
echo "== resolver gate (R-0803-402 — two services may share a section display name) =="
if out=$(/tmp/typst-bin/typst compile --root . --ignore-system-fonts --font-path fonts \
         tests/resolver-fixture.typ /tmp/resolver-fixture.pdf 2>&1); then
  echo "   OK   resolver/fixture — service-scoped resolution holds (tests/resolver-fixture.typ)"
else
  echo "   FAIL resolver/fixture — the service-scoping property no longer holds:"
  printf '%s\n' "$out" | sed 's/^/          /' | head -20; fail=1
fi
svc_bad=0
while IFS=$'\t' read -r -u 9 slug; do
  [ -n "$slug" ] || continue
  python3 tools/gate/services_bytematch.py "typst/editions/$slug.typ" "$slug" || svc_bad=1
done 9< <(volumes_tsv slug) </dev/null
[ "$svc_bad" -eq 0 ] || fail=1
}
sec_feed() {
echo "== feed gate (web-reader Phase-2 — 10-check consistency + licensing) =="
trap cleanup_exit EXIT

FEED_RUN_DIR="${TMPDIR:-/tmp}/check-feeds-$$"
mkdir -p "$FEED_RUN_DIR"
printf '#include "mi-shebeirach-placeholder.typ"\n' > typst/content/shared/mi-shebeirach.typ
printf '#include "mi-shebeirach-verses-public.typ"\n' > typst/content/shared/mi-shebeirach-verses.typ
printf '#import "reading-translations-public.typ": *\n' > typst/content/rosh-hashanah/reading-translations.typ
FEED_FORCE_WRITE_OK=1
if ! grep -qx '#include "mi-shebeirach-placeholder.typ"' typst/content/shared/mi-shebeirach.typ; then
  echo "   FAIL: could not force placeholder Mi Shebeirach for the feed gate (licensing guarantee broken)"
  fail=1; FEED_FORCE_WRITE_OK=0
fi
if ! grep -qx '#include "mi-shebeirach-verses-public.typ"' typst/content/shared/mi-shebeirach-verses.typ; then
  echo "   FAIL: could not force public Mi Shebeirach verses for the feed gate (licensing guarantee broken)"
  fail=1; FEED_FORCE_WRITE_OK=0
fi
if ! grep -qxF '#import "reading-translations-public.typ": *' typst/content/rosh-hashanah/reading-translations.typ; then
  echo "   FAIL: could not force public reading translations for the feed gate (the machzor's feed folios would describe a book CI cannot build)"
  fail=1; FEED_FORCE_WRITE_OK=0
fi

FEED_LICENSE_FINGERPRINT="r'fuat hanefesh ur'fuat haguf"

while IFS=$'\t' read -r -u 9 slug entry pdf allowance allowlist miId; do
  [ -n "$slug" ] || continue
  [ "$allowance" = "-" ] && allowance=""
  [ "$allowlist" = "-" ] && allowlist=""
  [ "$miId"      = "-" ] && miId=""
  echo "-- feed: $slug --"
  if [ "$FEED_FORCE_WRITE_OK" -eq 0 ]; then
    echo "   SKIP checks 1-10 — placeholder force-write assertion failed above (licensing guarantee broken)"
    continue
  fi
  feed="$FEED_RUN_DIR/feed-$slug.json"
  manifest="typst/editions/$slug.typ"
  golden="tests/golden/$slug-feed.golden.json"
  if [ ! -f "$golden" ]; then
    echo "   SKIP feed checks 1-10 — no golden fixture ($golden); $slug not yet in the web-reader feed pipeline (11/identity is NOT skipped: it runs for every volume in the content gate below)"
    continue
  fi
  policy="tests/layer-policy.json"
  if ! /tmp/typst-bin/typst compile --font-path fonts "$entry" "/tmp/feedpdf-$slug.pdf" \
        >/dev/null 2>"/tmp/feedpdf-$slug.err"; then
    echo "   FAIL feed/pages — the forced-public tree does not compile for $slug:"
    sed 's/^/          /' "/tmp/feedpdf-$slug.err"; fail=1; continue
  fi
  pages=$(pdf_pages "/tmp/feedpdf-$slug.pdf")
  if [ -z "$pages" ]; then
    echo "   FAIL feed/pages — no page count for $slug; refusing to validate folios against a guess"
    fail=1; continue
  fi
  livepages=$(pdf_pages "/tmp/check-$slug.pdf")
  if [ -n "$livepages" ] && [ "$livepages" != "$pages" ]; then
    echo "   NOTE feed/pages — $slug: the feed lane is the $pages-page PUBLIC book; this"
    echo "        machine's licensed build is $livepages pages. Both are correct; the"
    echo "        fixture and every folio below describe the public one, which is what CI"
    echo "        builds. (Licensed axes: Mi Shebeirach setting, JPS reading translations.)"
  fi

  if python3 tools/extract_feed.py --entry "$entry" --slug "$slug" \
       --volume-json volumes.json --git-sha "$(git -C .. rev-parse --short HEAD)" \
       --pages "$pages" --built-at "check.sh" --lane public --typst /tmp/typst-bin/typst \
       --font-path fonts --out "$feed" >/dev/null 2>"/tmp/feed-$slug.err"; then
    echo "   OK   1/query-parses — feed extracted from placeholder tree"
  else
    echo "   FAIL 1/query-parses — extractor exited non-zero (unmapped func or query failure):"
    sed 's/^/          /' "/tmp/feed-$slug.err"; fail=1; continue
  fi

  if python3 tools/gate/feed_checks.py "$feed" "$manifest" "$policy" "$golden" \
        "$allowance" "$allowlist" "$FEED_LICENSE_FINGERPRINT" "$miId"
  then :; else fail=1; fi   # non-zero rc from the checks python => a check FAILED

  if python3 tools/validate_feed.py "$feed" >/dev/null 2>"/tmp/feed-$slug.schema.err"; then
    echo "   OK   9/schema — validate_feed.py passed"
  else
    echo "   FAIL 9/schema — validate_feed.py reported errors:"
    sed 's/^/          /' "/tmp/feed-$slug.schema.err"; fail=1
  fi

  norm="/tmp/feed-$slug.norm.json"
  if python3 tools/normalize_feed.py "$golden" "$feed" "$norm" --strict-keys 2>"/tmp/feed-$slug.norm.err"; then
    if cmp -s "$norm" "$golden"; then
      echo "   OK   10/golden-bytes — extracted feed byte-identical to the golden (glyph-level)"
    else
      echo "   FAIL 10/golden-bytes — feed differs from the golden at BYTE level (checks 6-7 count only, and cannot see this):"
      python3 tools/normalize_feed.py --summary "$golden" "$norm" | sed 's/^/          /'
      echo "          If every difference above traces to a Daniel-ruled wave, re-baseline"
      echo "          deliberately and commit the golden in the SAME commit as the change:"
      echo "            bash build/tools/regold-feed.sh $slug --write"
      fail=1
    fi
  else
    echo "   FAIL 10/golden-bytes — could not normalize the extracted feed against the golden:"
    sed 's/^/          /' "/tmp/feed-$slug.norm.err"; fail=1
  fi
done 9< <(volumes_tsv slug entry pdf allowance allowlist miId) </dev/null

restore_selector
if ! grep -q 'mi-shebeirach' typst/content/shared/mi-shebeirach.typ \
   || ! grep -q 'reading-translations' typst/content/rosh-hashanah/reading-translations.typ; then
  echo "   FAIL feed/restore — a selector did not come back after the feed gate; every"
  echo "        gate below would measure the wrong lane. Run: bash select-mi-shebeirach.sh"
  echo "        && bash select-reading-translations.sh"
  fail=1
fi
}

sec_spread() {
echo "== spread-integrity gate (SPREAD-1 verso+<=2pp for spread:true; SPREAD-9 scene opener + turn-at-the-blast) =="
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  echo "-- spread: $slug --"
  if ! python3 tools/check_spread.py --entry "$entry" --slug "$slug" \
        --manifest "typst/editions/$slug.typ" \
        --typst /tmp/typst-bin/typst --font-path fonts; then
    fail=1
  fi
done 9< <(volumes_tsv slug entry) </dev/null
}

sec_ink() {
echo "== ink gate (R-0803-233/R-0803-236 — no page of any volume ships near-blank) =="
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  if ! python3 tools/ink_gate.py --entry "$entry" --slug "$slug" \
        --typst /tmp/typst-bin/typst --font-path fonts --png-dir "$PNGDIR"; then
    fail=1
  fi
done 9< <(volumes_tsv slug entry) </dev/null
}

sec_furniture() {
echo "== furniture-only page gate (R-0803-400 census · R-0803-407 P2b teeth) =="
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  python3 tools/furniture_scan.py --entry "$entry" --slug "$slug" \
      --typst /tmp/typst-bin/typst --font-path fonts --png-dir "$PNGDIR" \
      --allowlist tests/furniture-allowlist.json || fail=1
done 9< <(volumes_tsv slug entry) </dev/null
}

sec_lane_coverage() {
echo "== lane-coverage gate (R-0803-450(7) — the second, PUBLIC-lane compile) =="
bash tools/lane_coverage.sh || fail=1
}

sec_geometry() {
echo "== page-geometry gates (R-0803-252.3a footnote tail/orphan · R-0803-324/-332 overflow) =="
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  par_slot "$slug"
  (
  python3 tools/footnote_tail_gate.py --entry "$entry" --slug "$slug" \
      --pdf "/tmp/check-$slug.pdf" --typst /tmp/typst-bin/typst --font-path fonts \
      --exempt-file tests/geometry-allowlist.json || pfail
  ovex=$(python3 - "$slug" <<'PY'
import json, sys
try:
    al = json.load(open("tests/geometry-allowlist.json", encoding="utf-8"))
except FileNotFoundError:
    al = {}
ent = (al.get("overflow") or {}).get(sys.argv[1]) or {}
print(",".join(str(x) for x in (ent.get("phys") or [])))
PY
)
  if [ -n "$ovex" ]; then
    python3 tools/overflow.py "/tmp/check-$slug.pdf" --allow-phys "$ovex" || pfail
  else
    python3 tools/overflow.py "/tmp/check-$slug.pdf" || pfail
  fi
  par_done
  ) > "$PAR/$slug.out" 2>&1 &
done 9< <(volumes_tsv slug entry) </dev/null
par_collect
}

sec_severance() {
echo "== severance gate (R-0803-458(10) — the other two thirds of R-0803-190) =="
while IFS=$'	' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  par_slot "$slug"
  (
  hdr_ex=""
  case "$slug" in
    shabbat-shacharit) sev_ex="amidah.modim@shabbat-maariv=R-0803-507(3)" ;;
    shirei-tshuvah) sev_ex="amidah.untaneh-tokef@rh-shacharit=R-0803-532" ;;
    *) sev_ex="" ;;
  esac
  python3 tools/severance_gate.py --entry "$entry" --slug "$slug" \
      --pdf "/tmp/check-$slug.pdf" --typst /tmp/typst-bin/typst --font-path fonts \
      --enforce-severance --exempt-severance-units "$sev_ex"       --exempt-header-folios "$hdr_ex" || pfail
  par_done
  ) > "$PAR/$slug.out" 2>&1 &
done 9< <(volumes_tsv slug entry) </dev/null
par_collect
}

sec_shofar_full() {
echo "== shofar-full gate (R-0803-225/R-0803-236 — the preserved cut text must still compile) =="
sfslug="shirei-tshuvah"
sfentry=$(volumes_tsv slug entry | awk -F'\t' -v s="$sfslug" '$1 == s { print $2 }')
if [ -z "$sfentry" ]; then
  echo "   SKIP shofar-full — shirei-tshuvah not in volumes.json"
else
  sftmp=$(mktemp -d)
  cp -R typst "$sftmp/typst"
  if python3 - "$sftmp/typst/editions/$sfslug.typ" <<'PY'
import pathlib, sys
p = pathlib.Path(sys.argv[1])
s = p.read_text(encoding="utf-8")
anchor = "#let EDITION=(\n"
if s.count(anchor) != 1:
    sys.exit(f"EDITION anchor count {s.count(anchor)} != 1 in {p}")
p.write_text(s.replace(anchor, anchor + '  "shofar-full": true,\n', 1), encoding="utf-8")
PY
  then
    sfbase=$(pdf_pages "/tmp/check-$sfslug.pdf")
    if /tmp/typst-bin/typst compile --ignore-system-fonts --font-path fonts \
         "$sftmp/$sfentry" "$sftmp/flagged.pdf" >/dev/null 2>&1; then
      sfpages=$(pdf_pages "$sftmp/flagged.pdf")
      if [ -z "$sfpages" ] || [ -z "$sfbase" ]; then
        echo "   FAIL shofar-full/count — could not measure both page counts"; fail=1
      elif [ "$sfpages" -gt "$sfbase" ]; then
        echo "   OK   shofar-full — flagged build compiles and prints the preserved text: ${sfpages}pp vs ${sfbase}pp default (+$((sfpages - sfbase)))"
      else
        echo "   FAIL shofar-full/silent — flagged build is ${sfpages}pp, default ${sfbase}pp: the preserved cut text no longer prints (R-0803-225)"; fail=1
      fi
    else
      echo "   FAIL shofar-full/compile — the flagged branch does not compile (R-0803-225: a branch nothing compiles rots too)"; fail=1
    fi
  else
    echo "   FAIL shofar-full/anchor — could not set the flag on the manifest copy"; fail=1
  fi
  rm -rf "$sftmp"
fi
}

sec_content() {
echo "== content gate (MEMO-2 — scaffold language, content floor, required units) =="
if ! python3 tools/scaffold_scan.py ${SCAFFOLD_STRICT:+--strict}; then fail=1; fi
if ! python3 tools/lexicon_scan.py ${LEXICON_STRICT:+--strict}; then fail=1; fi
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  echo "-- content: $slug --"
  feed="$FEED_RUN_DIR/feed-$slug.json"
  if [ ! -f "$feed" ]; then
    pages=$(pdf_pages "/tmp/check-$slug.pdf")
    if [ -z "$pages" ]; then
      echo "   FAIL content/pages — no page count for $slug; refusing to bake a guess into the feed"
      fail=1; continue
    fi
    if ! python3 tools/extract_feed.py --entry "$entry" --slug "$slug" \
         --volume-json volumes.json --git-sha "$(git -C .. rev-parse --short HEAD)" \
         --pages "$pages" --built-at "check.sh" --lane public --typst /tmp/typst-bin/typst \
         --font-path fonts --out "$feed" >/dev/null 2>"/tmp/content-$slug.err"; then
      echo "   FAIL content/extract — feed extraction failed:"
      sed 's/^/          /' "/tmp/content-$slug.err"; fail=1; continue
    fi
  fi
  if ! python3 tools/content_gate.py --slug "$slug" --feed "$feed" \
       --floors tests/content-floor.json --required tests/required-units.json \
       ${CONTENT_FLOOR_UPDATE:+--update}; then
    fail=1
  fi

done 9< <(volumes_tsv slug entry) </dev/null
}

sec_tofu() {
echo "== tofu gate (TOFU-1/TOFU-2 — cantillated Hebrew set in a face that has no ta'amim) =="
if ! python3 tools/tofu_scan.py ${TOFU_STRICT:+--strict}; then fail=1; fi
}

sec_markorder() {
echo "== mark-order gate (R-0803-502(4) — Hebrew points arriving in the wrong order) =="
if ! python3 tools/markorder_scan.py --baseline tests/markorder-baseline.json; then fail=1; fi
}

sec_xref() {
echo "== xref gate (R-0802-4/R-0802-5 — a printed cross-reference that promises a page the book lacks) =="
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  par_slot "$slug"
  (
  echo "-- xref: $slug --"
  if ! python3 tools/xref_scan.py --entry "$entry" --slug "$slug" \
        --allowlist tests/xref-allowlist.json \
        --typst /tmp/typst-bin/typst --font-path fonts; then
    pfail
  fi
  par_done
  ) > "$PAR/$slug.out" 2>&1 &
done 9< <(volumes_tsv slug entry) </dev/null
par_collect
}

sec_xref_resolver() {
echo "== xref-resolver gate (R-0803-252.3b — a pointer that resolves cleanly to the WRONG page) =="
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  par_slot "$slug"
  (
  echo "-- xref-resolver: $slug --"
  if ! python3 tools/xref_gate.py --entry "$entry" --slug "$slug" \
        --edition "typst/editions/$slug.typ" \
        --allowlist tests/xref-gate-allowlist.json \
        --pdf "/tmp/check-$slug.pdf" \
        --typst /tmp/typst-bin/typst --font-path fonts; then
    pfail
  fi
  par_done
  ) > "$PAR/$slug.out" 2>&1 &
done 9< <(volumes_tsv slug entry) </dev/null
par_collect
}

sec_marker() {
echo "== marker gate (R-0803-01/R-0803-02 — internal vocabulary printing to the congregation) =="
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  echo "-- marker: $slug --"
  if ! python3 tools/marker_scan.py --slug "$slug" \
        --pdf "/tmp/check-$slug.pdf" --entry "$entry" \
        --allowlist tests/marker-allowlist.json \
        --typst /tmp/typst-bin/typst --font-path fonts; then
    fail=1
  fi
done 9< <(volumes_tsv slug entry) </dev/null
}

sec_caption() {
echo "== caption gate (CAPTIONS.md is the source of truth for every wired _captions dict) =="
if ! python3 tools/caption_scan.py; then
  fail=1
fi
}

sec_apostrophe() {
echo "== apostrophe gate (01_STYLE_GUIDE.md:100 — one glyph in transliteration, furniture and display) =="
if ! python3 tools/apostrophe_census.py --gate; then
  fail=1
fi
}

sec_bleed() {
echo "== bleed gate (PB-1/R-0803-155 — the press form declares its trim AND bleeds its ink) =="
bleedtmp=$(mktemp -d)
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  par_slot "$slug"
  (
  if /tmp/typst-bin/typst compile --ignore-system-fonts --input bleed=1 --font-path fonts "$entry" \
       "$bleedtmp/$slug.pdf" >/dev/null 2>&1 \
     && python3 tools/bleed_postprocess.py "$bleedtmp/$slug.pdf" >/dev/null; then
    python3 tools/bleed_gate.py "$bleedtmp/$slug.pdf" || pfail
  else
    echo "   FAIL bleed/compile — $slug: press form did not compile or stamp"; pfail
  fi
  par_done
  ) > "$PAR/$slug.out" 2>&1 &
done 9< <(volumes_tsv slug entry) </dev/null
par_collect
rm -rf "$bleedtmp"
rm -rf "$PNGDIR"
}

sec_font() {
echo "== font gate (FONT-1/R-0803-161 — every glyph from a font this repo owns) =="
python3 tools/font_gate.py /tmp/check-*.pdf --fonts fonts || fail=1
}

CHECK_RUN=" ${SECTIONS[*]} "
if [ -n "${CHECK_ONLY_SECTIONS:-}" ]; then
  CHECK_RUN=" ${CHECK_ONLY_SECTIONS//,/ } "
  for _ck_sec in $SECTIONS_READ_COMPILE; do
    case "$CHECK_RUN" in *" compile "*) break ;; *" $_ck_sec "*) CHECK_RUN="$CHECK_RUN compile " ;; esac
  done
  case "$CHECK_RUN" in
    *" compile "*) ;;
    *) for _ck_sec in ${CHECK_ONLY_SECTIONS//,/ }; do
         case " $SECTIONS_BEFORE_LANE " in *" $_ck_sec "*) ;; *)
           bash select-mi-shebeirach.sh >/dev/null 2>&1
           bash select-reading-translations.sh >/dev/null 2>&1
           [ -x /tmp/typst-bin/typst ] || bash setup.sh >/dev/null
           break ;;
         esac
       done ;;
  esac
  case "$CHECK_RUN" in *" feed "*) ;; *" content "*)
    FEED_RUN_DIR="${TMPDIR:-/tmp}/check-feeds-$$"; mkdir -p "$FEED_RUN_DIR"; trap cleanup_exit EXIT ;;
  esac
  echo "   running: $(for _ck_sec in "${SECTIONS[@]}"; do case "$CHECK_RUN" in *" $_ck_sec "*) printf '%s ' "$_ck_sec" ;; esac; done)"
fi
_ck_us() {  # wall clock in microseconds
  local t="${EPOCHREALTIME:-}"
  if [ -n "$t" ]; then t="${t/./}"; t="${t/,/}"; else t=$(( SECONDS * 1000000 )); fi
  printf '%s' "$t"
}
CHECK_TIMES=()
for _ck_sec in "${SECTIONS[@]}"; do
  case "$CHECK_RUN" in *" $_ck_sec "*) ;; *) continue ;; esac
  _ck_t0=$(_ck_us)
  "sec_$_ck_sec"
  CHECK_TIMES+=("$_ck_sec $(( $(_ck_us) - _ck_t0 ))")
done
rm -rf "$PNGDIR"   # the bleed section removes it; a partial run may not reach that section

echo "== timings =="
_ck_tot=0
for _ck_row in "${CHECK_TIMES[@]}"; do
  _ck_d=${_ck_row##* }; _ck_tot=$(( _ck_tot + _ck_d ))
  printf '   %-15s %4d.%ds\n' "${_ck_row%% *}" $(( _ck_d / 1000000 )) $(( _ck_d / 100000 % 10 ))
done
printf '   %-15s %4d.%ds\n' "(all sections)" $(( _ck_tot / 1000000 )) $(( _ck_tot / 100000 % 10 ))
exit $fail

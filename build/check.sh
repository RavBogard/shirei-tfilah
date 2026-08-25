#!/usr/bin/env bash
# One-command integrity gate. Run after ANY edit wave, before calling work done:
#   bash build/check.sh
# 1) NUL-byte scan of all .typ sources (catches the FUSE-mount truncation failure mode)
# 2) git status summary (uncommitted churn is visible, whole-file rewrites show as huge diffs)
# 3) clean full-book compile with page count
set -uo pipefail
# R-0803-508(1) (Daniel, 2026-08-21): THE EXIT CODE REFLECTS THE FAIL POPULATION.
# On 2026-08-21 this gate printed SEVEN FAIL lines and exited 0. `fail=1` has to be set by
# hand at every failing site, and roughly a dozen sites print a FAIL line without setting
# it -- so `exit $fail` reported the failures somebody remembered to wire, not the failures
# the run actually found. CI, hooks and every "the gate is green" claim read that number.
#
# The fix does not depend on auditing thirty call sites and never regressing: the script
# re-runs itself once, tees its own output, and TALLIES ITS OWN FAIL LINES. If any FAIL line
# printed, the exit is nonzero no matter what `fail` says. A site that forgets `fail=1` is
# now merely untidy instead of silent. The tally uses the same convention every report of
# this gate uses -- the token FAIL at a line start or after whitespace -- and stderr is
# folded in so a failure written there counts too.
#
# Ruled exemptions are unaffected BY CONSTRUCTION: a gate whose own contract exempts a row
# prints that row without the token FAIL (severance's S/returned ruled rows, the report-only
# licensed lane), so they are OK-class here exactly as their own sections intend.
#
# The summary line deliberately says "failure line(s)" and not "FAIL": this script's output
# is itself tallied with a FAIL/OK grep, and a summary containing either token would add a
# phantom line to every count taken downstream.
if [ -z "${CHECK_EXIT_HONEST:-}" ]; then
  _tally="${TMPDIR:-/tmp}/check-tally-$$.log"
  CHECK_EXIT_HONEST=1 bash "$0" "$@" 2>&1 | tee "$_tally"
  _rc=${PIPESTATUS[0]}
  _f=$(grep -cE "(^|[[:space:]])FAIL" "$_tally" || true)
  _o=$(grep -cE "(^|[[:space:]])OK" "$_tally" || true)
  rm -f "$_tally"
  echo "== exit =="
  if [ "$_f" -gt 0 ] && [ "$_rc" -eq 0 ]; then
    echo "   NOTE check/exit-honesty — the run returned 0 while printing $_f failure"
    echo "        line(s). The exit code is forced nonzero (R-0803-508(1)); the section that"
    echo "        printed them did not set its own flag."
    _rc=1
  fi
  echo "   exit $_rc  ($_f failure line(s), $_o passing line(s), tallied from this run)"
  exit $_rc
fi
cd "$(dirname "$0")"
fail=0
echo "== NUL scan =="
# BUILDPDFS-1 / R-0803-162: every `while read` loop below takes its volume list on
# fd 9, not stdin, and its body runs with stdin detached. A child that inherits the
# loop's stdin and reads it to EOF ends the loop after ONE item, silently, exit 0 —
# which is exactly what `python.exe` did to build-pdfs.sh. Both halves are required:
# fd 9 alone leaves such a child blocking on the script's own stdin. Keep the form.
while IFS= read -r -u 9 f; do
  if grep -qP '\x00' "$f" 2>/dev/null; then echo "NUL BYTES: $f"; fail=1; fi
done 9< <(
  find typst -name '*.typ' 2>/dev/null
  find .. -maxdepth 1 -name '*.md' 2>/dev/null
  find ../critiques ../planning ../research ../worklog ../liturgy-map -name '*.md' 2>/dev/null
) </dev/null
[ $fail -eq 0 ] && echo "clean"
echo "== baton =="
# Two-surface protocol (CLAUDE.md): warn — never block — if the other surface
# holds an open claim; Daniel arbitrates lane conflicts, tooling only surfaces them.
# Lane-aware (AR-7): only an OPEN cowork row whose scope/paths touch build/ can
# conflict with a build/** wave — Cowork's planning/ + research/ lanes are disjoint.
if [ -f ../STATUS.md ] && grep -iqE '\|\s*cowork\s*\|.*build/.*\|\s*open\s*\|' ../STATUS.md; then
  echo "WARNING: open cowork claim overlapping build/ in STATUS.md — check lane before committing:"
  grep -iE '\|\s*cowork\s*\|.*build/.*\|\s*open\s*\|' ../STATUS.md
else
  echo "no conflicting build/ claims"
fi
echo "== git =="
git -C .. status --short | head -20
echo "== git integrity =="
# R-1 (PROJECT-REVIEW 2026-07-19): the gate absorbs the integrity checks Code's
# /resume ritual used to do by hand, so a one-surface workflow keeps the same
# guarantees before any commit.
# (1) fsck — catches object-database corruption (the FUSE-mount truncation failure
# mode at the object level, beyond the source-file NUL scan). Read-only; a genuine
# error blocks the gate. --no-dangling suppresses the harmless unreachable-object
# noise so only real corruption surfaces.
if git -C .. fsck --no-dangling --no-progress >/tmp/fsck.out 2>&1; then
  echo "   OK   fsck — object database intact"
else
  echo "   FAIL fsck — object database reports errors:"
  sed 's/^/          /' /tmp/fsck.out; fail=1
fi
# (2) stale index.lock — a zero-byte .git/index.lock with no live git process is
# crashed-session residue that silently blocks every commit. WARN + surface size/age
# (like the baton check, this gate surfaces, never mutates the repo — the acting
# surface confirms no git is running, then removes it before committing).
gitdir=$(git -C .. rev-parse --absolute-git-dir 2>/dev/null)
lock="$gitdir/index.lock"
if [ -e "$lock" ]; then
  age=$(( $(date +%s) - $(stat -c %Y "$lock" 2>/dev/null || echo 0) ))
  sz=$(stat -c %s "$lock" 2>/dev/null || echo '?')
  echo "   WARNING: $lock present (${sz}B, ~${age}s old) — if no git process is running this is stale residue; remove it before committing"
else
  echo "   OK   no index.lock"
fi
echo "== compile =="
# AR-5: compile every volume declared in build/volumes.json (currently one — the
# evening book). Per-volume page count + wall-clock, so the gate scales to N books
# with no edit. Entry/pdf paths in volumes.json are build/-relative.
bash select-mi-shebeirach.sh   # refresh Mi Shebeirach selector before compiling
[ -x /tmp/typst-bin/typst ] || bash setup.sh >/dev/null

# Page count: tools/pdftext.py (vendored, pure stdlib) with pdfinfo as a fallback.
#
# This gate used to read every page count through `pdfinfo` alone, and poppler is
# NOT installed in the sandbox this repo is built in. The missing "— N pages"
# report was the visible half. The other half was worse: two call sites below
# substituted a FABRICATED default — `pages=72` for the feed gate, `pages=0` for
# the content gate — and handed it to extract_feed.py as `--pages`, so a gate that
# validates folio numbers AGAINST the page count was validating them against a
# guess. It happened to be right only because the evening book is 72pp, and W10
# is the wave that moves it.
#
# pdftext.py already walks the page tree for the marker gate, so an exact count
# costs no new dependency. If NEITHER instrument can produce one, that is a
# failure and not a default — the standing lesson from the pdftext q/Q bug is that
# a gate must never report a number it did not measure.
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
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json")):
    print(f'{v["slug"]}\t{v["entry"]}\t{v["pdf"]}')
PY
) </dev/null
echo "== resolver gate (R-0803-402 — two services may share a section display name) =="
# The property this gate holds is the one WAVE-A2 spends: a `sec:` reference from a
# content file reaches the section of ITS OWN service, so a display name may repeat
# across services and the "Ma'ariv · " prefixes can come off the page. It cannot be
# proven on a shipped volume, because no shipped manifest can express the collision --
# they avoid it by spelling it away, which is the thing being removed. So it is proven
# on a fixture: tests/resolver-fixture.typ is a five-section, two-service stand-in
# edition whose assertions ARE the property, including the other direction (unscoped
# lookup keeps the pre-fix behaviour that keeps single-service volumes byte-identical).
# unit-lookup and service-of are pure functions of an edition dict, so this costs one
# sub-second compile and touches no volume: nothing here can move a printed byte.
if out=$(/tmp/typst-bin/typst compile --root . --ignore-system-fonts --font-path fonts \
         tests/resolver-fixture.typ /tmp/resolver-fixture.pdf 2>&1); then
  echo "   OK   resolver/fixture — service-scoped resolution holds (tests/resolver-fixture.typ)"
else
  echo "   FAIL resolver/fixture — the service-scoping property no longer holds:"
  printf '%s\n' "$out" | sed 's/^/          /' | head -20; fail=1
fi
# ---- _services[].sections must agree with _units, byte for byte (R-0803-407 P2c) ----
# Both directions, and they are different hazards.
#
# FORWARD (a service names a section the registry does not have): book.typ already fails
# LOUDLY on this -- service-map asserts -- so it cannot ship. What it cannot catch is
# APOSTROPHE DRIFT, because service-map folds U+2019 to "'" on both sides before matching,
# exactly as this gate's own parser did. A curly/straight divergence therefore resolves
# today and is invisible in every report, which means the manifest is free to say the same
# section name two different ways and stay green. This asserts the un-folded bytes, so the
# two spellings converge and can never quietly diverge again.
#
# REVERSE (a registry section no service claims): nothing anywhere catches this, and it is
# the silent one. service-of returns none for such a section, and every page of it loses
# its service word from the rail -- no error, no warning, just a rail that says less than
# it should. Measured 2026-08-17: the machzor claims all 15 of its sections exactly once,
# so 0 is the true baseline and not an accident of tolerance. Volumes with no services
# layer at all (the evening, the morning book) are vacuously fine and say so.
svc_bad=0
while IFS=$'\t' read -r -u 9 slug; do
  [ -n "$slug" ] || continue
  python3 - "typst/editions/$slug.typ" "$slug" <<'PY' || svc_bad=1
import re, sys
from collections import Counter
path, slug = sys.argv[1], sys.argv[2]
raw = open(path, encoding="utf-8").read()
# line comments only -- the same crude strip the rest of this gate uses; a "//" inside a
# quoted string would be mangled, and none of these manifests has one (asserted below by
# the counts coming out non-zero for the volume that has services).
src = "\n".join(l if l.find("//") < 0 else l[:l.find("//")] for l in raw.splitlines())
ub = re.search(r'#let _units=\((.*?)\n\)\n', src, re.S)
sec = re.findall(r'\(name:"([^"]*)"', ub.group(1)) if ub else []
sb = re.search(r'#let _services=\((.*?)\n\)\n', src, re.S)
if not sb:
    print(f"   OK   services/byte-match — {slug}: no services layer ({len(sec)} section(s)); "
          f"every section maps to the volume, which is what a single-service book means")
    raise SystemExit(0)
entries, errs = [], []
for sm in re.finditer(r'\(name:"([^"]*)"[^)]*?sections:\((.*?)\)\)', sb.group(1), re.S):
    for want in re.findall(r'"([^"]*)"', sm.group(2)):
        entries.append((sm.group(1), want))
        if want not in sec:
            near = [n for n in sec if n.replace("’", "'") == want.replace("’", "'")]
            errs.append(f"service {sm.group(1)!r} lists {want!r} — "
                        + (f"the registry spells it {near[0]!r} (apostrophe drift: this "
                           f"resolves today only because service-map folds U+2019, and it "
                           f"must not depend on that)" if near
                           else "no section of that name in the registry"))
claimed = Counter(w for _s, w in entries)
have = Counter(sec)
unclaimed = sorted({n for n in sec if claimed[n] < have[n]})
if unclaimed:
    errs.append(f"section(s) claimed by no service: {unclaimed} — service-of() returns none "
                f"for these and their pages lose the service word from the rail, silently")
over = sorted({w for w in claimed if claimed[w] > have[w]})
if over:
    errs.append(f"section name(s) claimed more often than the registry has them: {over}")
if errs:
    print(f"   FAIL services/byte-match — {slug}:")
    for e in errs:
        print(f"          - {e}")
    raise SystemExit(1)
print(f"   OK   services/byte-match — {slug}: {len(entries)} service→section entry(ies) "
      f"match a _units name byte-exactly, all {len(sec)} section(s) claimed exactly once")
PY
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json")):
    print(v["slug"])
PY
) </dev/null
[ "$svc_bad" -eq 0 ] || fail=1
echo "== feed gate (web-reader Phase-2 — 10-check consistency + licensing) =="
# The reader feed is extracted with `typst query <ss-feed>` and checked for
# structural consistency with the manifest, the golden fixture, and the schema.
# ALL feed checks run against the PUBLIC (placeholder) Mi Shebeirach feed,
# regardless of whether the gitignored licensed local file is present on this
# machine — the golden is placeholder-based and the licensing check guards the
# PUBLIC feed. We force the placeholder include here and RESTORE the active
# selector (which prefers the local file if it exists) on ANY exit via a trap,
# so Daniel's working tree is never left pointing at the placeholder.
#
# R-0803-407 (P1, 2026-08-17): the same doctrine now covers the SECOND licensed axis.
# select-reading-translations.sh prefers the gitignored JPS Tanakh (Gender-Sensitive
# Edition) text whenever it is present, and that text PAGINATES the machzor: 263 pages
# with it, 259 without. The licensed translations never reach the feed (measured — the
# two Torah Reading units carry rubrics and CRC's own teaching English), so this was
# never a text-leak; it was a folio divergence, and a fatal one for a fixture, because
# every block in a golden records a folio and CI runs this gate on a checkout with no
# licensed file. Forcing the public lane here is what lets ONE committed machzor golden
# be right on Daniel's machine and on CI at the same time.
restore_selector() {
  bash select-mi-shebeirach.sh >/dev/null 2>&1 || true
  bash select-reading-translations.sh >/dev/null 2>&1 || true
}
trap restore_selector EXIT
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
# -qxF, not -qx: this selector line ends in a literal `*`, which BRE reads as a
# quantifier — the guard would never match and would condemn a clean tree.
if ! grep -qxF '#import "reading-translations-public.typ": *' typst/content/rosh-hashanah/reading-translations.typ; then
  echo "   FAIL: could not force public reading translations for the feed gate (the machzor's feed folios would describe a book CI cannot build)"
  fail=1; FEED_FORCE_WRITE_OK=0
fi

# --- book-specific pagination policy (per-volume, declared in volumes.json `feed`) ---
# Each gated volume carries a `feed` block: `pageAllowance` (max feed folio is <
# total pages — the tail carries no folio-numbered block: back matter / print-only
# spacers), `folioAllowlist` (interior blank spacer folios before a newpage opener /
# Kiddush, carrying no feed block), and optional `miId` (the Mi Shebeirach unit id
# for the licensing check — absent volumes skip CHECK 8). These are read per-volume
# inside the loop below (argv to the checks-python), NOT hardcoded here, so the gate
# fans out over volumes.json like the compile + spread gates (AR-5 / roadmap BET-4).
# Distinctive classical-formula phrase from mi-shebeirach-placeholder.typ (stanza
# tr, feed-present). Belt-and-suspenders: since we forced the placeholder, the
# licensed setting structurally cannot be in the feed; we additionally assert the
# placeholder text IS present. (We never hardcode the licensed text — we do not
# have it; force-placeholder + placeholder-presence is a strictly stronger
# guarantee than a licensed-fingerprint denylist.)
FEED_LICENSE_FINGERPRINT="r'fuat hanefesh ur'fuat haguf"

while IFS=$'\t' read -r -u 9 slug entry pdf allowance allowlist miId; do
  [ -n "$slug" ] || continue
  # C2 (2026-08-15): tab IS an IFS-whitespace character, so bash collapses a run
  # of them and an EMPTY field does not survive `read` -- it silently shifts every
  # field after it left. Found by emptying folioAllowlist as a measurement probe:
  # miId slid into $allowlist, CHECK 5 died on int("concluding.mi-shebeirach-…"),
  # checks 5-8 vanished from the report, and CHECK 8 -- the licensed-text guard --
  # would have run against an empty id. The emitter below writes "-" for every
  # empty field so the shape is fixed; these three lines put the empties back.
  [ "$allowance" = "-" ] && allowance=""
  [ "$allowlist" = "-" ] && allowlist=""
  [ "$miId"      = "-" ] && miId=""
  echo "-- feed: $slug --"
  if [ "$FEED_FORCE_WRITE_OK" -eq 0 ]; then
    echo "   SKIP checks 1-10 — placeholder force-write assertion failed above (licensing guarantee broken)"
    continue
  fi
  feed="/tmp/feed-$slug.json"
  manifest="typst/editions/$slug.typ"
  golden="tests/golden/$slug-feed.golden.json"
  # AR-5 + web-reader Phase 2: the feed pipeline (golden fixture, layer policy,
  # per-book pagination allowance, Mi Shebeirach licensing check) is currently
  # evening-book-only. A volume without a golden fixture is not yet in the feed
  # pipeline — gate its COMPILE (above) but skip feed checks 1-10 for it.
  if [ ! -f "$golden" ]; then
    echo "   SKIP feed checks 1-10 — no golden fixture ($golden); $slug not yet in the web-reader feed pipeline"
    continue
  fi
  policy="tests/layer-policy.json"
  # The page count MUST come from the forced-public tree, not from the compile section's
  # /tmp/check-$slug.pdf. R-0803-407 (P1, 2026-08-17): that PDF is built from the live
  # tree before the selectors are forced, so on a machine holding the licensed JPS
  # reading translations it is the 263-page machzor while the feed extracted below is the
  # 259-page one. Check 5 would then measure a 259-page feed's folios against a 263-page
  # book -- the exact "validate folios against a guess" this block refuses to do, just
  # arriving as a plausible number instead of an empty one. One extra compile per volume
  # (~1-5s each) buys a feed lane that describes one book on every machine.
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

  # ---- CHECK 1: query parses (extractor exits 0, valid JSON emitted) ----
  if python3 tools/extract_feed.py --entry "$entry" --slug "$slug" \
       --volume-json volumes.json --git-sha "$(git -C .. rev-parse --short HEAD)" \
       --pages "$pages" --built-at "check.sh" --typst /tmp/typst-bin/typst \
       --font-path fonts --out "$feed" >/dev/null 2>"/tmp/feed-$slug.err"; then
    echo "   OK   1/query-parses — feed extracted from placeholder tree"
  else
    echo "   FAIL 1/query-parses — extractor exited non-zero (unmapped func or query failure):"
    sed 's/^/          /' "/tmp/feed-$slug.err"; fail=1; continue
  fi

  # ---- CHECKS 2-8 (manifest bijection, ids, layers, pagination, verse, coverage, licensing) ----
  if python3 - "$feed" "$manifest" "$policy" "$golden" \
        "$allowance" "$allowlist" "$FEED_LICENSE_FINGERPRINT" "$miId" <<'PY'
import json, re, sys
feed_p, manifest_p, policy_p, golden_p, allowance_s, allowlist_s, fingerprint, mi_id = sys.argv[1:9]
feed   = json.load(open(feed_p, encoding="utf-8"))
policy = json.load(open(policy_p, encoding="utf-8"))
golden = json.load(open(golden_p, encoding="utf-8"))
manifest_src = open(manifest_p, encoding="utf-8").read()
units    = feed.get("units") or []
sections = feed.get("sections") or []
rc = 0
def ok(n, msg):   print(f"   OK   {n} — {msg}")
def bad(n, msg):
    global rc; rc = 1; print(f"   FAIL {n} — {msg}")

# ---- parse the manifest unit registry (ordered) + opener-count ----
# R-0803-402 wave, measured 2026-08-16: this parse used to run on the RAW manifest
# source, and a manifest is a commented document. Every quoted string inside a `//`
# comment was read as a unit name -- so the machzor's registry parsed as 132 units
# where the book prints 130: `"Kaddish Shalem"` out of the R-0803-204 note in the
# Concluding section ("Kaddish Shalem" removed -- moved to The Amidah) and
# `"Blessing After the Torah"` out of the R-0803-247 note in The Torah Service. Both
# phantoms then shifted every downstream position, which is why check 2's per-section
# id-prefix arm reported 'Awakening' holding shofar ids. Comments come out first;
# quote state is tracked so a `//` inside a string (a URL in a caption) survives.
def strip_comments(src):
    out = []
    for line in src.split("\n"):
        q, i, cut = False, 0, None
        while i < len(line):
            c = line[i]
            if c == '"' and (i == 0 or line[i-1] != "\\"): q = not q
            elif not q and c == "/" and i + 1 < len(line) and line[i+1] == "/":
                cut = i; break
            i += 1
        out.append(line if cut is None else line[:cut])
    return "\n".join(out)

manifest_src = strip_comments(manifest_src)
mblock = re.search(r'#let _units=\((.*?)\n\)\n', manifest_src, re.S)
m_sections = []   # [(section_name, [unit,...]), ...]
if mblock:
    for sm in re.finditer(r'\(name:"([^"]*)",\s*units:\((.*?)\)\)', mblock.group(1), re.S):
        m_sections.append((sm.group(1), re.findall(r'"([^"]*)"', sm.group(2))))
m_flat  = [u for _, us in m_sections for u in us]
oc_m    = re.search(r'opener-count:\s*(\d+)', manifest_src)
opener_count = int(oc_m.group(1)) if oc_m else 4
# section index per unit position (which manifest section each unit belongs to)
sec_of, i = [], 0
for si, (_, us) in enumerate(m_sections):
    for _ in us: sec_of.append(si)

# ---- the optional `services` layer (VOLUME-ARCH-1b), and section -> service ----
# R-0803-382(2): several of check 2's invariants are per-SERVICE, not per-volume, so the
# check needs the same section->service map book.typ derives. Same algorithm as
# book.typ's service-map (R-0803-402): POSITIONAL, forward cursor, so the k-th section of
# a repeated display name pairs with the k-th service that claims it -- a name lookup
# cannot, which is the whole reason the "Ma'ariv · " prefixes existed. A section no
# service claims maps to None; no services layer at all maps every section to None, which
# collapses every per-service test below to the per-volume test it is today.
m_services = []
sblock = re.search(r'#let _services=\((.*?)\n\)\n', manifest_src, re.S)
if sblock:
    for sm in re.finditer(r'\(name:"([^"]*)"[^)]*?sections:\((.*?)\)\)', sblock.group(1), re.S):
        m_services.append((sm.group(1), re.findall(r'"([^"]*)"', sm.group(2))))
svc_of_sec = [None] * len(m_sections)
svc_errs = []
if m_services:
    _names = [n.replace("’", "'") for n, _ in m_sections]
    cur = 0
    for si, (sname, secs) in enumerate(m_services):
        for want in secs:
            w = want.replace("’", "'")
            found = next((k for k in range(cur, len(_names))
                          if _names[k] == w and svc_of_sec[k] is None), None)
            if found is None:
                found = next((k for k in range(len(_names))
                              if _names[k] == w and svc_of_sec[k] is None), None)
            if found is None:
                svc_errs.append(f"service {sname!r} lists section {want!r}, absent from the registry")
                continue
            svc_of_sec[found] = si
            cur = found + 1

def slug(s):
    s = s.lower().replace("'", "").replace("’", "")
    return re.sub(r"[ ·&—–-]+", "-", s).strip("-")

# ================= CHECK 2: manifest bijection =================
n = "2/bijection"
if not m_flat:
    bad(n, f"could not parse unit registry from {manifest_p}")
else:
    feed_names = [u.get("name") for u in units]
    errs = []
    errs.extend(svc_errs)
    if len(units) != len(m_flat):
        errs.append(f"feed has {len(units)} units, manifest declares {len(m_flat)}")
    # R-0803-382(1): openers-have-sections, ONE direction. The old assertion was
    # equality, and equality holds only where every registry section is also a movement
    # opener. Both multi-section volumes deliberately break that: the evening declares 5
    # sections behind 4 openers (the back matter is rail-only by design) and the machzor
    # opens all 15 of its sections while declaring opener-count 6. So the direction that
    # is actually an invariant is that no declared opener is missing its section mark --
    # a volume may open MORE sections than the opener grid lists, never fewer -- plus
    # every mark naming a section the registry contains, which is the "have sections"
    # half made literal.
    if len(sections) < opener_count:
        errs.append(f"feed section-mark count {len(sections)} < opener-count {opener_count} "
                    f"— an opener declared with no section mark")
    _bad_idx = [s.get("idx") for s in sections
                if not isinstance(s.get("idx"), int) or not (0 <= s["idx"] < len(m_sections))]
    if _bad_idx:
        errs.append(f"section mark(s) naming no registry section: idx {_bad_idx}")
    if feed_names != m_flat:
        for idx, (fn, mn) in enumerate(zip(feed_names, m_flat)):
            if fn != mn:
                errs.append(f"unit #{idx}: feed {fn!r} != manifest {mn!r}"); break
        else:
            errs.append("feed/manifest unit lists differ in length past the common prefix")
    # also assert each unit-slug == slug(name) (AR-3 slug consistency)
    # R-0803-383: ALIAS-AWARE, not exemption-listed. A display title may legitimately
    # differ from the stable id it resolves to -- that is exactly what the manifest's
    # ALIASES exists for, and each row was ruled when it landed -- so a mismatch PASSES
    # where ALIASES records the pairing (some alias key slugs to this unit's id-slug and
    # names this unit). A mismatch NOT recorded there is a real finding and returns with
    # the pair. The manifest is the single source; there is no list kept here.
    #
    # R-0803-407 (P1, 2026-08-17): two classes are EXEMPT by that order, named one by one
    # in tests/check2-exemptions.json with the ruling that retires each. An exemption is
    # not silence — the finding still prints, prefixed EXEMPT, and the OK line says how
    # many are outstanding, so a class parked for a ruling cannot quietly become the
    # permanent state. Both remedies (a stem rule; an id rename) are Daniel's.
    _ex = {}
    try:
        with open("tests/check2-exemptions.json", encoding="utf-8") as _fh:
            _ex = json.load(_fh)
    except FileNotFoundError:
        pass
    _ex_ids = set((_ex.get("unrecorded_alias") or {}).get("ids") or [])
    _ex_pref = set((_ex.get("prefix_collision") or {}).get("sections") or [])
    _slug = feed.get("volume") or ""
    exempted = []
    _aliases = {}
    _ablock = re.search(r'#let _aliases=\((.*?)\n\)\n', manifest_src, re.S)
    if _ablock:
        for am in re.finditer(r'"([^"]*)":\s*"([^"]*)"', _ablock.group(1)):
            _aliases[am.group(1)] = am.group(2)
    # R-0803-444(7), THE COMPARE-THE-STEM RULE. The id stem may match the display name's
    # STEM -- everything before the first "·" -- which is the rule unit-lookup has always
    # resolved by (book.typ: `en.split("·").at(0)`, trimmed, lowercased, curly apostrophe
    # normalized). A name of the shape "Hayom Harat Olam · Malchuyot" carries the refrain's
    # own slug in its id ON PURPOSE (R-0803-134 appended the shofar section to make three
    # display names distinct), so slugging the WHOLE name manufactured three findings out of
    # one convention the resolver already honours.
    #
    # EITHER FORM PASSES, and that is deliberate. Read as a REPLACEMENT -- stem only -- the
    # rule clears the three HHO ids and immediately breaks four units that were fine:
    # torah.torah-reading-day-1@rh1 and its three siblings put the WHOLE name in the id
    # ("Torah Reading · Day 1" -> torah-reading-day-1), which is the other legitimate
    # convention. Measured, not predicted: with the strict form in place check 2 failed on
    # exactly those four. Since R-444(7)'s stated effect is to CLEAR a class, not to move
    # the failure to a different class, the check accepts the stem or the full name and
    # still catches a stem that matches neither -- proven both directions when this landed
    # (a one-letter perturbation of an HHO id stem failed the check by name).
    def _stem(nm):
        return nm.split("·")[0].strip()
    for u in units:
        uid = u.get("id") or ""
        m = re.match(r'^[^.]+\.(.+)@', uid)
        _ok = {slug(u["name"]), slug(_stem(u["name"]))} if u.get("name") else set()
        if m and u.get("name") and m.group(1) not in _ok:
            recorded = [k for k, v in _aliases.items()
                        if v == u["name"] and m.group(1) in (slug(k), slug(_stem(k)))]
            if not recorded:
                msg = (f"{uid}: unit-slug {m.group(1)!r} is neither slug(name) "
                       f"{slug(u['name'])!r} nor slug(name stem) "
                       f"{slug(_stem(u['name']))!r}, and no ALIASES row records the pair")
                (exempted if uid in _ex_ids else errs).append(msg)
    # per-section id-prefix consistency: units in the same manifest section share one
    # prefix; prefixes are distinct across sections OF THE SAME SERVICE.
    #
    # R-0803-382(2): distinctness is a per-SERVICE invariant. Five services in one volume
    # legitimately reuse a stem -- `concluding` belongs to the machzor's Ma'ariv AND its
    # morning -- and the @occasion-service suffix is what keeps the full ids unique (AR-3
    # / VOLUME-ARCH-1). Reading it per-volume made a correct multi-service manifest
    # unparseable in principle.
    #
    # Section membership now comes from each unit's OWN resolved section index, which the
    # feed carries because book.typ put it there -- not from zipping the feed against the
    # manifest by position. The positional map was only ever as good as the two lists
    # being the same length, and on 2026-08-16 they were not (see strip_comments above).
    seen, _mixed = {}, {}
    for u in units:
        pref = (u.get("id") or "").split(".")[0]
        si = u.get("section")
        if not isinstance(si, int) or not (0 <= si < len(m_sections)): continue
        if si in seen and seen[si] != pref:
            # one line per section, naming the first offending id: a nine-unit section
            # otherwise repeats the same sentence eight times and buries the rest
            _mixed.setdefault(si, (seen[si], pref, u.get("id")))
        seen.setdefault(si, pref)
    for si, (a, b, uid) in sorted(_mixed.items()):
        msg = (f"section #{si} ({m_sections[si][0]!r}) has mixed id-prefixes "
               f"{a!r} / {b!r} (first divergence: {uid})")
        (exempted if (f"{_slug}:{a}" in _ex_pref or f"{_slug}:{b}" in _ex_pref)
         else errs).append(msg)
    _bysvc = {}
    for si, pref in seen.items():
        _bysvc.setdefault((svc_of_sec[si] if si < len(svc_of_sec) else None, pref), []).append(si)
    for (svci, pref), sis in sorted(_bysvc.items(), key=lambda kv: (str(kv[0][0]), kv[0][1])):
        if len(sis) > 1:
            _where = "the volume" if svci is None else f"service #{svci} ({m_services[svci][0]!r})"
            msg = (f"id-prefix {pref!r} not distinct within {_where}: sections "
                   + ", ".join(f"#{i} ({m_sections[i][0]!r})" for i in sis))
            (exempted if f"{_slug}:{pref}" in _ex_pref else errs).append(msg)
    for msg in exempted:
        print(f"        EXEMPT (R-0803-407, tests/check2-exemptions.json): {msg}")
    if errs: bad(n, "; ".join(errs))
    else:
        _note = (f", {len(exempted)} exempt finding(s) awaiting a ruling"
                 if exempted else "")
        ok(n, f"{len(units)} units ↔ manifest 1:1 in order, "
              f"{len(sections)} section marks{_note}")

# ================= CHECK 3: ids well-formed, unique =================
n = "3/ids"
ID_RE = re.compile(r"^[a-z0-9-]+(\.[a-z0-9-]+)?@[a-z0-9-]+$")
ids = [u.get("id") for u in units]
errs = []
for uid in ids:
    if not uid: errs.append("empty/missing id")
    elif not ID_RE.match(uid): errs.append(f"malformed id {uid!r}")
dupes = sorted({x for x in ids if x and ids.count(x) > 1})
if dupes: errs.append(f"duplicate ids: {dupes}")
if errs: bad(n, "; ".join(errs[:5]))
else:    ok(n, f"{len(ids)} ids non-empty, unique, AR-3-shaped")

# ================= CHECK 4: layer completeness =================
n = "4/layers"
default = policy.get("default", {"he": True, "en": True, "tr": True})
exc = policy.get("exceptions", {})
def has_he(b): return bool(b.get("he")) or bool(b.get("bare"))
def has_en(b): return bool(b.get("en")) or bool(b.get("text"))
def has_tr(b): return bool(b.get("tr"))
errs = []
for u in units:
    req = dict(default); req.update({k: v for k, v in exc.get(u.get("id"), {}).items() if k in ("he", "en", "tr")})
    present = {"he": any(has_he(b) for b in u["blocks"]),
              "en": any(has_en(b) for b in u["blocks"]),
              "tr": any(has_tr(b) for b in u["blocks"])}
    for layer in ("he", "en", "tr"):
        if req.get(layer) and not present[layer]:
            errs.append(f"{u.get('id')} missing required {layer}")
if errs: bad(n, "; ".join(errs))
else:    ok(n, f"all units satisfy layer policy ({len(exc)} declared exception(s))")

# ================= CHECK 5: pagination sanity =================
n = "5/pagination"
# R-0803-379: this was `int(allowance_s)` and it crashed the whole check block with a
# bare traceback -- "invalid literal for int() with base 10: ''" -- the moment a SECOND
# volume entered the feed pipeline, because only the evening had a `feed.pageAllowance`
# in volumes.json. Checks 6-10 for that volume vanished from the report with it. The
# allowance is measured per-volume data (how many physical pages carry no folio: the
# front matter plus the colophon), so there is no safe default -- but a missing value
# must FAIL loudly and let the remaining checks run, not abort them.
allowance = int(allowance_s) if allowance_s.strip() else None
allowlist = {int(x) for x in allowlist_s.split(",") if x.strip()}
errs = []
if allowance is None:
    errs.append("no feed.pageAllowance in volumes.json — measure it "
                "(pages minus the highest printed folio) and record it there")
allf = []
prev_first = 0
for u in units:
    ufs = [b.get("folio") for b in u["blocks"] if b.get("folio") is not None]
    for x in ufs:
        allf.append(x)
        if not isinstance(x, int) or x < 1:
            errs.append(f"{u.get('id')} has folio {x!r} (<1)")
    if ufs:
        if ufs[0] < prev_first:
            errs.append(f"{u.get('id')} first folio {ufs[0]} < previous {prev_first} (not monotonic)")
        prev_first = ufs[0]
if allf:
    mx = max(allf)
    total = (feed.get("printing") or {}).get("pages")
    if isinstance(total, int) and allowance is not None and mx != total - allowance:
        errs.append(f"max folio {mx} != pages({total}) - allowance({allowance}) = {total-allowance}")
    sec_folios = {s.get("folio") for s in sections if s.get("folio") is not None}
    front_folios = {b.get("folio") for b in (feed.get("front") or []) if b.get("folio") is not None}
    claimed = set(allf) | sec_folios | allowlist | front_folios
    gaps = [p for p in range(1, mx + 1) if p not in claimed]
    if gaps: errs.append(f"unclaimed folios in [1..{mx}]: {gaps}")
else:
    errs.append("no folios found on any block")
if errs: bad(n, "; ".join(errs))
else:    ok(n, f"folios≥1, monotonic, max={mx}=pages-{allowance}, no unclaimed gaps")

# ================= CHECK 6: verse pairing =================
n = "6/verse-pairing"
def count_paired(units_):
    paired_ = 0; errs_ = []
    for u in units_:
        src = {b.get("verse") for b in u["blocks"] if b["type"] in ("stanza", "trope") and b.get("verse") is not None}
        for b in u["blocks"]:
            if b["type"] == "english" and b.get("verse") is not None:
                if b["verse"] in src: paired_ += 1
                else: errs_.append(f"{u.get('id')}: english verse {b['verse']!r} has no stanza/trope match")
    return paired_, errs_
errs, paired = count_paired(units)[1], count_paired(units)[0]
gold_paired = count_paired(golden.get("units") or [])[0]
if errs:
    bad(n, "; ".join(errs))
elif paired < gold_paired:
    bad(n, f"paired {paired} (golden {gold_paired}) — verse-paired english blocks dropped below golden")
else:
    ok(n, f"paired: {paired} (golden {gold_paired}) — verse-keyed english block(s) all pair within their unit")

# ================= CHECK 7: Hebrew coverage vs golden =================
n = "7/coverage"
def he_cp(o):
    if isinstance(o, str):
        return sum(1 for ch in o if 0x0590 <= ord(ch) <= 0x05FF or 0xFB1D <= ord(ch) <= 0xFB4F)
    if isinstance(o, dict): return sum(he_cp(v) for v in o.values())
    if isinstance(o, list): return sum(he_cp(v) for v in o)
    return 0
cur, gold = he_cp(feed), he_cp(golden)
if gold == 0:
    bad(n, "golden has 0 Hebrew codepoints (fixture problem)")
else:
    delta = abs(cur - gold) / gold
    if delta > 0.005:
        bad(n, f"Hebrew codepoints {cur} vs golden {gold} = {delta*100:.3f}% (> 0.5% — a block may have dropped)")
    else:
        ok(n, f"Hebrew codepoints {cur} within {delta*100:.3f}% of golden {gold}")

# ================= CHECK 8: licensing (placeholder present, no licensed text) =================
n = "8/licensing"
MI_ID = mi_id
if not MI_ID:
    ok(n, "no Mi Shebeirach unit declared for this volume (no miId in volumes.json feed) — licensing check skipped")
    mu = None
else:
    mu = next((u for u in units if u.get("id") == MI_ID), None)
if MI_ID and mu is None:
    bad(n, f"Mi Shebeirach unit {MI_ID} absent from feed")
elif mu is not None:
    def harvest(o, acc):
        if isinstance(o, str): acc.append(o)
        elif isinstance(o, dict):
            for v in o.values(): harvest(v, acc)
        elif isinstance(o, list):
            for v in o: harvest(v, acc)
    acc = []; harvest(mu, acc); blob = " ".join(acc)
    # Apostrophe-insensitive, and ONLY the apostrophe. R-0803-64's sweep turned the
    # placeholder's "r'fuat" into "r’fuat" and this hard-coded straight glyph stopped
    # matching -- failing the LICENSING guarantee for a reason with nothing to do with
    # licensing. Folding both sides is stronger than re-typing the literal: the next
    # glyph ruling cannot blind it either. The two glyphs are spelled by codepoint so
    # that neither this file nor an editor's smart quotes can garble them.
    fold = lambda s: s.replace(chr(0x2019), chr(0x27))
    if fold(fingerprint) in fold(blob):
        ok(n, "Mi Shebeirach present as the public placeholder (classical-formula phrase found)")
    else:
        bad(n, f"placeholder fingerprint {fingerprint!r} NOT found in Mi Shebeirach unit — licensed/altered text?")

sys.exit(rc)
PY
  then :; else fail=1; fi   # non-zero rc from the checks python => a check FAILED


  # ---- CHECK 9: schema (stdlib structural validator) ----
  if python3 tools/validate_feed.py "$feed" >/dev/null 2>"/tmp/feed-$slug.schema.err"; then
    echo "   OK   9/schema — validate_feed.py passed"
  else
    echo "   FAIL 9/schema — validate_feed.py reported errors:"
    sed 's/^/          /' "/tmp/feed-$slug.schema.err"; fail=1
  fi

  # ---- CHECK 10: golden byte-identity (R-0803-115) ----
  # WHY THIS EXISTS. Checks 6 and 7 measure the golden by COUNT — paired english
  # blocks, Hebrew codepoints. No count changes when a straight apostrophe becomes
  # curly. So on 2026-08-04 the evening golden sat stale for two commits (R-0803-64's
  # glyph sweep moved 15 units' `name`/`blocks` and the `sections` key) while the feed
  # gate reported "paired: 10 (golden 10)" and "within 0.000% of golden" — and Code
  # reported the golden unmoved on the strength of exactly that. A fixture two gate
  # checks measure against must not be able to go stale invisibly.
  #
  # The comparison is byte-level after the SHARED normalization in
  # tools/normalize_feed.py (the same code regold-feed.sh writes goldens with, so a
  # clean tree can never fail here for a formatting reason). Blind spots, by
  # construction and exhaustively: `printing.gitSha` and `printing.builtAt`, which
  # change on every commit and every run. Everything else — including
  # `printing.pages` — is compared, so a page-count move demands a deliberate
  # re-baseline too. That is the intent: fixtures move visibly or not at all.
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
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json")):
    f = v.get("feed") or {}
    # "-" for empty: tab is IFS-whitespace, so the reader above cannot see an
    # empty field (see the note at the top of the loop). Never emit "".
    allowance = f.get("pageAllowance", "") or "-"
    allowlist = ",".join(str(x) for x in f.get("folioAllowlist", [])) or "-"
    mi_id = f.get("miId", "") or "-"
    print(f'{v["slug"]}\t{v["entry"]}\t{v["pdf"]}\t{allowance}\t{allowlist}\t{mi_id}')
PY
) </dev/null

# RESTORE THE LIVE SELECTORS HERE, not at EXIT (R-0803-407, P1, 2026-08-17). The force
# above is scoped to the feed lane on purpose. While the placeholder was the only forced
# axis this did not matter -- swapping the Mi Shebeirach setting moves no page in any
# volume (measured: 76/263/153 either way) -- so leaving it forced for the rest of the
# run was harmless. The JPS reading translations are NOT pagination-neutral: they are the
# difference between a 263-page machzor and a 259-page one. Left forced, every gate below
# this line (spread, ink, furniture, xref, marker, bleed) would silently stop measuring
# the book CRC actually prints, on the ONE machine that can measure it -- CI has no
# licensed file and can only ever see the public lane. Measured while this restore was
# missing: the furniture scan reported the machzor at 259pp with 11 furniture-only pages
# instead of 263pp with 12.
restore_selector
if ! grep -q 'mi-shebeirach' typst/content/shared/mi-shebeirach.typ \
   || ! grep -q 'reading-translations' typst/content/rosh-hashanah/reading-translations.typ; then
  echo "   FAIL feed/restore — a selector did not come back after the feed gate; every"
  echo "        gate below would measure the wrong lane. Run: bash select-mi-shebeirach.sh"
  echo "        && bash select-reading-translations.sh"
  fail=1
fi

echo "== spread-integrity gate (SPREAD-1 verso+<=2pp for spread:true; SPREAD-9 scene opener + turn-at-the-blast) =="
# HANDOFF-SPREAD-INTEGRITY Wave 2. Independent of the golden-fixture feed pipeline
# above: runs for EVERY volume in volumes.json (spread-integrity needs only the
# <ss-feed> phys/folio marks + the manifest, not a golden). Runs on the LIVE tree —
# whichever lane this machine holds — because the feed gate now restores the selectors
# as its last act (R-0803-407, P1: see the note there; the JPS reading translations are
# a 4-page swing and the printed licensed book must not go unmeasured). One consequence
# worth knowing: on Daniel's machine this gate proves the LICENSED book's spreads, and
# on CI it proves the PUBLIC book's. Between the two environments both lanes are covered,
# but neither environment covers both — checking both lanes here would need a second
# compile per volume and is not ruled. check_spread.py queries each volume's marks and cross-checks the manifest's
# per-unit `spread` flag: verso (even physical) start + <=2-page span for spread:true,
# exhaustive manifest coverage, single-valued page-counter offset.
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  echo "-- spread: $slug --"
  if ! python3 tools/check_spread.py --entry "$entry" --slug "$slug" \
        --manifest "typst/editions/$slug.typ" \
        --typst /tmp/typst-bin/typst --font-path fonts; then
    fail=1
  fi
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json")):
    print(f'{v["slug"]}\t{v["entry"]}')
PY
) </dev/null

echo "== ink gate (R-0803-233/R-0803-236 — no page of any volume ships near-blank) =="
# R-0803-233, Daniel: "i do not want, ever full blank pages like that to begin
# sections. feels really wasteful." R-0803-224 had said the same of the shofar
# service. Both were verified once, by hand, on the day they were ruled; this step
# is what keeps them true on every build afterwards. EVERY page of EVERY volume is
# measured, front matter included, with NO divider exemption — the 2026-08-12b audit
# used a divider exemption to excuse a blank leaf as "the section-divider's own
# facing blank", and R-0803-233 revoked precisely that reading.
#
# The band is 0.5% of pixels darker than ITU-R 601 luma 235 at 100dpi. DANIEL ruled
# that number (R-0803-239) off a measured two-class split — two blank versos at
# 0.07%, designed-sparse pages from 0.89% up, and nothing whatever in 469 pages
# between. It is not a knob to re-tune when a page goes red: a red page here is a
# finding about the BOOK. Fix the page, or hand the order back (R-0803-167).
#
# Runs on the same placeholder-forced tree as the two gates above, so the measured
# pages are the public ones. Costs ~25s/volume: typst exports the PNGs and
# tools/ink_gate.py decodes them on zlib and itertools alone — the interpreter this
# gate runs on has no pip module at all, hence no PIL and no numpy (R-0803-157).
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  if ! python3 tools/ink_gate.py --entry "$entry" --slug "$slug" \
        --typst /tmp/typst-bin/typst --font-path fonts; then
    fail=1
  fi
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json")):
    print(f'{v["slug"]}\t{v["entry"]}')
PY
) </dev/null

echo "== furniture-only page gate (R-0803-400 census · R-0803-407 P2b teeth) =="
# The gate above measures the WHOLE sheet, and that is why it cannot see the page
# R-0803-233 is actually about. On 2026-08-16 WAVE-A1's §3 produced an evening page
# carrying rail, fore-edge tab, caption and folio number and not one word of prayer:
# 1.19% ink, second-sparsest in the volume, comfortably above the 0.5% band, passed.
# It was caught by the feed gate's folio bookkeeping — by accident, and only because
# that page also happened to break folio continuity. This scan asks the question
# directly: how much ink is inside the TEXT BLOCK, with every furniture zone (rail,
# bleed tab, caption, folio/footer — all of which live in the page margins) masked out
# by the book's own locked geometry.
#
# R-0803-400 ordered it REPORT-ONLY until there was a census to rule against. There is one
# now, so R-0803-407 (P2b) gives it teeth: tests/furniture-allowlist.json holds the ruled
# population per volume — including the Wave-D debt trio, machzor physical 39/139/241
# (folios 33/133/235) — and any NEW furniture-only page fails. The BAND is still not a
# ruled number, which is why the census lines still print beneath with both denominators
# and the sparsest tail: what this gate enforces is the POPULATION, not the band.
#
# The identities are pinned to a page count and fall back to a count ceiling at any other
# pagination, because the licensed and public lanes of the machzor differ by 4 pages and by
# one furniture-only page, and CI measures the public one. Reasoning in the tool. ~7s for
# 76pp; it renders the volume itself, so it reads whichever lane this machine holds.
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  python3 tools/furniture_scan.py --entry "$entry" --slug "$slug" \
      --typst /tmp/typst-bin/typst --font-path fonts \
      --allowlist tests/furniture-allowlist.json || fail=1
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json")):
    print(f'{v["slug"]}\t{v["entry"]}')
PY
) </dev/null

echo "== lane-coverage gate (R-0803-450(7) — the second, PUBLIC-lane compile) =="
# The two gates immediately above measure the LIVE tree: the licensed book on Daniel's
# machine, the public one on CI. Neither environment measures both, and the machzor's two
# lanes differ by four pages -- a parity swing, in the one gate whose whole subject is
# parity. Both gate comments said so and said a second compile "is not ruled"; R-0803-450(7)
# ruled it. tools/lane_coverage.sh builds one isolated PUBLIC copy (licensed files deleted,
# selectors re-run, all three asserted -- never forced in the live tree) and re-runs spread
# and furniture there for every volume whose two lanes differ in length. Where they agree it
# says so and compiles nothing further. ~25s for the machzor; the other two volumes' lanes
# are the same length, so they cost one compile each and no gate re-run.
bash tools/lane_coverage.sh || fail=1

echo "== page-geometry gates (R-0803-252.3a footnote tail/orphan · R-0803-324/-332 overflow) =="
# TWO FINISHED GATES THAT COULD NOT RUN, until now. Both need per-span size and position
# and the geometry of drawn rules; both were built against PyMuPDF, which this
# interpreter does not have (R-0803-157). So both imported fitz, failed, and exited 0 —
# printing nothing and passing. R-0803-407 (P2a) ruled the vendored answer and
# tools/pdfspans.py is it: a stdlib span+drawing reader presenting the subset of PyMuPDF's
# API these two call. Neither gate's analysis changed by a line; only the reader did.
#
# Verified, not assumed: run with --reader pymupdf on a machine that has both, the tail
# gate returns the SAME verdict and the same quoted text on all 488 pages of the three
# volumes. tests/test_pdfspans_vs_pymupdf.py is that comparison, kept runnable.
#
# Exemptions live in tests/geometry-allowlist.json and are keyed by a substring of the
# offending line, never by folio: a folio is wrong in one of the two lanes and rots at
# every wave, and this comment once carried four such numbers (218/254 licensed, 214/250
# public) stale from a 263pp tree. THERE IS NOW NOTHING TO EXEMPT. R-0803-451's fix set
# closed every finding this gate had ever reported, and geometry-allowlist.json's
# footnote_tail block is deleted, not shrunk — which is what its own retire_when
# demanded. What closed what, measured: R-0803-450(3)'s grp() class rule fixed the
# Ashrei OUTLIVES at source; FIX-R's terminal stop and FIX-N's atomic footnote entries
# closed the Micah TAIL, which no amount of trimming could (probed at 606, 546, 455 and
# 347 characters, the block opened mid-sentence at every size — so R-0803-450(2)'s trim
# stands on prose merit and never was a geometry fix); FIX-O1's Akedah newpage closed the
# Genesis-21 OUTLIVES that no exemption had ever named. Verified with an EMPTY exemption
# file on all three volumes at 78 / 267 / 154. If a finding appears here again it is new,
# and the first question is which wave's reflow made it — not which entry went stale.
#
# Reads the PDFs the compile section already built (the live lane, whichever this machine
# holds) and queries each volume's own <ss-feed> for the phys-folio offset. ~6s a volume.
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  python3 tools/footnote_tail_gate.py --entry "$entry" --slug "$slug" \
      --pdf "/tmp/check-$slug.pdf" --typst /tmp/typst-bin/typst --font-path fonts \
      --exempt-file tests/geometry-allowlist.json || fail=1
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
    python3 tools/overflow.py "/tmp/check-$slug.pdf" --allow-phys "$ovex" || fail=1
  else
    python3 tools/overflow.py "/tmp/check-$slug.pdf" || fail=1
  fi
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json")):
    print(f'{v["slug"]}\t{v["entry"]}')
PY
) </dev/null

echo "== severance gate (R-0803-458(10) — the other two thirds of R-0803-190) =="
# R-0803-190 IS DANIEL'S OWN SENTENCE, and it named three classes: "no single translation
# line, footnote tail, or title separated from its body across a page turn — we just need
# to not allow that, period." Only the FOOTNOTE-TAIL third was ever mechanized (the gate
# directly above). So on 2026-08-18 the machzor shipped GATE-CLEAN with 'The Sh’ma' alone
# on folio 5 and 'Modim' alone on folio 27, and Daniel found both by reading the PDF. That
# is the finding this step exists for: not a gate that lied — a gate that was never asked
# the question.
#
# TWO CHECKS, DELIBERATELY UNEQUAL IN FORCE:
#   U / unit-header-orphan   HAS TEETH FROM THE START. A display header (18pt English +
#                            19pt Hebrew over the full-measure gold rule) with no body-size
#                            line beneath it. Its finding set is empty on a correct tree by
#                            construction and every instance is a defect nobody would
#                            defend. Proof of teeth, measured rather than asserted: SEVEN
#                            findings on 8052a78 (mz folios 5, 27, 120, 211, 234 · mo 14,
#                            48), ZERO on the tree that retired the ritual gutter.
#   S / translation-severance  ARMED 2026-08-21 at R-0803-492(3)'s ruled bar: "a pair
#                            stranding >= 300 characters of English past the leaf turn
#                            FAILS; smaller spills are legal." It censused first and
#                            acquired teeth by ruling, which is the R-0803-400 pattern
#                            working exactly as designed — it never failed a tree against a
#                            bar nobody had set. Both directions of the bar were proven at
#                            299/300 out of tree before it was armed.
#
#                            THE POPULATION IS CLOSED. Eleven pairs stood at or above the
#                            bar when it was armed (mz 10 · mo 1 · ev 0). All eleven are
#                            resolved, and every resolution is a ruling rather than a
#                            tidy-up:
#
#                              FOUR were bound for nothing on 2026-08-21 — the two Ashrei
#                                seams (348 · 348 · 320) and Mi Chamocha's Al zot (317).
#                              FIVE were bound at a price Daniel spent knowingly
#                                (R-0803-507(1)(2)): the uvchein trio — 304 x3, ONE English
#                                paragraph living in two source files and printing at three
#                                sites — and Ya'aleh V'yavo (693), the largest ordinary
#                                severance in the corpus. Measured ISOLATED they cost +3 and
#                                +2; measured TOGETHER they cost +3, because they move the
#                                same leaf turns. Prices do not add, and each alone left a
#                                zero-character page that the pair does not.
#                              TWO were split by design (R-0803-509): Zichronot (1547) and
#                                Shofarot (1079) INTERLEAVE — each English group prints under
#                                its own Hebrew, the form Malchuyot already shipped, so all
#                                three shofar sections read one way. Zero pages. Text split,
#                                never reworded, proven by reconstruction.
#                              ONE is exempt BY INSTRUMENT SCOPE (R-0803-507(3)):
#                                amidah.modim (morning, 387). Its English is GROUPED at the
#                                end of the unit — the layout this file's own docstring calls
#                                legitimate — and is flagged only because the group begins
#                                exactly one page after the last Hebrew, which the
#                                restriction heuristic cannot tell from a torn interleave.
#                                Binding it would take the morning 151 -> 149 against
#                                R-0803-503's freeze. It is the ONLY exemption left in the
#                                corpus, and it prints on every run.
#
#                            AND COMPACTION IS INERT FOR THIS CLASS, measured rather than
#                            assumed: R-0803-205's primitive scoped to the uvchein region at
#                            10 · 8 · 6 · 4 · 2 · 0 pt closed ZERO pairs and moved ZERO
#                            pages at every value, because the gap between a stanza and its
#                            English is an explicit v() spacer inside the helper, not block
#                            spacing. The keep-together bind is the only standing primitive
#                            that reaches this class.
#
#                            AN EXEMPTION MUST NAME ITS RULING (R-0803-507(3)). Entries are
#                            written `unit=R-MMDD-nnn`; a bare unit is REFUSED with a FAIL
#                            line and exit 2, so the list can never again be a place where a
#                            pair goes quiet without a ruling behind it. The verdict line
#                            names both populations — ruled rows and unruled residue — so a
#                            green line cannot be misread as "nothing was exempted". All
#                            three directions were proven out of tree: bare unit exit 2,
#                            keyed exit 0, unexempted exit 1.
#
# Two things the instrument had to learn, and both were learned on real pages rather than
# reasoned: a lone superscript footnote marker is INK BUT NOT BODY (which is precisely why
# the ink gate and the furniture census both cleared the orphaned Modim page — that page
# was not blank, it just had no prayer on it), and engn-near's in-flow note rule is the
# SAME 105.84pt stroked width as the footnote separator, so only a rule BELOW the header
# may bound the search. Reads the PDFs the compile section already built, plus each
# volume's own <ss-feed> for the phys-folio offset. ~6s a volume.
while IFS=$'	' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  # THE RULED EXEMPTIONS, one list per volume rather than one shared list, so an exemption
  # cannot cover a unit in a book where it was never measured. Every entry names the ruling
  # that granted it (`unit=R-MMDD-nnn`) and the gate REFUSES a bare unit. The machzor's list
  # is now EMPTY: all six of its pairs were closed on 2026-08-21 by R-0803-507(1)(2) and
  # R-0803-509, not exempted. Taking a row off this list, or adding one, is a page ruling.
  case "$slug" in
    shabbat-shacharit) sev_ex="amidah.modim@shabbat-maariv=R-0803-507(3)" ;;
    *) sev_ex="" ;;
  esac
  python3 tools/severance_gate.py --entry "$entry" --slug "$slug" \
      --pdf "/tmp/check-$slug.pdf" --typst /tmp/typst-bin/typst --font-path fonts \
      --enforce-severance --exempt-severance-units "$sev_ex" || fail=1
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json")):
    print(f'{v["slug"]}	{v["entry"]}')
PY
) </dev/null

echo "== shofar-full gate (R-0803-225/R-0803-236 — the preserved cut text must still compile) =="
# R-0803-222 cut the shofar service to its spine; R-0803-225 chose to PRESERVE the cut
# text behind an edition flag rather than delete it, on the stated worry that "a branch
# nothing compiles rots too". A flag nobody ever sets is exactly that branch. This step
# is what keeps R-0803-225's promise on every gate run instead of only on the day it was
# ruled: it compiles the flagged path and asserts the preserved material actually PRINTS.
#
# Scratch copy, outside the working tree, torn down after — precedented twice on
# 2026-08-12 (the same one-line edit, proven clean at 259pp in the container and again on
# the device). Only typst/ is copied; --font-path still points at the real fonts, so the
# copy is a few hundred KB of source and no font bytes move.
#
# The assertion is "more pages than the default build", not merely "exit 0": the flag
# restores cut material, so a build that compiles to the SAME length has silently stopped
# restoring anything. The default count is read from the compile section's own
# /tmp/check-shirei-tshuvah.pdf; that PDF predates the feed gate's placeholder forcing,
# but the Mi Shebeirach selector is page-neutral for this volume (measured 2026-08-11),
# and the margin here is ~14 pages, far outside any selector-frame difference.
sfslug="shirei-tshuvah"
sfentry=$(python3 - <<'PY'
import json
for v in json.load(open("volumes.json")):
    if v["slug"] == "shirei-tshuvah":
        print(v["entry"])
PY
)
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

echo "== content gate (MEMO-2 — scaffold language, content floor, required units) =="
# MEMO-2 (2026-07-24): "green" must stop meaning "complete". A volume can compile,
# paginate, and pass every structural check while printing "set from the Shacharit
# volume" where a prayer belongs. Three assertions, run for EVERY volume:
#
#   scaffold-scan   printed scaffold language + units that print no Hebrew at all.
#                   WARN-ONLY today (it correctly sees 8 phrase lines and 7 Hebrew-free
#                   units — the deferred morning fixed liturgy). Flip it to a hard
#                   failure with SCAFFOLD_STRICT=1 once MEMO-1 lands the last one.
#   content floor   unit count + Hebrew codepoints must never DROP (growth allowed and
#                   reported). Not an equality golden: two of three volumes are still
#                   being drafted, so equality would fail on every honest wave.
#   required units  the AR-3 spine in tests/required-units.json must be present.
#
# Runs inside the feed gate's forced-placeholder window ON PURPOSE: the floors are
# recorded against the PUBLIC Mi Shebeirach placeholder, which carries 195 more Hebrew
# codepoints than the licensed local setting. Measuring outside this window would make
# the floor depend on whether Daniel's gitignored local file happens to be active.
# Re-record floors after a verified wave with CONTENT_FLOOR_UPDATE=1 bash check.sh.
if ! python3 tools/scaffold_scan.py ${SCAFFOLD_STRICT:+--strict}; then fail=1; fi
# lexicon scan (R-0803-31 the ruling, R-0803-34 this gate) — church vocabulary in the
# book's own voice: Bible, scripture, worship, Sabbath, Psalter, hymn, "eternal life",
# Lord. Corpus-wide and volume-independent, like the scaffold scan above, so it runs once
# rather than per volume. BASELINED, not strict: the ruling landed before its fixes, which
# are folded into the combined P'sukei + seasonal wave because Shacharit reflows once.
# The known hits are reported; anything NEW fails. Lower the ceiling in the same wave that
# fixes the text: LEXICON_BASELINE_UPDATE=1 bash check.sh. --strict passes only once the
# corpus is clean, and nothing should turn it on before then.
if ! python3 tools/lexicon_scan.py ${LEXICON_STRICT:+--strict}; then fail=1; fi
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  echo "-- content: $slug --"
  feed="/tmp/feed-$slug.json"
  if [ ! -f "$feed" ]; then
    pages=$(pdf_pages "/tmp/check-$slug.pdf")
    if [ -z "$pages" ]; then
      echo "   FAIL content/pages — no page count for $slug; refusing to bake a guess into the feed"
      fail=1; continue
    fi
    if ! python3 tools/extract_feed.py --entry "$entry" --slug "$slug" \
         --volume-json volumes.json --git-sha "$(git -C .. rev-parse --short HEAD)" \
         --pages "$pages" --built-at "check.sh" --typst /tmp/typst-bin/typst \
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
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json", encoding="utf-8")):
    print(f'{v["slug"]}\t{v["entry"]}')
PY
) </dev/null

echo "== tofu gate (TOFU-1/TOFU-2 — cantillated Hebrew set in a face that has no ta'amim) =="
# Added 2026-07-30. TOFU-2 found the gold seal at psukei-reserve.typ:536 printing BOXES
# where Exodus 15:18's ta'amim belong — and nothing in this gate could see it. The
# Hebrew was correct, the compile was clean, the page count held; the only instrument
# was a human happening to read that page. Now it is measured: the scan reads both
# faces' cmap tables and every Hebrew string in typst/content/, and fails when a mark
# is handed to a face with no glyph for it.
#
# The grading is by what actually reaches the page. Typst falls back to Libertinus
# Serif (its embedded default, also vendored here), so a mark the Hebrew face lacks
# BOXES only if Libertinus lacks it too. Boxes are fatal. The other 28 loci carry a
# meteg that Libertinus does have: it prints, correctly shaped, merely drawn by a
# different face — reported, not fatal. Do NOT read that line as "invisible": these
# were once labelled silent, and stripping them moved 21 pages (2026-07-30).
if ! python3 tools/tofu_scan.py ${TOFU_STRICT:+--strict}; then fail=1; fi

echo "== mark-order gate (R-0803-502(4) — Hebrew points arriving in the wrong order) =="
# Added 2026-08-21. This corpus writes the VOWEL first, then the dagesh, then the shin/sin
# dot — 9429 clusters that way and 4 the other way, all four predating the check. Sefaria
# and most other sources serve the other order, so every import needs the re-ordering the
# Hareini stanza got before it landed. Two spellings of one word look IDENTICAL on the page
# and are different bytes, which is how a "byte-identical across recurrences" claim quietly
# stops being true — the same failure mode as the tofu gate above, and just as invisible to
# a human reading a render.
#
# AN INGESTION-BOUNDARY CHECK, NEVER A PASS. F-19 stands: there is no --fix, nothing here
# rewrites a byte, and the four existing occurrences are frozen by identity in
# tests/markorder-baseline.json so the ruled population passes and only NEWLY LANDED Hebrew
# fails. Re-freeze deliberately with --update, never to make a section green.
if ! python3 tools/markorder_scan.py --baseline tests/markorder-baseline.json; then fail=1; fi

echo "== xref gate (R-0802-4/R-0802-5 — a printed cross-reference that promises a page the book lacks) =="
# Added 2026-08-02, and the second gate in three days added because a defect shipped
# that nothing here could see. The Shabbat-morning siddur printed "see p. ?" FIVE
# times: folio-of() (typst/book.typ) falls back to a literal "?" when it can resolve
# neither an <ss-xref> anchor nor an <ss-unit> id, and it did so silently. Two of the
# five pages had been READ on the render during an earlier wave — a lone "?" inside a
# seasonmark reads as punctuation, not as a book losing track of itself.
#
# Detection is by mark, not by grep. The cheap version ("render the text, fail on the
# string 'see p. ?'") works today only because every current call site happens to be
# phrased that way, and it cannot say WHICH id failed. So the fallback branch now also
# emits an invisible <ss-xref-missing> naming the target, and the scan queries it —
# the same reason the tofu scan was made to name its loci. Layout-inert: adding the
# mark left all three volumes pixel-identical.
#
# Strict, with a dated allowlist (Daniel, 2026-08-02, resolving the W4 stop-and-ask).
# Any unresolved reference fails unless tests/xref-allowlist.json names it under the
# volume's slug, and each entry there carries the ruling and the open question that put
# it there. Today that is exactly three: the seasonal references in shabbat-shacharit,
# an unruled liturgical question (planning/NOTE-XREF-UNRESOLVED.md), not a defect. A
# NEW unresolved reference fails from today. Delete the allowlist entries when the
# seasonal question is ruled — the scan reports a stale entry so it cannot outlive its
# reason. Fans out over volumes.json like the compile, spread, and content gates.
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  echo "-- xref: $slug --"
  if ! python3 tools/xref_scan.py --entry "$entry" --slug "$slug" \
        --allowlist tests/xref-allowlist.json \
        --typst /tmp/typst-bin/typst --font-path fonts; then
    fail=1
  fi
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json", encoding="utf-8")):
    print(f'{v["slug"]}\t{v["entry"]}')
PY
) </dev/null

echo "== xref-resolver gate (R-0803-252.3b — a pointer that resolves cleanly to the WRONG page) =="
# Wired 2026-08-15 (runway Phase 5). This is the OTHER half of the cross-reference
# problem, and xref_scan.py above cannot see it: xref_scan asks "did every pointer
# resolve?", this asks "did it resolve to the block it names?". The evening book once
# printed five "Translated on p. N" pointers that resolved without error and named the
# Hebrew opening instead of the English -- a clean-looking gate over a wrong page number.
#
# Two-sided: it walks each volume's own #include closure for pointers, and reads the
# rendered PDF + <ss-feed> for where their targets actually print. Hardcoded pointers are
# checked against the target's folio; live "Translated on p." pointers are checked against
# the folio of the unit's first ENGLISH mark, and are graded PINNED (an <ss-xref> anchor
# sits at that block) or FRAGILE (right today only because the unit happens to fit).
# Pure-Python throughout -- it reads the PDF through tools/pdftext.py, the same reader
# marker_scan and caption_scan use, so it runs in this interpreter with no new dependency.
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  echo "-- xref-resolver: $slug --"
  if ! python3 tools/xref_gate.py --entry "$entry" --slug "$slug" \
        --edition "typst/editions/$slug.typ" \
        --allowlist tests/xref-gate-allowlist.json \
        --pdf "/tmp/check-$slug.pdf" \
        --typst /tmp/typst-bin/typst --font-path fonts; then
    fail=1
  fi
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json", encoding="utf-8")):
    print(f'{v["slug"]}\t{v["entry"]}')
PY
) </dev/null

echo "== marker gate (R-0803-01/R-0803-02 — internal vocabulary printing to the congregation) =="
# Added 2026-08-03, and the THIRD gate in three days added because a defect shipped that
# nothing here could see. Three loci printed notes-to-self on real pages: "(bracketed,
# Wave 5)" in the Psalm 92/93 rail captions at machzor folios 93-94, "The teaching layer
# holds three readings." in an Akedah rubric, and — worst — "CHECK license
# wording/version against LICENSE.md" on the SHIPPED Shabbat-morning TITLE PAGE, under
# Daniel's name. No review seat reading pages found any of them; the eye reads a caption
# for its sense and slides past a parenthesis.
#
# The scan reads the RENDERED text, not the source, because printing is not a property
# of a string but of where it sits: shacharit/frontmatter.typ carries a warning sign in a
# `//` comment on line 5 (perfectly fine) and carried one in the title-page content block
# on line 31 (a catastrophe). A grep cannot tell those apart. There is no pdftotext here
# and there cannot be — zero-network, vendored toolchain — and `typst query "text"` is
# impossible (text is not locatable), so tools/pdftext.py reads the text out of the PDF
# the way a viewer does, through each font's /ToUnicode CMap. It reuses the PDF the
# compile section already built, so this costs no extra compile.
#
# STRICT from the day it ships, and that question was retired BY MEASUREMENT rather than
# by asking (R-0803-20): the census over all three rendered volumes found five hits, all
# five of them the three defects above, ZERO false positives. Code reproduced that
# independently with a different instrument before wiring it in — five hits at 241ecc4^,
# zero after, in BOTH Mi Shebeirach selector states. A scan reporting zero before W1
# would have been broken; this one reported exactly the three loci.
#
# Matching is whitespace-blind on purpose (Typst splits a printed line into several
# show-text runs, so "teaching layer" can arrive as "teach"+"ing layer"), and two
# refinements come straight from the census data: "Wave" must carry a digit, and CHECK
# stays case-sensitive so ordinary prose "check" never trips it. Legitimate exceptions
# go in tests/marker-allowlist.json with a ruling and a date, on the xref-gate
# precedent; a stale entry is reported loudly but never fails the build.
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  echo "-- marker: $slug --"
  if ! python3 tools/marker_scan.py --slug "$slug" \
        --pdf "/tmp/check-$slug.pdf" --entry "$entry" \
        --allowlist tests/marker-allowlist.json \
        --typst /tmp/typst-bin/typst --font-path fonts; then
    fail=1
  fi
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json", encoding="utf-8")):
    print(f'{v["slug"]}\t{v["entry"]}')
PY
) </dev/null

# ============================ caption gate ============================
# The house rule is "liturgy-map/CAPTIONS.md first, then the manifest dict, and
# nowhere else." Nothing enforced it, and the failure mode is invisible to every
# other gate here: the book compiles perfectly and prints a margin caption that
# describes a service it is not at.
#
# R-0803-08 (2026-08-03) is the worked example. Neutralizing three machzor captions
# also required REMOVING one from CAPTIONS.md's "inherited verbatim from the
# Shacharit volume" list, because the two volumes now legitimately diverge — and
# that list is PROSE carrying a self-declared count. Nothing checked either half.
# The same file had also confessed, in its own prose and for weeks, that one row
# name did not match its dict key: being RECORDED is not being CAUGHT.
#
# The highest-value check is the last one: byte-identity across the two morning
# dicts for every name the machzor claims to inherit. It is the only thing standing
# between an innocent edit to a Shacharit caption row and a silent machzor desync.
#
# Source-only, so it needs no compile and costs nothing. Verified by negative
# control before shipping — all five finding kinds were made to fire on an isolated
# copy, because a check that can only pass is not a check.
echo "== caption gate (CAPTIONS.md is the source of truth for every wired _captions dict) =="
if ! python3 tools/caption_scan.py; then
  fail=1
fi

# ============================ apostrophe gate ============================
# 01_STYLE_GUIDE.md:100 asserts one apostrophe glyph in transliteration — curly
# U+2019. It asserted it in the PRESENT TENSE for months while the corpus was
# ~25% straight, because nothing measured it: apostrophe_census.py existed but was
# deliberately unwired, since gating before a ruled sweep would have failed every
# build in all three volumes. R-0803-64 ruled the sweep and it landed 2026-08-04;
# this is the section that keeps the sentence true from here on.
#
# THREE POPULATIONS, all at zero, no baseline file — a 4,171-entry ceiling would be
# a monument, not a gate:
#   translit   the Latin first argument of stanza/chatimah/startprayer
#   furniture  _units names and section names, _spread and _captions KEYS, and
#              _aliases VALUES. This arm is the one with teeth: ed-lookup keys
#              captions on the RAW registry name, so a half-swept registry drops
#              captions silently, with a green compile (R-0803-64 CORRECTION 2).
#   display    R-0803-403 §2: each _services[].name — which book.typ prints uppercased
#              atop the rail on EVERY page of that service — and each sectionopener()
#              Latin title, 25-30pt on the opener page. Neither is a transliteration
#              argument and neither lives in one of the four dicts, so from the day
#              the furniture arm was written until WAVE-A2 had to edit both, two
#              straight glyphs printed in the machzor with this gate green. Both
#              directions were proven at landing: the patched tool on the pre-wave
#              tree reports exactly those two and exits 1.
#
# NOT covered, by the ruling and not by omission: English prose (852 straight /
# 936 curly — possessives and contractions are a separate editorial question), and
# _aliases KEYS, which must STAY straight because unit-lookup normalizes the stem
# to straight before the alias lookup. Both are asserted at compile time in each
# manifest instead (R-0803-66 layer 1).
#
# Negative-controlled before shipping: one glyph reverted in a shofar.typ stanza
# argument and one in a _captions key on an isolated copy made both arms fail with
# exact loci. A check that can only pass is not a check.
echo "== apostrophe gate (01_STYLE_GUIDE.md:100 — one glyph in transliteration, furniture and display) =="
if ! python3 tools/apostrophe_census.py --gate; then
  fail=1
fi

# ============================ bleed gate ============================
# PB-1 / R-0803-155. The press form is the artifact the printer receives, and two of
# its halves are coupled: the page-box arithmetic in book.typ and the BLEED flag it
# reads. Boxes ALONE would pass a file whose fore-edge tab stops AT the trim with a
# quarter-inch of bare parchment beyond it — MZ-202's "worse, not better" outcome. So
# this gate reads the ink too, at vector precision, on every page.
#
# Both tools are stdlib-only and stand on tools/pdftext.py, like every other
# PDF-reading gate here (R-0803-02): check.sh must not acquire a wheel dependency, and
# the interpreter it actually runs on has no `pip` module at all (R-0803-157).
#
# Cost: +16.7s on this tree (68.4s -> 85.1s), measured — three bleed compiles ~15s,
# stamp 0.3s, gate 3.0s. Both failing directions were proved before it shipped
# (2026-08-09): an unstamped file FAILs on boxes, and a BLEED=false bleed compile FAILs
# with "fore-edge tab stops at the trim" on 131pp.
echo "== bleed gate (PB-1/R-0803-155 — the press form declares its trim AND bleeds its ink) =="
bleedtmp=$(mktemp -d)
while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  if /tmp/typst-bin/typst compile --ignore-system-fonts --input bleed=1 --font-path fonts "$entry" \
       "$bleedtmp/$slug.pdf" >/dev/null 2>&1 \
     && python3 tools/bleed_postprocess.py "$bleedtmp/$slug.pdf" >/dev/null; then
    python3 tools/bleed_gate.py "$bleedtmp/$slug.pdf" || fail=1
  else
    echo "   FAIL bleed/compile — $slug: press form did not compile or stamp"; fail=1
  fi
done 9< <(python3 - <<'PY'
import json
for v in json.load(open("volumes.json", encoding="utf-8")):
    print(f'{v["slug"]}\t{v["entry"]}')
PY
) </dev/null
rm -rf "$bleedtmp"

# ============================ font gate ============================
# FONT-1 / R-0803-161. Every face on the page must come from build/fonts. Pairs with
# --ignore-system-fonts above and does not replace it: the flag stops the host's fonts
# being reachable, this proves the result — the flag could be dropped from one producer
# and nothing else would say so. Reuses the screen PDFs check.sh already compiled;
# measured 0.7s over all 487 pages.
echo "== font gate (FONT-1/R-0803-161 — every glyph from a font this repo owns) =="
python3 tools/font_gate.py /tmp/check-*.pdf --fonts fonts || fail=1

# ======================= rule-coverage ratchet =======================
# R-0803-482, ratified at the 2026-08-19 coverage sitting; landed under
# HANDOFF-CODE-COVERAGE-FINAL §4. Every other gate in this file measures a PROPERTY of
# the book — pages, folios, ink, fonts, Hebrew, feed bijection. None of them measures
# whether a RULING still holds. So a ruled class gets swept once, and the next wave
# re-introduces one site of it in a file nobody re-greps: R-0803-471(1) removed the
# section eyebrow from startprayer() and its byte-clone in shofar.py kept printing one;
# R-0803-472(3) deleted standfirst()'s last caller and the dead definition sat in
# book.typ for a week; one payload would have set three spread flags nobody ruled. Each
# was caught by a human re-reading the corpus. This gate is that reading, mechanised:
# thirteen predicates, one per ruled class, each carrying the ruling ids that make it
# true — a predicate with no ruling is an opinion.
#
# IT FAILS ONLY ON GROWTH. A site inside a frozen census prints FROZEN and is
# exit-neutral; a frozen site that has VANISHED prints SHRUNK, which is a prompt to
# shorten the row in the commit that fixed it. The frozen censuses live in
# tests/rule-coverage-frozen.json, keyed by file identity and unit id with line numbers
# ADVISORY, every row carrying its ruling id — a ratchet whose baseline is a literal in
# its own source gets edited by whoever wants it to pass. That fixture also records the
# page doctrine's KNOWN-OPEN targets (machzor folio 33, deferred by R-0803-486(3)),
# printed as OPEN rows and never as failures: they are above every band the gates
# enforce, which is exactly why they need a written record instead of an allowlist entry.
#
# It must never be satisfiable by DELETING A NAME: `seasonmark` was once censused as
# dead code on a `seasonmark(` grep and is in fact live at 24 call sites in 10 files,
# every one of them a `seasonmark[...]` content-block call — deleting it would have taken
# the seasonal back-matter pointer out of every Amidah in three volumes. So every
# call-site count in the tool counts BOTH call forms.
#
# Source-level and PDF-free: no compile, ~4s, and it runs last so no gate above it
# moves. Both directions were proven at landing (HANDOFF-CODE-COVERAGE-FINAL-RETURN
# §6.1): a synthetic `#rubric([We rise.])` in a SCRATCH COPY of
# content/shared/maariv-shma.typ — the live tree untouched, and it greps 0 for the
# string — makes P1's sweep arm FAIL with the site named, exits nonzero, and moves the
# broad census by one in the same breath. A check that can only pass is not a check.
echo "== rule-coverage ratchet (R-0803-482 — one ratchet per ruled class, so a fixed rule cannot come back) =="
python3 tools/rule_coverage.py || fail=1

# ======================= licensed-text gate =======================
# R-0803-494(3) adopted the PAIRED instrument; R-0803-497(4),(5) wires it here, at the
# PUBLICATION BOUNDARY, and gives it the second test it was missing.
#
# WHY THE PAIRING, AND WHY NOT THE OLDER SCRIPT. tools/licensed_preflight.py matches
# licensed string literals ENTIRE. On 2026-08-20 it returned a correct `PASSED -- 0 hits`
# on a tracked file carrying 55 characters of a licensed translation, because the quote
# started partway through the literal. It still runs below -- its whole-literal view is a
# useful second opinion -- but A PASS FROM IT IS NOT A CLEARANCE and it cannot fail this
# gate. The bar is preflight_substr.py (24-char whitespace-normalized windows) feeding
# classify_runs.py, and classify_runs.py is what fails.
#
# WHY TWO TESTS, not one. Until R-0803-497(4) the classifier had exactly one: is the run's
# text already present in a public counterpart? That is necessary and not sufficient. Seven
# runs in build/** -- three distinct licensed literals across seven sites, 24 to 27 chars --
# are the SAME SCRIPTURAL VERSE quoted independently in a golden fixture, a manifest and two
# content files. Nothing was copied; they simply say the same few words of Torah. With one
# test they all read REAL LEAK, and wiring the gate would have turned this file red in seven
# places on a tree with nothing wrong with it. The same-verse test measures the COINCIDENT
# SPAN -- how far the agreement actually extends past the run, +/-80 chars each way -- and
# any span of 40 characters or more is REAL regardless. 40 is a bar, never a budget: the one
# true leak this instrument has caught was 55 characters.
#
# SCOPE IS THE RULING'S, not a convenience. ENFORCING = build/** plus every file on the
# public branch (public/main, the ref this repo actually publishes from). Those are the
# lanes where a licensed fragment becomes a licensing fact. REPORT-ONLY = critiques/,
# planning/, research/ -- Cowork's review records, all three confirmed absent from
# public/main, which is the premise that makes report-only legitimate. They emit ONE COUNT
# LINE AND CANNOT CHANGE THE EXIT CODE, and they are NOT edited: redacting a review record
# to quiet a scanner damages an authority document. Measured population there at wiring
# time: 134 flagged runs across 41 files (critiques/ 103, planning/ 19, research/ 12), runs
# 24-136 chars.
#
# THE ALLOWLIST EXEMPTS THE CLASSIFIED, NEVER THE LANE. tests/licensed-allowlist.json keys
# ruled exemptions by DERIVED HANDLE (sha256[:16] of the run's normalized text), never by
# path or line -- runs move, and the handle is encoding-independent, which matters because
# the gate log this instrument reads is written as a cp1252 read of UTF-8. Any NEW run in an
# enforcing lane that fails both tests fails this gate.
#
# ANCHORS YES, TEXT NEVER: every verdict is file:line, offsets, lengths and handles.
#
# Both directions were proven at landing, in scratch files held OUTSIDE the working tree
# (they hold licensed text; `git add -A` must not be able to reach them) and removed in a
# `finally`: a 60-char copied-context plant classifies REAL LEAK and exits 1; a single
# 24-char window wrapped in manufactured filler classifies INNOCENT-SAME-VERSE and exits 0.
# A check that can only pass is not a check.
#
# Source-only, no compile.
echo "== licensed gate (R-0803-497(4),(5) — the paired instrument at the publication boundary) =="
# THE PUBLISHED ARM READS THE REF'S OWN BLOBS, NOT THE WORKTREE. This is not fussiness:
# public/main is a CURATED branch with unrelated history and a different tree, so a
# published path may not exist here at all (26 of them do not), and a path that exists in
# both is a DIFFERENT FILE — liturgy-map/CAPTIONS.md is 21,015 bytes there and 56,030 here.
# Feeding published PATHS to the scanner while it reads PRIVATE BYTES would report the
# private file and call it the published one: the wrong answer in the direction that
# matters, since the whole point of this arm is what the world can actually see. So the ref
# is extracted to a temp dir OUTSIDE the tree and scanned there, and the temp prefix is
# rewritten to `public/main:` in the output so loci stay readable.
lic_enf=/tmp/lic-enforcing.txt
lic_pub=/tmp/lic-published.txt
lic_rep=/tmp/lic-reportonly.txt
: >"$lic_enf"; : >"$lic_pub"; : >"$lic_rep"
git -C .. ls-files build >>"$lic_enf"
sort -u "$lic_enf" -o "$lic_enf"
pubdir=""
if git -C .. rev-parse --verify --quiet public/main >/dev/null; then
  pubref=$(git -C .. rev-parse --short public/main)
  # The extraction dir is REPO-RELATIVE, under the gitignored tmp/, and NOT mktemp's /tmp.
  # On this repo's Windows toolchain MSYS rewrites /tmp for the shell, but the interpreter
  # is native python3, which resolves /tmp/x against the drive root instead, finds nothing,
  # and counts every path as unreadable-and-skipped -- so this arm reported "105 of 105
  # skipped" and PASSED while reading nothing whatsoever. A repo-relative path resolves
  # identically under git-bash, WSL and Linux. Extracted content is public by definition
  # (measured: 0 licensed runs anywhere on the ref) and tmp/ is gitignored, so nothing
  # licensed is placed where `git add -A` could reach it.
  pubdir=../tmp/lic-pubtree-$$
  rm -rf "$pubdir"; mkdir -p "$pubdir"
  if git -C .. archive public/main | tar -x -C "$pubdir" 2>/dev/null; then
    (cd "$pubdir" && find . -type f) | sed "s|^\./|tmp/lic-pubtree-$$/|" >>"$lic_pub"
    echo "   scope: build/** (worktree) + every file on public/main ($pubref, $(wc -l <"$lic_pub") files, read from the ref itself)"
  else
    echo "   NOTE licensed/scope — public/main resolved but could not be extracted; the"
    echo "        PUBLISHED arm did NOT run. A gap in coverage, not a clearance."
    : >"$lic_pub"
  fi
else
  # Not a clearance and not a pass: the published arm simply could not be scoped on this
  # machine (a clone with no `public` remote — the Action is one). build/** still enforces,
  # and the gap is NAMED so a green line here is never read as "the public branch is clean".
  echo "   NOTE licensed/scope — ref public/main not present on this machine, so the"
  echo "        PUBLISHED arm was NOT scoped. build/** below still enforces. This is a"
  echo "        gap in coverage, not a clearance."
fi
git -C .. ls-files critiques planning research >>"$lic_rep"
echo "   enforcing lane: $(wc -l <"$lic_enf") file(s)   report-only lane: $(wc -l <"$lic_rep") file(s)"
# The whole-literal second opinion — informational, chunked so no argv limit is hit, and
# its exit status deliberately discarded (`|| true`): IT IS NOT THE BAR.
lic_wl=$(xargs -a "$lic_enf" -r -n 200 python3 tools/licensed_preflight.py 2>/dev/null | grep -c "HIT" || true)
echo "   NOTE licensed/whole-literal — a SECOND OPINION, not the bar: a pass here is not a"
echo "        clearance (it returned 0 hits on a file carrying 55 licensed chars). $lic_wl hit line(s)"
if ! python3 tools/classify_runs.py --from "$lic_enf" --gate --label "licensed/build    "; then
  fail=1
fi
if [ -s "$lic_pub" ]; then
  if ! python3 tools/classify_runs.py --from "$lic_pub" --gate --label "licensed/published" | sed "s|tmp/lic-pubtree-$$/|public/main:|g"; then
    fail=1
  fi
fi
[ -n "$pubdir" ] && rm -rf "$pubdir"
# Report-only: ONE NOTE line. It cannot move `fail`, and gate mode keeps it from printing
# the token FAIL — check.sh's own log is tallied with a FAIL/OK grep, so the word alone
# would have added a phantom failure to every gate count from here on.
python3 tools/classify_runs.py --from "$lic_rep" --gate --report-only --label "licensed/review-lanes" || true

exit $fail

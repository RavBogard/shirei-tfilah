#!/usr/bin/env bash
# Re-baseline a volume's web-reader feed golden by the M13 isolated-copy method.
#
#   bash build/tools/regold-feed.sh <slug>            # DRY RUN: show the diff, write nothing
#   bash build/tools/regold-feed.sh <slug> --write    # ... and copy the new golden into place
#   bash build/tools/regold-feed.sh <slug> --create --write   # CREATE a first fixture
#                                                     (a scope decision -- see the guard below)
#
# WHY THIS EXISTS AS A SCRIPT. The method was recorded in prose
# (DECISIONS-LOG.md, M13) and reconstructed by hand each time it was needed. On
# 2026-08-04 that reconstruction failed on the first attempt and produced a golden
# carrying the LICENSED Friedman/Setel Mi Shebeirach: the placeholder was forced
# BEFORE the `[ -x /tmp/typst-bin/typst ] || bash setup.sh` line, and setup.sh runs
# select-mi-shebeirach.sh, which PREFERS the licensed local file -- so the force was
# silently undone underneath the command. It was caught by diffing and never
# committed. An earlier attempt failed the same way for a different reason:
# check.sh's `trap restore_selector EXIT` restores the licensed include before
# extraction runs. Two different mechanisms, one failure. So: never force the
# selector in the live tree, and never re-derive this by hand again.
#
# THE GUARANTEE IS STRUCTURAL, NOT TEXTUAL. In the isolated copy the licensed file is
# DELETED, so the placeholder is the only thing the selector can choose. Then the
# placeholder's own text is asserted present in the extracted feed. This is check.sh's
# doctrine, quoted from its own comment: "We never hardcode the licensed text -- we do
# not have it; force-placeholder + placeholder-presence is a strictly stronger
# guarantee than a licensed-fingerprint denylist." No licensed lyric appears in this
# file or anywhere in the repo.
#
# DRY RUN IS THE DEFAULT. A golden is a committed fixture that two gate checks measure
# against; overwriting one should be a decision, not a side effect.
set -euo pipefail
cd "$(dirname "$0")/.."          # -> build/

slug="${1:?usage: regold-feed.sh <slug> [--write] [--create] [--absorb <key>]...   (slug from volumes.json)}"
write=0
create=0
# --absorb <key>, repeatable: the top-level fields this fixture is deliberately taking
# on. Passed through to normalize_feed.py, which keeps them instead of refusing them.
# ABSORPTION LIVES HERE, IN THE WRITER, AND NEVER IN check.sh (R-0903-corpus-cw-21 §4):
# a checker that can be told to expect a key has stopped measuring it. The proof that an
# absorption was intended is the one-line diff below, which is also the licensing
# control -- see the 2026-08-04 header note on what hides in a large re-gold diff.
absorb=()
absorb_names=""
args=("${@:2}")
i=0
while [ "$i" -lt "${#args[@]}" ]; do
  a="${args[$i]}"
  case "$a" in
    --write)  write=1 ;;
    --create) create=1 ;;
    --absorb)
      i=$((i + 1))
      [ "$i" -lt "${#args[@]}" ] || { echo "regold-feed: --absorb needs a key name" >&2; exit 64; }
      absorb+=(--absorb "${args[$i]}")
      absorb_names="${absorb_names:+$absorb_names, }${args[$i]}"
      ;;
    *) echo "regold-feed: unknown flag $a" >&2; exit 64 ;;
  esac
  i=$((i + 1))
done

golden="tests/golden/$slug-feed.golden.json"
# The key-set + formatting template. Normally the fixture being re-baselined -- keeping
# exactly the committed fixture's keys is the whole point of CHECK 10.
#
# When CREATING a first fixture there is nothing to key off, and the first attempt used
# ANOTHER volume's golden as the template. That was wrong: the morning's feed carries a
# top-level `front` key the evening's does not, so the created fixture silently lacked it
# and check 10 then died on its own new golden ("extracted feed has top-level key(s) the
# golden does not: ['front']"). A volume's first fixture must take its key set from ITSELF.
# normalize_feed's job here is then only to pin the GOLDEN sentinels and the formatting.
template="$golden"
# The placeholder's distinctive classical-formula phrase -- the SAME string check.sh
# uses for feed check 8. If you change it there, change it here.
PLACEHOLDER_FINGERPRINT="r'fuat hanefesh ur'fuat haguf"

entry=$(python3 - "$slug" <<'PY'
import json, sys
for v in json.load(open("volumes.json", encoding="utf-8")):
    if v["slug"] == sys.argv[1]:
        print(v["entry"]); break
else:
    sys.exit(f"regold-feed: no volume {sys.argv[1]!r} in volumes.json")
PY
)

if [ ! -f "$golden" ]; then
  if [ "$create" != 1 ]; then
    echo "regold-feed: $slug has no golden fixture at build/$golden." >&2
    echo "  This tool RE-baselines an existing fixture. CREATING a first golden brings a" >&2
    echo "  volume into the web-reader feed pipeline and makes feed checks 1-10 binding on" >&2
    echo "  it forever -- that is a scope decision, not a re-baseline. Route it to Cowork." >&2
    echo "  It WAS routed, and ruled: R-0803-376 (2026-08-16) orders goldens for the machzor" >&2
    echo "  and the morning so check 5 polices the footnote-only class in every volume." >&2
    echo "  Pass --create --write to act on that ruling." >&2
    exit 2
  fi
  # The new fixture's key set is the extraction's own -- see the note at `template=` above.
  template="/tmp/regold-$slug-raw.json"
  echo "regold-feed: CREATING a first golden for $slug (R-0803-376/379); key set taken from this volume's own extraction"
  [ "$write" = 1 ] || { echo "regold-feed: --create needs --write; there is no diff to dry-run against." >&2; exit 64; }
fi

work="/tmp/regold-$slug"
rm -rf "$work"; mkdir -p "$work"
# On Windows, `cp -a .` can spend minutes copying generated PDFs and other ignored
# workspace residue even though the isolated proof needs only the tracked source tree.
# The archive mode keeps the same isolation boundary while refusing a dirty build tree:
# it can therefore never silently omit a declaration being re-baselined.
case "${REGOLD_COPY_METHOD:-copy}" in
  copy)
    cp -a . "$work/build"
    ;;
  git-archive)
    git -C .. diff-index --quiet HEAD -- build || {
      echo "regold-feed: git-archive mode requires a build/ tree committed at HEAD." >&2
      echo "  Commit or use the default copy method; archive mode must not omit local declarations." >&2
      exit 1
    }
    git -C .. archive --format=tar HEAD build | tar -xf - -C "$work"
    ;;
  *)
    echo "regold-feed: unknown REGOLD_COPY_METHOD '$REGOLD_COPY_METHOD'" >&2
    exit 64
    ;;
esac
cd "$work/build"

# 1. Toolchain FIRST. setup.sh regenerates the selector and prefers the licensed file,
#    so anything forced before this line is reverted underneath us.
[ -x /tmp/typst-bin/typst ] || bash setup.sh >/dev/null

# 2. Structure over text: remove the licensed file(s) from the COPY, then let the
#    selector regenerate with only one possible choice.
#    R-0803-269: there are TWO licensed files and TWO selectors, and this script deleted
#    only one of them. The evening book reaches the licensed text solely through
#    mi-shebeirach.typ, so the evening golden was never affected (verified 2026-08-14 by
#    fingerprinting the committed fixture: 42/54 public-only tokens in the healing unit,
#    licensed-only tokens at the same noise level as every other unit). But
#    content/shared/torah-service-body.typ includes mi-shebeirach-verses.typ DIRECTLY, so
#    the moment a machzor or Shacharit golden is created, a one-file delete would bake in
#    the licensed verses on any machine that has them. Delete both; guard both.
#    R-0803-407 (P1, 2026-08-17): there is a THIRD licensed file and a SECOND selector,
#    and this script knew about neither -- `reading-translations-local.typ` (the JPS
#    Tanakh: Gender-Sensitive Edition text, licensed, gitignored) which
#    select-reading-translations.sh prefers whenever it is present. It did not leak
#    licensed text into a fixture, because the reading translations do not reach the
#    feed at all (measured: the two Torah Reading units carry rubrics and CRC's own
#    teaching English, nothing else). It did something quieter and worse: it changed the
#    PAGINATION the fixture records. The machzor is 263 pages with the licensed
#    translations and 259 with the public excerpts, so a golden created on Daniel's
#    machine carries folios from a book CI cannot build -- and CI runs check.sh
#    (.github/workflows/build-siddur.yml) on a checkout that has no licensed file. A
#    machzor golden created before this line existed would have failed CI on the next
#    push, on every folio past the Torah service. Delete all three; guard all three.
rm -f typst/content/shared/mi-shebeirach-local.typ
rm -f typst/content/shared/mi-shebeirach-verses-local.typ
rm -f typst/content/rosh-hashanah/reading-translations-local.typ
bash select-mi-shebeirach.sh >/dev/null
bash select-reading-translations.sh >/dev/null

grep -qx '#include "mi-shebeirach-placeholder.typ"' typst/content/shared/mi-shebeirach.typ || {
  echo "regold-feed: GUARD FAILED — selector is not the placeholder:" >&2
  cat typst/content/shared/mi-shebeirach.typ >&2; exit 1; }
grep -qx '#include "mi-shebeirach-verses-public.typ"' typst/content/shared/mi-shebeirach-verses.typ || {
  echo "regold-feed: GUARD FAILED — verses selector is not the public file:" >&2
  cat typst/content/shared/mi-shebeirach-verses.typ >&2; exit 1; }
[ ! -f typst/content/shared/mi-shebeirach-local.typ ] || {
  echo "regold-feed: GUARD FAILED — licensed local file present in the isolated copy" >&2; exit 1; }
[ ! -f typst/content/shared/mi-shebeirach-verses-local.typ ] || {
  echo "regold-feed: GUARD FAILED — licensed verses file present in the isolated copy" >&2; exit 1; }
# -F, not the bare -x the two Mi Shebeirach guards use: this selector line ends in a
# literal `*`, which BRE would read as a quantifier and quietly never match.
grep -qxF '#import "reading-translations-public.typ": *' typst/content/rosh-hashanah/reading-translations.typ || {
  echo "regold-feed: GUARD FAILED — reading-translations selector is not the public file:" >&2
  cat typst/content/rosh-hashanah/reading-translations.typ >&2; exit 1; }
[ ! -f typst/content/rosh-hashanah/reading-translations-local.typ ] || {
  echo "regold-feed: GUARD FAILED — licensed JPS reading translations present in the isolated copy" >&2; exit 1; }

# 3. Compile, count pages with the vendored extractor (no poppler in the sandbox).
/tmp/typst-bin/typst compile --font-path fonts "$entry" /tmp/regold-$slug.pdf
pages=$(python3 tools/pdftext.py "/tmp/regold-$slug.pdf" --count)
echo "regold-feed: $slug compiled at $pages pages"

python3 tools/extract_feed.py \
  --entry "$entry" --slug "$slug" --volume-json volumes.json \
  --git-sha GOLDEN --pages "$pages" --built-at GOLDEN --lane public \
  --typst /tmp/typst-bin/typst --font-path fonts --out /tmp/regold-$slug-raw.json

# 4. Assert the placeholder text IS in the feed. Positive assertion, no denylist.
# Apostrophe-insensitive, like check.sh feed check 8: R-0803-64 swept the
# placeholder's r'fuat to r’fuat, and a hard-coded straight glyph here would
# abort a regold that is in fact perfectly clean. Fold both sides.
python3 -c "import sys
fold = lambda s: s.replace(chr(0x2019), chr(0x27))
raw = open(sys.argv[2], encoding='utf-8').read()
sys.exit(0 if fold(sys.argv[1]) in fold(raw) else 1)" "$PLACEHOLDER_FINGERPRINT" "/tmp/regold-$slug-raw.json" || {
  echo "regold-feed: GUARD FAILED — placeholder fingerprint absent from the extracted feed." >&2
  echo "  Do NOT write this golden. Something other than the placeholder was rendered." >&2
  exit 1; }
echo "regold-feed: guard OK — placeholder text present in the extracted feed"

# 5. Normalize to the existing fixture's exact key set and formatting, and pin
#    provenance to the GOLDEN sentinels so it does not churn on every commit.
#    SHARED with check.sh's feed CHECK 10 (R-0803-115), which compares today's
#    extraction against the committed golden at byte level: if the writer and the
#    checker normalized differently by one space, the gate would fail on a clean
#    tree and re-baselining would launder the very drift it exists to catch. One
#    implementation, two callers -- tools/normalize_feed.py.
python3 tools/normalize_feed.py "$template" "/tmp/regold-$slug-raw.json" \
  "/tmp/regold-$slug-new.json" ${absorb[@]+"${absorb[@]}"}

echo
if [ -n "$absorb_names" ]; then
  echo "=== absorbing top-level key(s) BY NAME: $absorb_names ==="
fi
if [ ! -f "$golden" ]; then
  echo "=== NEW fixture — no prior golden to diff against ==="
  golden_for_diff=/dev/null
else
  echo "=== diff: current golden -> regenerated ==="
  golden_for_diff="$golden"
fi
diff -u "$golden_for_diff" "/tmp/regold-$slug-new.json" || true
# The `|| true` is load-bearing, and its absence made this script unusable. `diff`
# exits 1 whenever the files differ -- i.e. in every case a re-baseline is actually
# wanted -- and with `set -euo pipefail` at the top, pipefail propagated that 1 out of
# the command substitution and `set -e` killed the script mid-diff. So the tool aborted
# before printing its own line count, before the per-unit summary, and before it could
# ever reach `--write`: a regold tool that could only run when there was nothing to
# regold. The `diff -u` display line above was already guarded; this one was not.  Found 2026-08-04 when
# the SITTING-FOLLOWUP order asked for a deliberate re-baseline and got exit 1.
lines=$({ diff "$golden_for_diff" "/tmp/regold-$slug-new.json" || true; } | wc -l | tr -d ' ')
echo "=== diff is $lines line(s) (\`diff | wc -l\`, the figure the handoffs quote) ==="

[ "$golden_for_diff" = /dev/null ] || python3 tools/normalize_feed.py --summary "$golden" "/tmp/regold-$slug-new.json"

cd - >/dev/null
if [ "$write" = 1 ]; then
  cp "/tmp/regold-$slug-new.json" "$golden"
  echo
  echo "WROTE build/$golden — confirm the diff above is entirely intended, then commit it."
else
  echo
  echo "DRY RUN — nothing written. Re-run with --write once the diff above is what you expect."
fi

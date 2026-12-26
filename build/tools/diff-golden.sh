#!/usr/bin/env bash
# Regenerate the shabbat-maariv feed fresh (with the printing block normalized
# to GOLDEN, matching the committed fixture's normalized form) and diff it
# against the committed golden fixture. Exact match -> GOLDEN MATCH, exit 0.
# Any difference -> print the diff, exit non-zero. A mismatch is EXPECTED
# whenever liturgy changes; regenerate the golden deliberately in that case
# (see build/tests/golden/shabbat-maariv-feed.golden.json).
#
# The golden fixture is placeholder-based (Rights ruling: every public feed —
# including CRC's own — carries only the placeholder Mi Shebeirach). We force
# that selector before extracting, then restore the machine's active selector
# (which prefers a licensed mi-shebeirach-local.typ if present) via a trap —
# mirrors check.sh's feed gate, so this script gives the same answer whether
# or not the running machine has the gitignored licensed local file.
set -euo pipefail
cd "$(dirname "$0")/.."          # -> build/

golden="tests/golden/shabbat-maariv-feed.golden.json"
fresh="$(mktemp /tmp/shabbat-maariv-feed.fresh.XXXXXX.json)"
trap 'rm -f "$fresh" "$fresh.pdf"; bash select-mi-shebeirach.sh >/dev/null 2>&1 || true' EXIT

[ -x /tmp/typst-bin/typst ] || bash setup.sh
# R-0803-269: force the public lane on BOTH selectors, exactly as check.sh:130-140 does.
# mi-shebeirach.typ alone leaves mi-shebeirach-verses.typ pointing at the gitignored
# licensed file, which content/shared/torah-service-body.typ includes directly.
printf '#include "mi-shebeirach-placeholder.typ"\n' > typst/content/shared/mi-shebeirach.typ
printf '#include "mi-shebeirach-verses-public.typ"\n' > typst/content/shared/mi-shebeirach-verses.typ
if ! grep -qx '#include "mi-shebeirach-placeholder.typ"' typst/content/shared/mi-shebeirach.typ; then
  echo "diff-golden: could not force placeholder Mi Shebeirach (licensing guarantee broken)" >&2
  exit 1
fi
if ! grep -qx '#include "mi-shebeirach-verses-public.typ"' typst/content/shared/mi-shebeirach-verses.typ; then
  echo "diff-golden: could not force public Mi Shebeirach verses (licensing guarantee broken)" >&2
  exit 1
fi

# THE PAGE COUNT IS MEASURED, NOT CARRIED (2026-09-20, R-0920-code-10). This line read
# `--pages 72` as a literal. The Friday-night volume is 75 pages and has been for some
# time, so every fresh feed this script built differed from the golden on exactly that
# field and the comparison could never pass. Nothing noticed, because the only lane that
# runs it is CI's `build` job -- which had not executed since 2026-08-30 (R-0919-code-4),
# and before that ran the gate first and failed there. check.sh's own golden arm passes
# the count it measured from its own compile, which is why the gate stayed green over a
# script that could not.
#
# Measuring keeps the comparison honest in the direction it is meant to be honest: the
# GOLDEN still carries the ruled page count, so a wave that repaginates the book makes
# this diff fail on the `pages` line and demands a deliberate regold -- which is the
# workflow this file's own header describes.
"${TYPST:-/tmp/typst-bin/typst}" compile --font-path fonts \
  typst/shirei-shabbat-FULL.typ "$fresh.pdf"
pages=$(python3 tools/pdftext.py --count "$fresh.pdf")
rm -f "$fresh.pdf"
case "$pages" in ''|*[!0-9]*)
  echo "diff-golden: could not measure the page count of the forced-public compile" >&2
  exit 1 ;;
esac

python3 tools/extract_feed.py \
  --entry typst/shirei-shabbat-FULL.typ \
  --slug shabbat-maariv \
  --volume-json volumes.json \
  --git-sha GOLDEN --pages "$pages" --built-at GOLDEN \
  --typst /tmp/typst-bin/typst --font-path fonts \
  --out "$fresh"

if diff -u "$golden" "$fresh" > /tmp/golden.diff; then
  echo "GOLDEN MATCH"
  exit 0
else
  echo "GOLDEN MISMATCH — feed differs from committed golden:"
  cat /tmp/golden.diff
  exit 1
fi

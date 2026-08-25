#!/usr/bin/env bash
# pngall.sh — export EVERY page of a volume as a PNG, for the Phase-2 gauntlet.
#
#   bash build/tools/pngall.sh <slug> [ppi]        # default 100 ppi
#   bash build/tools/pngall.sh <slug> --pages 1-3  # proof a few pages, same naming
#
# WHY THIS EXISTS. planning/CAMPAIGN-GAUNTLET-PHASE2.md §2 makes a fresh PNG set a
# pre-flight requirement and points at `python3 planning/measure.py pngall <slug>`.
# That path cannot run here: measure.py's render code (and pngall at :378) shells out
# to `pdftoppm`, and there is no poppler in this environment -- the same absence
# pdftext.py was written around ("no poppler, no mutool, no pypdf, no PyMuPDF").
# Typst exports PNG natively, so the vendored toolchain can do the whole job with no
# new dependency. Naming matches the brief exactly: <slug>-p001.png … <slug>-pNNN.png,
# via typst's own `{0p}` placeholder, which pads to the width of the page count.
#
# THE PRINT FORM IS WHAT GETS RENDERED. Selectors are regenerated first, so on
# Daniel's machine the seats read the book CRC actually prints (licensed Mi Shebeirach
# included) rather than the public placeholder. proofs/ is gitignored, so no licensed
# page image can be committed -- checked below, not assumed.
#
# EVERY SET CARRIES ITS PROVENANCE. A stale PNG set is the failure the brief warns
# about: a seat files findings against page numbers that no longer exist. MANIFEST.txt
# records the git SHA, the page count and the date, so staleness is checkable rather
# than remembered.
set -euo pipefail
cd "$(dirname "$0")/.."          # -> build/

slug="${1:?usage: pngall.sh <slug> [ppi] [--pages RANGE]   (slug from volumes.json)}"
shift
ppi=100
pages_arg=()
while [ $# -gt 0 ]; do
  case "$1" in
    --pages) pages_arg=(--pages "$2"); shift 2 ;;
    *)       ppi="$1"; shift ;;
  esac
done

entry=$(python3 - "$slug" <<'PY'
import json, sys
for v in json.load(open("volumes.json", encoding="utf-8")):
    if v["slug"] == sys.argv[1]:
        print(v["entry"]); break
else:
    sys.exit(f"pngall: no volume {sys.argv[1]!r} in volumes.json")
PY
)

[ -x /tmp/typst-bin/typst ] || bash setup.sh >/dev/null
bash select-mi-shebeirach.sh

# proofs/ must be ignored: these images can carry the licensed setting.
if ! git -C .. check-ignore -q proofs; then
  echo "pngall: REFUSING — proofs/ is not gitignored, so a licensed page image could be" >&2
  echo "  committed. Restore the proofs/ line in .gitignore before rendering." >&2
  exit 1
fi

stamp=$(git -C .. log -1 --format=%cd --date=format:%Y-%m-%d)
sha=$(git -C .. rev-parse --short HEAD)
out="../proofs/$slug-png-$stamp"
mkdir -p "$out"

echo "pngall: $slug -> proofs/$slug-png-$stamp/  at ${ppi}ppi (HEAD $sha)"
/tmp/typst-bin/typst compile --font-path fonts --format png --ppi "$ppi" \
  "${pages_arg[@]}" "$entry" "$out/$slug-p{0p}.png"

n=$(find "$out" -maxdepth 1 -name "$slug-p*.png" | wc -l | tr -d ' ')
cat > "$out/MANIFEST.txt" <<EOF
volume:      $slug
entry:       $entry
git:         $sha
committed:   $stamp
rendered at: ${ppi} ppi
files:       $n
selector:    $(cat typst/content/shared/mi-shebeirach.typ)
verses:      $(cat typst/content/shared/mi-shebeirach-verses.typ)

A seat reading these pages is reading the book as of git $sha. If HEAD has moved and
any wave repaginated or changed a page, RE-RENDER before dispatching -- findings keyed
to page numbers from a stale set are findings against pages that do not exist.
EOF
echo "pngall: wrote $n page image(s) + MANIFEST.txt"

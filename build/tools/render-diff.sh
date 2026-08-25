#!/usr/bin/env bash
# Render every page to PNG at 150ppi and sha256 them, to verify a string-identical
# refactor leaves a shipped PDF pixel-identical — and, when a change IS intended, to
# prove it is confined to the pages it was supposed to touch (MM-1, 2026-07-25).
#
# Usage:
#   bash build/tools/render-diff.sh <label> [entry]     record hashes -> build/.rdiff/<label>.sha
#   bash build/tools/render-diff.sh --compare <a> <b>   report exactly which pages differ
#
# `entry` is a path relative to build/ and DEFAULTS to the evening book, so every
# label recorded before this file was parameterized keeps its original meaning.
#   evening   typst/shirei-shabbat-FULL.typ        (the default; print-locked, must stay exact)
#   shacharit typst/shirei-shabbat-SHACHARIT.typ
#   machzor   typst/shirei-tshuvah-FULL.typ
#
# The Mi Shebeirach selection is deliberately left as it was (select-mi-shebeirach.sh,
# which prefers the licensed local file when present). Do not "fix" it to match
# check.sh's forced placeholder: that would silently change what every existing
# .rdiff/*.sha baseline means. Compare like with like instead.
set -euo pipefail
cd "$(dirname "$0")/.."          # -> build/

# ---------------- compare mode ------------------------------------------------
if [ "${1:-}" = "--compare" ]; then
  a="${2:?usage: render-diff.sh --compare <label-a> <label-b>}"
  b="${3:?usage: render-diff.sh --compare <label-a> <label-b>}"
  fa=".rdiff/$a.sha"; fb=".rdiff/$b.sha"
  for f in "$fa" "$fb"; do
    [ -f "$f" ] || { echo "render-diff: no such baseline: build/$f" >&2; exit 2; }
  done
  python3 - "$fa" "$fb" "$a" "$b" <<'PY'
import re, sys
fa, fb, la, lb = sys.argv[1:5]

def load(p):
    out = {}
    for line in open(p, encoding="utf-8"):
        line = line.strip()
        # Skip blanks and any header/comment line: a baseline may carry a
        # `# rdiff entry=… src=…` provenance line, and a one-token line must not
        # crash the unpack.
        if not line or line.startswith("#"):
            continue
        parts = line.split(None, 1)
        if len(parts) != 2:
            continue
        h, name = parts
        m = re.search(r"p-(\d+)\.png", name)
        if m:
            out[int(m.group(1))] = h
    return out

A, B = load(fa), load(fb)
only_a = sorted(set(A) - set(B))
only_b = sorted(set(B) - set(A))
changed = sorted(p for p in set(A) & set(B) if A[p] != B[p])

def fmt(ns):
    return ", ".join(str(n) for n in ns) if ns else "(none)"

print("render-diff: %s = %d pages | %s = %d pages" % (la, len(A), lb, len(B)))
print("  pages CHANGED:      %s" % fmt(changed))
print("  pages only in %-5s %s" % (la + ":", fmt(only_a)))
print("  pages only in %-5s %s" % (lb + ":", fmt(only_b)))
if not changed and not only_a and not only_b:
    print("  => PIXEL-IDENTICAL")
    sys.exit(0)
print("  => %d changed, %d dropped, %d added — confirm every one was intended"
      % (len(changed), len(only_a), len(only_b)))
sys.exit(1)
PY
  exit $?
fi

# ---------------- source fingerprint ------------------------------------------
# An exact content hash of everything that can change a rendered page: every .typ
# under typst/ (which includes the edition manifests AND the generated Mi Shebeirach
# selector, whose choice changes the output) plus volumes.json. Deliberately NOT the
# git SHA: most waves are verified against a DIRTY tree, so a commit id would claim
# two different trees were the same one. Fonts and the vendored binary are excluded --
# they do not change, and if they ever do, that is a re-baseline-everything event.
fingerprint() {
  {
    find typst -type f -name '*.typ' -print0 | sort -z | xargs -0 sha256sum
    sha256sum volumes.json
  } | sha256sum | cut -c1-16
}

if [ "${1:-}" = "--provenance" ]; then
  lbl="${2:?usage: render-diff.sh --provenance <label>}"
  f=".rdiff/$lbl.sha"
  [ -f "$f" ] || { echo "render-diff: no such baseline: build/$f" >&2; exit 2; }
  hdr=$(grep -m1 '^# rdiff ' "$f" || true)
  if [ -z "$hdr" ]; then
    echo "$lbl: recorded BEFORE provenance headers existed — tree unknown, cannot be reused safely"
    exit 3
  fi
  echo "$hdr"
  now=$(fingerprint)
  case "$hdr" in
    *"src=$now"*)
      echo "  => CURRENT: matches the working tree (src=$now) — safe to reuse as a pre-state"
      exit 0 ;;
    *)
      echo "  => STALE: working tree is src=$now; re-record before comparing"
      exit 1 ;;
  esac
fi

# ---------------- record mode -------------------------------------------------
label="${1:?usage: render-diff.sh <label> [entry]   |   render-diff.sh --compare <a> <b>   |   render-diff.sh --provenance <label>}"
entry="${2:-typst/shirei-shabbat-FULL.typ}"
[ -f "$entry" ] || { echo "render-diff: no such entry: build/$entry" >&2; exit 2; }
[ -x /tmp/typst-bin/typst ] || bash setup.sh
bash select-mi-shebeirach.sh     # match check.sh's Mi Shebeirach selection
mkdir -p .rdiff
png="/tmp/rdiff-png-$label"; rm -rf "$png"; mkdir -p "$png"
/tmp/typst-bin/typst compile --font-path fonts \
  --format png --ppi 150 "$entry" "$png/p-{p}.png"
# The header is a `#` line; --compare's parser matches only p-<n>.png names, so every
# baseline recorded before this existed still compares exactly as it always did.
{
  echo "# rdiff entry=$entry src=$(fingerprint) git=$(git rev-parse --short HEAD 2>/dev/null || echo none)"
  ( cd "$png" && sha256sum p-*.png | sort )
} > ".rdiff/$label.sha"
echo "wrote build/.rdiff/$label.sha ($(grep -c 'p-.*\.png' ".rdiff/$label.sha") pages, entry: $entry)"

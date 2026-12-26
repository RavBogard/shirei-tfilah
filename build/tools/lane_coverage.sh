#!/usr/bin/env bash
# LANE COVERAGE (R-0803-450(7), 2026-08-18) — the second, PUBLIC-lane compile.
#
#   bash tools/lane_coverage.sh            # every volume in volumes.json
#   bash tools/lane_coverage.sh <slug>     # one volume
#
# WHY THIS EXISTS. check.sh runs the spread and furniture gates on the LIVE tree —
# whichever lane the machine holds. On Daniel's machine that is the LICENSED book; on CI
# it is the PUBLIC one, because CI has no licensed file. Between the two environments both
# lanes get measured, but NEITHER ENVIRONMENT MEASURES BOTH, and the two books are not the
# same length: the machzor is 267 pages with the licensed JPS reading translations and 263
# without. Four pages is a parity swing, and parity is exactly what the spread gate
# checks — so a spread:true unit can open on a verso in one lane and a recto in the other,
# and each environment would report OK on the only lane it can see. check.sh's own comment
# named this gap and said a second compile "is not ruled". R-0803-450(7) rules it.
#
# WHAT IT DOES. Builds ONE isolated public copy of build/ (the regold-feed.sh method: the
# licensed files are DELETED in the copy, so the selector has only one thing to choose, and
# all three selector lines are then asserted). Compiles each volume there and compares the
# page count with the live-lane PDF check.sh already built. Where the two agree, there is
# nothing a second measurement could find and the tool says so. WHERE THEY DIVERGE it runs
# the spread, furniture AND FOOTNOTE-TAIL gates against the public book too — the last of
# those added by R-0803-502(3), 2026-08-21.
#
# THE LIVE TREE IS NEVER FORCED. That rule is not stylistic: R-0803-269 and R-0803-407
# both record goldens or measurements silently taken on the wrong lane because a selector
# was forced in place and then regenerated underneath the command. Everything here happens
# in the copy.
set -uo pipefail
cd "$(dirname "$0")/.."          # -> build/

want="${1:-}"
fail=0
work=/tmp/lane-public

# Toolchain FIRST: setup.sh runs the selector scripts, which PREFER the licensed files.
# Anything deleted before this line comes back.
[ -x /tmp/typst-bin/typst ] || bash setup.sh >/dev/null

rm -rf "$work"; mkdir -p "$work"
cp -a . "$work/build"
(
  cd "$work/build"
  rm -f typst/content/shared/mi-shebeirach-local.typ
  rm -f typst/content/shared/mi-shebeirach-verses-local.typ
  rm -f typst/content/rosh-hashanah/reading-translations-local.typ
  # R-0831-legacy-2 §1: whole licensed CONTENT DIRECTORIES go too. This tool's contract
  # is that the copy is the PUBLIC book — "the licensed files are DELETED in the copy" —
  # and `cp -a .` above copies gitignored files, so without this line the public copy
  # would hold a volume no public clone can ever have. Derived from volumes.json, not
  # hardcoded, so a second licensed volume is covered by declaring it there.
  python3 - <<'PY' | while IFS= read -r d; do [ -n "$d" ] && rm -rf "$d"; done
import tools.volumes as V
for _slug, cdir in V.licensed_lanes():
    # An rm -rf takes its path from a data file, so constrain it here rather than
    # trusting the file: relative, under typst/, no traversal. Anything else is
    # named and skipped instead of deleted.
    if cdir.startswith("typst/") and ".." not in cdir.split("/"):
        print(cdir)
PY
  bash select-mi-shebeirach.sh >/dev/null
  bash select-reading-translations.sh >/dev/null
)
# Structure, then assertion — the same belt-and-suspenders regold-feed.sh uses. -qxF for
# the reading-translations line because it ends in a literal `*`, which BRE reads as a
# quantifier (the bug that made an earlier guard unable to ever match).
guard_ok=1
grep -qx '#include "mi-shebeirach-placeholder.typ"' "$work/build/typst/content/shared/mi-shebeirach.typ" || guard_ok=0
grep -qx '#include "mi-shebeirach-verses-public.typ"' "$work/build/typst/content/shared/mi-shebeirach-verses.typ" || guard_ok=0
grep -qxF '#import "reading-translations-public.typ": *' "$work/build/typst/content/rosh-hashanah/reading-translations.typ" || guard_ok=0
for f in typst/content/shared/mi-shebeirach-local.typ \
         typst/content/shared/mi-shebeirach-verses-local.typ \
         typst/content/rosh-hashanah/reading-translations-local.typ; do
  [ ! -f "$work/build/$f" ] || guard_ok=0
done
if [ "$guard_ok" != 1 ]; then
  echo "   FAIL lane/public-copy — could not build an isolated PUBLIC copy (selector guard failed)"
  exit 1
fi

# Say what this run will NOT measure, before it measures anything (R-0803-163).
python3 - <<'PY'
import tools.volumes as V
for slug, cdir, lane in V.absent():
    print("   SKIP lane/%s — content absent from this clone (%s lane); nothing to compile"
          % (slug, lane))
for slug, lane in V.single_lane():
    print("   SKIP lane/%s — no public lane exists: this volume's content is licensed"
          % slug)
    print("        WHOLE and gitignored, so the public copy holds no book to compare.")
    print("        There is no parity swing to find, which is the point of this gate.")
PY

while IFS=$'\t' read -r -u 9 slug entry; do
  [ -n "$slug" ] || continue
  [ -z "$want" ] || [ "$want" = "$slug" ] || continue

  live_pdf="/tmp/check-$slug.pdf"
  if [ ! -f "$live_pdf" ]; then
    echo "   SKIP lane/$slug — no live-lane PDF at $live_pdf; run this from check.sh, or compile first"
    continue
  fi
  live_pages=$(python3 tools/pdftext.py "$live_pdf" --count)

  pub_pdf="/tmp/lane-public-$slug.pdf"
  ( cd "$work/build" && /tmp/typst-bin/typst compile --root . --ignore-system-fonts \
      --font-path fonts "$entry" "$pub_pdf" ) 2>"/tmp/lane-$slug.err" || {
    echo "   FAIL lane/$slug — the PUBLIC lane does not compile:"
    sed 's/^/          /' "/tmp/lane-$slug.err"; fail=1; continue; }
  pub_pages=$(python3 tools/pdftext.py "$pub_pdf" --count)

  if [ "$live_pages" = "$pub_pages" ]; then
    echo "   OK   lane/$slug — lanes agree at ${pub_pages}pp; the gates above measured both"
    continue
  fi

  echo "   NOTE lane/$slug — lanes DIVERGE: live ${live_pages}pp vs public ${pub_pages}pp."
  echo "        The gates above measured the live lane only. Re-running spread + furniture"
  echo "        against the public book, which is the one CI builds."
  ( cd "$work/build" && python3 tools/check_spread.py --entry "$entry" --slug "$slug" \
      --manifest "typst/editions/$slug.typ" --typst /tmp/typst-bin/typst --font-path fonts ) \
    | sed 's/^   \(OK\|FAIL\|NOTE\|SKIP\|REPORT\)  */   \1   public-lane · /' \
    || fail=1
  ( cd "$work/build" && python3 tools/furniture_scan.py --entry "$entry" --slug "$slug" \
      --typst /tmp/typst-bin/typst --font-path fonts --allowlist tests/furniture-allowlist.json ) \
    | sed 's/^   \(OK\|FAIL\|NOTE\|SKIP\|REPORT\)  */   \1   public-lane · /' \
    || fail=1
  # R-0803-502(3) (Daniel, 2026-08-21): THE FOOTNOTE-TAIL GATE JOINS THIS LANE. The gate
  # reads only the live tree, so the book a fork actually gets had never been checked for
  # R-0803-252.3a in its own lane — and R-0803-252.3a is a PARITY-SENSITIVE defect (a
  # paragraph outliving a leaf turn onto a footnote page), so it is exactly the class that
  # can be clean in one lane and broken in the other at a different page count. It runs
  # here, in the diverge branch, for the same reason spread and furniture do: where the
  # lanes agree there is nothing a second measurement could find.
  ( cd "$work/build" && python3 tools/footnote_tail_gate.py --entry "$entry" --slug "$slug" \
      --pdf "$pub_pdf" --typst /tmp/typst-bin/typst --font-path fonts \
      --exempt-file tests/geometry-allowlist.json ) \
    | sed 's/^   \(OK\|FAIL\|NOTE\|SKIP\|REPORT\)  */   \1   public-lane · /' \
    || fail=1
done 9< <(python3 - <<'PY'
# R-0831-legacy-2 §1: two_lane(), not the whole registry. A volume whose content is
# licensed WHOLE has no public lane to diverge from — the public copy does not hold a
# shorter book, it holds no book — and one whose content is absent from this clone has
# nothing to compile at all. Both are stated above rather than dropped silently.
import tools.volumes as V
for v in V.two_lane():
    print(f'{v["slug"]}\t{v["entry"]}')
PY
) </dev/null

exit "$fail"

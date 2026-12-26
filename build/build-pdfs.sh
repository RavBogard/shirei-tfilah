#!/usr/bin/env bash
# Production build: every distribution FORM of every volume, into dist/.
#
#   bash build/build-pdfs.sh
#
# Forms per volume (applied uniformly to every entry in build/volumes.json):
#   screen  — the true-trim PDF straight from Typst (e.g. 7x10), for reading on a
#             screen or handing to a print shop.        → dist/<pdf>
#   press   — the SAME source compiled with `--input bleed=1`: a 7.25x10.25 media box
#             with a 0.125in bleed on every side, then TrimBox/BleedBox stamped by
#             tools/bleed_postprocess.py and verified by tools/bleed_gate.py. This is
#             the form a print shop receives (PB-1 / R-0803-150..151). It is NOT for
#             reading and is NOT published to the site.  → dist/<pdf>-press.pdf
#   letter  — that PDF imposed on US Letter with corner crop marks + a duplex
#             caption, for double-sided home printing.  → dist/<pdf>-print-letter.pdf
#             (build/impose_letter.py; trim is read from each page's mediabox and
#              the caption's title comes from volumes.json, so it is volume-agnostic.
#              Centered ⇒ front/back align for cutting.)
#   feed    — the web-reader's structured JSON (`typst query <ss-feed>`, extracted
#             by tools/extract_feed.py, schema-validated by tools/validate_feed.py).
#             → dist/<slug>-feed.json
#             The screen/letter forms above use whichever Mi Shebeirach selector is
#             ACTIVE (Daniel's licensed local setting if present). The feed is
#             different: per the Rights ruling, EVERY public feed — including
#             CRC's own — carries only the placeholder Mi Shebeirach, so overlay/
#             API consumers never receive licensed text. We force the placeholder
#             selector immediately before the `typst query`, then restore the
#             active selector afterward (mirrors check.sh's feed gate).
#   After all volumes: dist/feeds.json — an index of {slug, title, title_he, feed,
#   pdf, printLetter} so the reader can enumerate volumes without hardcoding.
#
# This is what CI runs (the build / pages / release jobs in build-siddur.yml).
# check.sh stays the fast integrity GATE; this is the shippable-artifact build.
#
# Zero-network invariant: the Typst compile uses only the vendored binary
# (setup.sh) + vendored fonts. pip is publish-support tooling for the imposition
# overlay — not part of the sanctified compile.
set -uo pipefail
cd "$(dirname "$0")"
fail=0
DIST="../dist"

echo "== toolchain =="
[ -x /tmp/typst-bin/typst ] || bash setup.sh >/dev/null

# Pick a Python that can run the Letter imposition (needs pypdf + reportlab).
#   CI / Linux : python3 has pip → install the two libs.
#   Daniel's WSL: python3 has neither pip nor the libs, but the Windows python.exe
#                 on PATH does — fall back to it (it reads /mnt/c paths fine).
IMPOSE_PY=""
if python3 -c 'import pypdf, reportlab' 2>/dev/null; then
  IMPOSE_PY=python3
elif python3 -m pip --version >/dev/null 2>&1; then
  echo "installing imposition deps (pypdf, reportlab)..."
  python3 -m pip install --quiet pypdf reportlab && IMPOSE_PY=python3
fi
if [ -z "$IMPOSE_PY" ] && command -v python.exe >/dev/null 2>&1 \
   && python.exe -c 'import pypdf, reportlab' >/dev/null 2>&1; then
  IMPOSE_PY=python.exe
fi
if [ -z "$IMPOSE_PY" ]; then
  echo "ERROR: the Letter imposition needs a Python with pypdf + reportlab." >&2
  echo "  fix: 'python3 -m pip install pypdf reportlab' (install python3-pip first" >&2
  echo "  if pip is missing), or run where such a python3/python.exe is on PATH." >&2
  exit 1
fi
echo "impose via: $IMPOSE_PY"

echo "== refresh Mi Shebeirach selector =="
bash select-mi-shebeirach.sh

echo "== fresh dist/ =="
rm -rf "$DIST" && mkdir -p "$DIST"

# Feed extraction forces the PUBLIC placeholder Mi Shebeirach (Rights ruling:
# every public feed is placeholder-only, even CRC's own). Restore the active
# selector (which prefers Daniel's licensed local file if present) after each
# feed extraction, and as a safety net on any abnormal exit.
restore_selector() { bash select-mi-shebeirach.sh >/dev/null 2>&1 || true; }
trap restore_selector EXIT

echo "== publication scope =="
# R-0831-legacy-2 §1/§2. Two reasons a declared volume is not built here, and NEITHER is
# allowed to be silent — dist/ completeness below is checked against this list, and a
# quietly shrinking population is the BUILDPDFS-1 failure (R-0803-163) all over again.
#   absent content  — declared in volumes.json, content licensed and not in this clone
#   not distributed — buildable, but ruled off the published surface
python3 - <<'PY'
import tools.volumes as V
for slug, cdir, lane in V.absent():
    print("   SKIP %s — content absent (%s lane, %s)" % (slug, lane, cdir))
for slug, why in V.not_distributed():
    print("   HELD %s — buildable, NOT published to dist/." % slug)
    print("        %s" % why.split(". CODE PROPOSES")[0])
print("   publishing %d volume(s)" % len(V.distributed()))
PY

echo "== build every volume =="
# BUILDPDFS-1 / R-0803-162: fd 9 carries the volume list and the body has no stdin,
# so no child in it can end this loop early. `python.exe` — the IMPOSE_PY fallback on
# Daniel's WSL — did exactly that at the imposition call, and the run still printed
# `== OK ==`. Do not restore `done < <(...)`.
while IFS=$'\t' read -r -u 9 slug entry pdf title; do
  [ -n "$slug" ] || continue
  echo "-- $slug --"
  screen="$DIST/$pdf"
  letter="$DIST/${pdf%.pdf}-print-letter.pdf"
  press="$DIST/${pdf%.pdf}-press.pdf"
  feed="$DIST/${slug}-feed.json"
  if /tmp/typst-bin/typst compile --ignore-system-fonts --font-path fonts "$entry" "$screen"; then
    echo "   screen  -> dist/$pdf"
  else
    echo "   SCREEN COMPILE FAILED"; fail=1; continue
  fi

  # -- press form (PB-1 / R-0803-150..151): same source, bleed on, boxes stamped and
  # gated. An UNSTAMPED bleed file is WORSE than today's: a 7.25x10.25 media box with
  # no declaration of where the trim is, which a RIP will image or scale whole. So the
  # stamp and the gate are not optional and a failure in either fails the build.
  if /tmp/typst-bin/typst compile --ignore-system-fonts --input bleed=1 --font-path fonts "$entry" "$press" \
     && python3 tools/bleed_postprocess.py "$press" >/dev/null \
     && python3 tools/bleed_gate.py "$press" >/dev/null; then
    echo "   press   -> dist/${pdf%.pdf}-press.pdf"
  else
    echo "   PRESS FORM FAILED (compile, stamp or gate)"; fail=1
  fi

  # -- feed (third form): force the public lane on BOTH selectors, extract, validate, restore --
  # R-0803-269: forcing mi-shebeirach.typ alone is NOT enough. The evening book reaches
  # the licensed text only through that selector, but content/shared/torah-service-body.typ
  # includes mi-shebeirach-verses.typ DIRECTLY — so on a machine that has the gitignored
  # mi-shebeirach-verses-local.typ, the machzor and Shacharit feeds were extracted with the
  # LICENSED verses while this guard reported success. check.sh has always forced both
  # (check.sh:130-140); this is the same force, in the same order, for the same reason.
  printf '#include "mi-shebeirach-placeholder.typ"\n' > typst/content/shared/mi-shebeirach.typ
  printf '#include "mi-shebeirach-verses-public.typ"\n' > typst/content/shared/mi-shebeirach-verses.typ
  if ! grep -qx '#include "mi-shebeirach-placeholder.typ"' typst/content/shared/mi-shebeirach.typ; then
    echo "   FEED FORCE-PLACEHOLDER WRITE FAILED (licensing guarantee broken)"; fail=1
  elif ! grep -qx '#include "mi-shebeirach-verses-public.typ"' typst/content/shared/mi-shebeirach-verses.typ; then
    echo "   FEED FORCE-PUBLIC-VERSES WRITE FAILED (licensing guarantee broken)"; fail=1
  else
    pages=""
    if command -v pdfinfo >/dev/null; then
      pages=$(pdfinfo "$screen" | awk '/Pages/{print $2}')
    fi
    [ -n "$pages" ] || pages=0
    if python3 tools/extract_feed.py --entry "$entry" --slug "$slug" \
         --volume-json volumes.json \
         --git-sha "$(git -C .. rev-parse --short HEAD 2>/dev/null || echo unknown)" \
         --pages "$pages" --built-at "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
         --typst /tmp/typst-bin/typst --font-path fonts --out "$feed"; then
      if python3 tools/validate_feed.py "$feed" >/dev/null; then
        echo "   feed    -> dist/${slug}-feed.json"
      else
        echo "   FEED SCHEMA VALIDATION FAILED"; fail=1
      fi
    else
      echo "   FEED EXTRACTION FAILED"; fail=1
    fi
  fi
  restore_selector

  if "$IMPOSE_PY" impose_letter.py "$screen" "$letter" "$title" >/dev/null; then
    echo "   letter  -> dist/${pdf%.pdf}-print-letter.pdf"
  else
    echo "   IMPOSITION FAILED"; fail=1
  fi
done 9< <(python3 - <<'PY'
import json, tools.volumes
for v in tools.volumes.distributed():
    print(f'{v["slug"]}\t{v["entry"]}\t{v["pdf"]}\t{v.get("title", v["slug"])}')
PY
) </dev/null

echo "== feeds.json (web-reader volume index) =="
python3 - <<'PY'
import json, tools.volumes
vols = tools.volumes.distributed()
idx = []
for v in vols:
    slug, pdf = v["slug"], v["pdf"]
    letter = (pdf[:-4] if pdf.endswith(".pdf") else pdf) + "-print-letter.pdf"
    idx.append({
        "slug": slug,
        "title": v.get("title", slug),
        "title_he": v.get("title_he", ""),
        "feed": f"{slug}-feed.json",
        "pdf": pdf,
        "printLetter": letter,
    })
with open("../dist/feeds.json", "w", encoding="utf-8") as fh:
    json.dump(idx, fh, ensure_ascii=False, indent=2, sort_keys=True)
print(f"   wrote dist/feeds.json — {len(idx)} volume(s)")
PY

echo "== dist/ completeness (BUILDPDFS-1 / R-0803-163) =="
# feeds.json is generated from volumes.json, so it advertises every volume whether or
# not this run produced it — which is how one-volume runs looked healthy from the
# reader's side. Assert the artifacts instead of trusting the loop ran.
missing=$(python3 - <<'PYCOMPLETE'
import json, os, tools.volumes
d = "../dist"
miss = []
for v in tools.volumes.distributed():
    pdf, slug = v["pdf"], v["slug"]
    stem = pdf[:-4] if pdf.endswith(".pdf") else pdf
    for f in (pdf, f"{stem}-press.pdf", f"{stem}-print-letter.pdf", f"{slug}-feed.json"):
        if not os.path.isfile(os.path.join(d, f)):
            miss.append(f)
if not os.path.isfile(os.path.join(d, "feeds.json")):
    miss.append("feeds.json")
print("\n".join(miss))
PYCOMPLETE
)
if [ -n "$missing" ]; then
  echo "   FAIL dist/ — volumes.json promises files this run did not produce:"
  echo "$missing" | sed 's/^/        /'
  fail=1
else
  echo "   OK   dist/ — every volumes.json entry has screen, press, letter and feed"
fi

echo "== summary =="
if command -v pdfinfo >/dev/null; then
  for f in "$DIST"/*.pdf; do
    pages=$(pdfinfo "$f" | awk '/Pages/{print $2}')
    size=$(pdfinfo "$f" | awk -F': *' '/Page size/{print $2}')
    echo "   $(basename "$f") — ${pages}pp — ${size}"
  done
else
  for f in "$DIST"/*.pdf; do echo "   $(basename "$f")"; done
fi
for f in "$DIST"/*-feed.json "$DIST"/feeds.json; do
  [ -f "$f" ] && echo "   $(basename "$f")"
done

[ $fail -eq 0 ] && echo "== OK ==" || echo "== FAILED =="
exit $fail

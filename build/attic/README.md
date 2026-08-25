# build/attic — retired, reference only

Nothing here is built, included, or edited. These files are kept for the
historical record and moved out of the live surface (2026-07-12) so no agent
compiles or edits the wrong file. The live book is the Typst single-source
system: `build/typst/book.typ` (template) + `editions/<slug>.typ` (manifests) +
`content/{shared,shabbat,shacharit,rosh-hashanah}/` + the three entry files
(`shirei-shabbat-FULL.typ`, `shirei-shabbat-SHACHARIT.typ`, `shirei-tshuvah-FULL.typ`),
compiled and gated by `build/check.sh`. See the top-level `CLAUDE.md` repo map.

## What moved here

- **`typst/`** — an earlier md→typ design era and per-typeface/format experiments,
  each a standalone document unreferenced by any live entry:
  - `main_{6x9,7x10}_{david,ezra,frank}.typ` + `content_{david,ezra,frank}.typ` —
    the retired 6×9 / 7×10 × three-typeface proof matrix.
  - `amidah.typ`, `maariv.typ`, `concluding.typ`, `siddur.typ`, `shirei-shabbat.typ` —
    pre-namespacing content/entry drafts (superseded by `content/**` + the `-FULL` entries).
  - `showcase.typ`, `showcase-nav.typ`, `nav-options.typ`, `nav-refined.typ` — rail /
    wayfinding design studies.
  - `_trope.typ`, `_test_bcd.typ`, `test2.typ`, `fontsample.typ` — spikes and samples.
- **`latex/`** — the abandoned LaTeX branch (`*.tex`) from before the project became
  a pure Typst project.
- **`pipeline/`** — the retired md→(la)tex/typ emit pipeline: `emit.py`, `emit_tex.py`,
  `emit_typ.py`, `clean_hebrew.py`, `units.json`.

## Still live (NOT here, do not confuse)

`build/impose_letter.py` (used by the GitHub Action + `build-pdfs.sh`),
`build/tools/{extract_feed,validate_feed,check_spread}.py`, `build/tests/`,
`build/setup.sh`, `build/check.sh`, `build/volumes.json`, `build/fonts/`, `build/tools/`.

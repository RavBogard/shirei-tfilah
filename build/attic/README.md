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
- **`build_all.sh`** — the July 2026 "Phase 0 typesetting spike" master build (LaTeX + Typst proofs); retired by the 2026-11-17 audit.
- **`shma_trope.json`, `shma_clean.json`, `ks_A_hebrew.json`** — spike-era Sh'ma / Kabbalat Shabbat Hebrew extracts with no reader anywhere; retired by the 2026-11-17 audit.
- **`tools/translation_pairs.py`** — the 2026-09-14 translation-pair coverage report over the app feeds; no caller, retired by the 2026-11-17 audit.
- **`tools/legacy_intake/unit_manifest.py`** — per-unit hash/count manifest for legacy intake (its baseline `tests/corpus-unit-manifest.json` is left in place, now unread); no caller, retired by the 2026-11-17 audit.
- **`tools/apply_reading_callforms.py`** — the finished one-time call-form migration of `reading-translations-local.typ` (R-0803-502); retired by the 2026-11-17 audit. Provenance comments in that `.typ` still name its old path.
- **`tools/widow_census.py`** — the P-5 widow/orphan/hyphenation census (R-0803-534); no caller, retired by the 2026-11-17 audit.

## Still live (NOT here, do not confuse)

`build/impose_letter.py` (used by the GitHub Action + `build-pdfs.sh`),
`build/tools/{extract_feed,validate_feed,check_spread}.py`, `build/tests/`,
`build/setup.sh`, `build/check.sh`, `build/volumes.json`, `build/fonts/`, `build/tools/`.
- `tools/legacy_intake/dsl_drift.py` — the gate that kept nine copies of the legacy `_dsl.typ` identical. Retired by the 2026-11-17 audit when the copies became one shared file.
- `typst/lp-usher-card.typ` — the large-print usher card (how the page numbers work, two half-letter cards per sheet); no caller, retired by the 2026-11-17 audit.
- `typst/lp-topthird-test.typ` — the LP-MZ S2 top-third Hebrew legibility test at the large-print sizes; no caller, retired by the 2026-11-17 audit.
- `typst/lp-print-spec.typ` — the one-page copier print spec for the large-print Rosh Hashanah morning edition; no caller, retired by the 2026-11-17 audit.
- `tests/corpus-unit-manifest.json` — baseline of the retired `tools/legacy_intake/unit_manifest.py`, now unread; retired by the 2026-11-17 audit.

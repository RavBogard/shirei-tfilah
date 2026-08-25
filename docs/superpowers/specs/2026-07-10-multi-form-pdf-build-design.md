# Design — repeatable multi-form PDF build

**Date:** 2026-07-10
**Author:** Code surface
**Status:** approved (Daniel, 2026-07-10)

## Problem

Producing the distributable Shirei Shabbat PDFs is a recurring, standard need, but
today only the **screen/reading 7×10** PDF is built automatically. The **US-Letter
home-print imposition** (each 7×10 page centered on 8.5×11 with corner crop marks,
for double-sided home printing) exists only as a manual invocation of
`build/impose_letter.py`. We want:

1. **One local command** that produces every distribution form for every volume.
2. **Auto-build on every push**, with the outputs **available online**.

## Forms (decided)

Exactly two, applied uniformly to every volume:

- **screen** — the true-trim 7×10 PDF (what CI builds today). Baseline.
- **letter** — US-Letter home-print imposition of the screen PDF (crop marks +
  duplex caption), via `build/impose_letter.py`.

Not in scope (YAGNI): A4 home-print, folded/saddle-stitch booklet imposition,
press-ready bleed. Revisit only if actually needed.

## Hosting (decided)

Both existing channels carry both forms:

- **GitHub Pages** landing page — each volume card gains a second button,
  *"Print at home (US Letter · 7×10 trim marks)"*, next to the existing
  "Download the PDF".
- **GitHub Releases** — a tagged release (`<prefix>-v*`) attaches **both** PDFs.

## Approach (decided: A)

Extend the existing `volumes.json`-driven pipeline with a thin "forms" layer.
Keep `volumes.json` as the minimal one-line-per-book registry — the Letter
filename is *derived*, not declared. One new bash script produces all forms
locally; CI's three jobs (`build`, `pages`, `release`) call the same two steps.

Rejected alternatives:
- **B — `forms` array per volume in `volumes.json`.** Declarative and extensible,
  but real machinery for a 2-form, uniform need; schema change ripples through all
  three CI jobs. Graduate to this only when a non-uniform form (A4/booklet/opt-out)
  actually arrives.
- **C — replace bash orchestration with one `build/build.py`.** Typst still needs
  the vendored binary via WSL, so it does not free the local run from WSL, and it
  diverges from the established bash gate (`check.sh` / `setup.sh`).

## Components

### 1 · `build/impose_letter.py` (exists — no change)

Contract: `python3 impose_letter.py <screen.pdf> <letter.pdf>`.
Reads each page's trim from its mediabox (volume-agnostic), centers it on US Letter
(612×792 pt), draws four L-shaped corner crop marks at the trim boundary, and writes
a caption *below* the trim box (so it is cut away):
`"Shirei Shabbat — trim W×H in — print double-sided (flip on long edge) at 100% (actual size), cut on the marks"`.
Because the trim is centered, front/back align for cutting regardless of duplex
flip edge — including this right-bound (RTL) book. Already improved this session
(caption no longer says "draft"); no further change required.

### 2 · `build/build-pdfs.sh` (new — the one command)

`bash build/build-pdfs.sh` produces the full distributable set into a gitignored
`dist/` at the repo root. Behavior:

- `set -euo pipefail`; `cd "$(dirname "$0")"` (run from `build/`).
- **Self-heal toolchain:** `[ -x /tmp/typst-bin/typst ] || bash setup.sh`.
- **Self-heal imposition deps:** `python3 -c 'import pypdf, reportlab' 2>/dev/null ||
  python3 -m pip install --quiet pypdf reportlab`.
- **Refresh Mi Shebeirach selector:** `bash select-mi-shebeirach.sh` (same as
  `check.sh`, so the healing-prayer unit is current).
- **Fresh output dir:** `rm -rf ../dist && mkdir -p ../dist`.
- **Loop `volumes.json`** using the same jq/python read pattern as `check.sh`.
  For each volume `(slug, entry, pdf)`:
  - compile screen: `/tmp/typst-bin/typst compile --font-path fonts "$entry" "../dist/$pdf"`;
  - impose letter: `python3 impose_letter.py "../dist/$pdf" "../dist/${pdf%.pdf}-print-letter.pdf"`.
- **Summary:** print each output file with page count (via `pdfinfo` if present) and
  trim/sheet size.
- Exit non-zero if any compile or impose step fails.

`build-pdfs.sh` is the *production* build; `check.sh` stays the *fast integrity
gate* and is not modified. Run `check.sh` before committing source edits;
`build-pdfs.sh` when you want the shippable artifacts.

### 3 · Derived naming (single rule)

`letter_name = "${pdf%.pdf}-print-letter.pdf"`
(e.g. `shirei-shabbat.pdf` → `shirei-shabbat-print-letter.pdf`).
Computed identically in `build-pdfs.sh` and in each CI job. `volumes.json` is
unchanged — adding a book stays a one-line edit. The rule is documented in
`build/README.md`.

### 4 · CI edits — `.github/workflows/build-siddur.yml`

Each job that imposes gets a dependency step:
`python3 -m pip install --quiet pypdf reportlab` (labeled "imposition tooling").

- **`build` job:** after the existing compile step, add an impose step; write both
  PDFs into a `dist/` dir and change the artifact upload to publish that dir
  (`path: dist`), so both forms are downloadable from the run.
- **`pages` job:** in "Compile every volume into the site," also impose each volume
  into `_site/` (derived name). In the landing-page generator, add a second button
  per card linking to the derived Letter name:
  `Print at home (US Letter · 7×10 trim marks)`.
- **`release` job:** after compiling the tagged volume's PDF, impose it (derived
  name), and pass **both** files to `gh release create`. Update the release notes to
  mention the print-at-home file.

**Zero-network invariant preserved:** only the *Typst compile* is sanctified
zero-network (vendored binary + fonts). `pip install` is publish-support tooling in
jobs that already use the network for Pages/Releases. A comment in the workflow
states this so the intent is not eroded.

### 5 · `.gitignore`

Add `dist/`. Outputs are reproducible and not committed. The dated `proofs/`
archive is unrelated and stays as-is.

## Data flow

```
volumes.json ──► build-pdfs.sh (local)  ─┐
             └─► build / pages / release ─┴─► per volume:
     typst compile ─► dist/<pdf>            (screen 7×10)
     impose_letter ─► dist/<pdf>-print-letter.pdf  (Letter 8.5×11 + crop marks)
```

## Error handling

- Missing Typst → `setup.sh` (self-heal).
- Missing Python deps → `pip install` (self-heal locally; explicit step in CI).
- Compile or impose failure → non-zero exit (mirrors `check.sh`).
- Malformed `volumes.json` row → skipped with an error line (mirrors `check.sh`'s
  `[ -n "$slug" ] || continue`).

## Verification

- **Local:** `bash build/build-pdfs.sh` in WSL → `dist/` contains
  `shirei-shabbat.pdf` (72pp, 7×10 in) and `shirei-shabbat-print-letter.pdf`
  (72pp, 8.5×11 in). Spot-render a Letter page and confirm the four crop marks and
  the caption below the trim.
- **CI:** push; confirm `build`, `pages`, `release` (on a tag) go green, the run
  artifact contains both PDFs, and the Pages card shows two buttons.
- `check.sh` behavior is unchanged (still compiles every volume to `/tmp` and
  reports page counts).

## Optional future slim-down (not doing now)

`reportlab` could be dropped by drawing the crop marks and caption through `pypdf`
content streams alone, removing one CI dependency. Deferred; not worth it for two
forms.

## Two-surface / process notes

- All edits are in the Code lane (`build/**`, `.github/**`, `.gitignore`,
  `build/README.md`) plus this spec under `docs/`. No `content/**` or liturgical
  change.
- This spec and `dist/` do not ship to the public repo (curated sync excludes
  process docs; `dist/` is gitignored).

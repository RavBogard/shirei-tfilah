# Build pipeline — Shirei Shabbat Siddur

## CURRENT WORKFLOW (2026-07-05 — read this section, the pipeline below it is retired)

The `.typ` files in `typst/` and `typst/content/` are **canonical** (Daniel, 2026-07-05); the
md→typ pipeline described further down is retired from the critical path. The project is now a
**git repo** (initialized 2026-07-05 at the v6 snapshot) and the toolchain is **vendored** —
no network needed in a fresh sandbox:

```bash
bash build/setup.sh    # unpacks the vendored typst 0.13.1 to /tmp/typst-bin; fonts live in build/fonts
bash build/check.sh    # the gate: eleven sections — see "The gates" below
/tmp/typst-bin/typst compile --font-path build/fonts build/typst/shirei-shabbat-FULL.typ out.pdf
```

Editing rules of thumb (each earned the hard way — see also FORK-YOUR-OWN.md §7):
1. **Small surgical Edits over whole-file rewrites.** With git, review by `git diff`, not by re-reading files.
2. **Commit after every verified wave** (compile clean → commit). Corruption from the
   Windows↔Linux mount lag now shows up instantly in `git status`/`git diff` instead of a
   byte-level scan ritual.
3. **One agent at a time in `typst/content/`** — the concurrency ban stands; git makes
   violations detectable, not safe.
4. **`bash build/check.sh` before declaring any edit wave done.**
   On Daniel's Windows machine the vendored typst is Linux-only — Code runs the gate
   through WSL: `wsl -e bash -c 'cd /mnt/c/Users/dsbog/shireishabbat && bash build/check.sh'`.
   Session-start habit for the committing surface: `git fsck --no-dangling` (seconds;
   the July-7 index corruption would have been caught before a repair commit was needed).
5. Page spot-checks: `/tmp/typst-bin/typst compile --font-path build/fonts --format png --ppi 100 typst/shirei-shabbat-FULL.typ "/tmp/out-{p}.png"` then view the relevant pages only.

### The gates — what `check.sh` actually checks, and what earned each one

Every section below exists because something got through. None of them is theoretical.
All of them fan out over `volumes.json`, so a new book is gated the day it is registered.

| Section | Catches | Earned by |
|---|---|---|
| NUL scan | files truncated with NUL bytes | a Windows↔Linux mount corrupting sources mid-edit |
| baton / git / git integrity | two writers in one lane, a dirty tree, index damage | the July-7 index corruption |
| compile | a volume that does not build; **per-volume page count** | — |
| feed gate | the web-reader feed drifting from the book (9 checks + Mi Shebeirach licensing) | web-reader Phase 2 |
| spread-integrity | a spread starting on the wrong side of the fold, unclaimed page-counter offsets | SPREAD-1 |
| content gate | scaffold language, a shrinking content floor, a missing required unit, **church vocabulary in the book's own voice** | MEMO-2 — "structurally draft-complete" once described a machzor printing "set from the Shacharit volume" where six prayers belong. The lexicon scan is R-0803-31/-34: the ruling landed before its fixes could, so the gate ships baselined to stop *new* banned words while the fix wave is drafted |
| tofu gate | cantillated Hebrew set in a face with no ta'amim | TOFU-1/2 |
| xref gate | a printed "see p. X" promising a page the book lacks | R-0802-4/5 |
| marker gate | internal editorial vocabulary printing to the congregation | R-0803-01: `⚠ CHECK license wording…` printed on the Shabbat-morning title page, under Daniel's name |
| caption gate | `CAPTIONS.md` and a wired `_captions` dict disagreeing | R-0803-08: neutralizing three captions also had to edit a PROSE "inherited verbatim" list with a self-declared count, and nothing checked either |

Two of these read the **rendered PDF**, not the source, because printing is a property of
*where* a string sits — `shacharit/frontmatter.typ` carried `⚠ VOICE:` in a `//` comment
(harmless) and `⚠ CHECK…` in the title-page content block (a catastrophe), and no source grep
can tell them apart. There is no `pdftotext`/`mutool`/`pypdf` in the sandbox and
`typst query "text"` is impossible, so `tools/pdftext.py` extracts text straight out of the PDF
through each font's `/ToUnicode` CMap, pure stdlib. It also serves the exact page count
(`--count`), which is why no gate needs poppler.

### Three rules about instruments, all earned the hard way

**1. Never accept a changed page you cannot explain — and never accept an absent change
either.** `tools/render-diff.sh` names exactly which physical pages moved; the rendered-text
diff names what changed on each. When the two disagree, that gap is the finding. Twice in one
day: nine machzor pages changed and only eight could be accounted for (which uncovered the bug
below), and five pages changed with *byte-identical text* (which turned out to be italic→roman —
invisible to a text diff, and the only way to confirm it was to read the pages).

**2. A gate must never report a number it did not measure.** `pdftext.py` shipped tracking the
PDF `Tf` font operator but ignoring `q`/`Q` graphics-state save/restore, so after a restore it
decoded glyph ids through the wrong font. **The failure mode was not missing text but plausible
text** — **Corollary — a scan must never be clean because it failed to look.** The lexicon scan does not
parse Typst `/* … */` block comments; the corpus has none, but it *does* have a `//` comment whose
text contains the two characters `/*`, and a naive strip-to-the-next-`*/` pre-pass would have
swallowed the rest of that file and reported it clean. So it raises a shape error on a real block
comment instead of guessing. Same reflex, stated the other way round:
a translation came back as `": : : : ( : ("`, a rail as
`"GdLFo Mdi RoHrRt aI 1G E aue"` instead of `"G'vurot K'dushat HaShem Uv'chein"`. Nothing looked
broken. The marker gate's verdict was then **re-verified against the fixed extractor rather than
assumed**. Same family: `check.sh` read page counts through an absent `pdfinfo` and two call
sites quietly substituted a constant. And: **prove a new gate can fail before shipping it** —
the caption gate was verified by making all five of its finding kinds fire on an isolated copy.

**3. Force a guarantee AFTER the step that can undo it — and prefer structure over text.**
Re-baselining the evening feed golden by the isolated-copy method failed its own licensing
guard on the first attempt. `setup.sh` regenerates the Mi Shebeirach selector (and **prefers
the licensed local file**), so forcing the placeholder *before* the
`[ -x /tmp/typst-bin/typst ] || bash setup.sh` line silently reverted it, and the extracted
feed carried the licensed text. `check.sh` has the order right — it unpacks (line 64) and
*then* forces the placeholder (line 125). The durable fix is structural rather than textual:
in the isolated copy **delete** `mi-shebeirach-local.typ` and let the selector regenerate, so
no ordering mistake can leak it and the fingerprint guard only has to prove what is already
true. Same shape as the feed gate's own reasoning: force-plus-assert-presence beats a denylist
of text we do not have. **This is now `tools/regold-feed.sh`** — the method stopped being prose
the day it failed twice by two different mechanisms: that ordering bug, and, earlier,
`check.sh`'s `trap restore_selector EXIT` restoring the licensed include before extraction ran.

**4. An instrument's own interface is part of the instrument.** `pdftext.py` required the PDF
path to come first, so `pdftext.py --count file.pdf` died with `FileNotFoundError: '--count'` —
which reads as a missing file, sends you to look at the file, and costs a cycle. It now takes
the path anywhere among the flags. Small, but the same family as the rest of this section: a
tool that reports a misleading *reason* for failing is worse than one that fails loudly.

### The wave toolkit — what to reach for instead of re-deriving it (2026-08-04)

Every one of these exists because the same work was being done by hand, and hand-work
is where the two licensing near-misses and the 25 phantom changed pages came from.

| tool | what it does |
|---|---|
| `tools/verify_order.py record <prefix>` | Records a 150 ppi baseline per volume, fanning out over `volumes.json`. **Skips any volume whose baseline provenance already matches the working tree** — reusing a baseline instead of re-rendering ~950 pages. |
| `tools/verify_order.py verify <pre> <post> --expect …` | Checks the wave against **the numbers the order states**, in both directions. Exit 0 only if every volume matches exactly; a page that moved and shouldn't have, and one that should have and didn't, are both failures. Grammar: `<slug>=<pages>:identical`, `<slug>=<pages>:1,99,+134`, `-40` for a dropped page. A volume the order never mentions fails as UNSTATED — silence is how the print-locked evening would slip. |
| `tools/render-diff.sh --provenance <label>` | Says whether a baseline still describes the working tree. Exit 0 current, 1 stale, 3 recorded before provenance existed (≈300 old labels — they still *compare* fine, they just can't be trusted as a pre-state). |
| `tools/regold-feed.sh <slug> [--write]` | The M13 feed-golden re-baseline, as a script instead of prose. **Dry run by default.** |
| `tools/census.py <term> [--hebrew T] [--loci] [--all] [--substring] [--json]` | **Corpus census done correctly (R-0803-62).** Apostrophe class by default (either glyph matches both, split always reported), both word boundaries by default, occurrences rather than lines, printing text separated from comments with both numbers side by side, a `--hebrew` mode because an English-side search cannot find a rendering that lacks the word, loci printed from line start rather than through a fixed-width window, volume attribution by following `#include`/`#import` from each entry in `volumes.json` — `shared/` in a path does **not** mean all volumes. `tools/census-selfcheck.sh` re-runs it against the answers in the log. Exit 0 always; not a gate. |
| `tools/apostrophe_census.py [--shape] [--printed *.pdf]` | Straight vs curly apostrophes in source and on the page. Measurement, not a gate — see the note in its docstring. |

Two things the order-verification pair deliberately does **not** do: it does not compute
what the expected outcome should be (that is Cowork's job before the order is written,
per R-0803-20), and it does not run `check.sh` for you (a green gate and a correct
changed-page list are two independent claims and should fail separately).

The baseline fingerprint is a content hash of every `.typ` under `typst/` plus
`volumes.json` — **not** the git SHA, because most waves are verified against a dirty
tree and a commit id would claim two different trees were the same one. It covers the
generated Mi Shebeirach selector, whose choice changes the render.

### Volumes, CI matrix, and release tags (AR-5, 2026-07-09)

The set of books this repo builds is declared **once** in `build/volumes.json` — one
object per volume (`slug`, build-relative `entry`, output `pdf`, `title`/`title_he`,
`blurb`, `tag_prefix`). Everything fans out over it:

- **`build/check.sh`** compiles every volume in the list, printing per-volume page
  count + wall-clock. Adding a book = one JSON entry; no script edit.
- **`.github/workflows/build-siddur.yml`** reads `volumes.json` in a `volumes` job and
  runs `build` / `pages` / `release` as a matrix over it. Pages publishes a multi-book
  landing page (one card per volume); artifacts are named `<slug>-<sha>`.
- **Release tags are book-scoped: `<tag_prefix>-v<version>`** (e.g. `shabbat-v1.1`).
  The tag's prefix (everything before `-v`) selects the volume via its `tag_prefix`
  field; the release PDF is named `<Title>-<tag>.pdf`. (This supersedes the old
  bare `v*` tag scheme — a plain `v1.2` no longer triggers a release.)
- **`publish-kit/build-siddur.yml` must stay identical to the live workflow.** The
  scaling audit flagged it as a drifting duplicate; it is now a verbatim copy. If you
  change the live workflow, `cp .github/workflows/build-siddur.yml publish-kit/` in the
  same commit. (`publish-kit/`'s other files are the curated public snapshot, synced
  separately — Code-only — and are NOT auto-tracked.)

> Note: the GitHub Action (matrix, Pages, Releases) can only be exercised on a real
> push — `check.sh` verifies the compile locally, but the CI wiring is confirmed by
> the first push that runs it.

### Distribution forms — one command (2026-07-10)

Every volume ships in **two forms**, produced by one command:

```bash
bash build/build-pdfs.sh   # → dist/<pdf> (screen 7×10) + dist/<pdf>-print-letter.pdf (US Letter + crop marks)
```

- **screen** — the true-trim PDF from Typst, for reading / a print shop.
- **letter** — that PDF centered on US Letter with corner crop marks and a duplex
  caption, for double-sided home printing (`build/impose_letter.py`; trim is read
  from each page's mediabox, so it is volume-agnostic; centered ⇒ front/back align
  for cutting).

The Letter filename is **derived** — `<pdf>` → `<pdf-without-.pdf>-print-letter.pdf`
— so `volumes.json` stays a minimal one-line-per-book registry. `build-pdfs.sh` is
what CI runs (build → artifact, pages → landing-page buttons, release → both
attached); `check.sh` remains the fast integrity gate. Imposition needs `pypdf` +
`reportlab` (auto-installed); the Typst compile itself stays vendored/zero-network.
Design spec: `docs/superpowers/specs/2026-07-10-multi-form-pdf-build-design.md`.

### Push guards — run once per clone

```bash
bash build/tools/install-hooks.sh   # core.hooksPath + push.default=nothing
```

`core.hooksPath` is per-clone local config, so a fresh clone or worktree starts
unguarded — run the installer before your first push from it. The hook
(`build/tools/hooks/pre-push`) refuses pushing the working branch to a published
remote and, for any other ref, requires `SIDDUR_PUBLIC_SYNC=1` plus a clean
`build/tools/export-scan.sh <commit-ish>`. Run the scan on its own any time you
want to check whether a tree is safe to publish.

---

## RETIRED pipeline (kept for the record)

Single source → two typesetting engines. Content lives in `../content/*.md` (one prayer per file).
A Python generator turns that into Typst and XeLaTeX source; each engine renders proof PDFs into
`../proofs/`.

## One command

```bash
bash build/build_all.sh
```

Produces, in `proofs/`, dated PDFs for both engines (Typst + XeLaTeX), both trims (6×9, 7×10),
two Hebrew fonts (David Libre, Frank Ruehl CLM), the font-comparison sheet, and Letter
home-print impositions.

## Pieces

- `emit.py` — parses `content/*.md` → `units.json` (shared intermediate).
- `emit_typ.py` — `units.json` → `typst/content_*.typ` + `typst/main_*.typ`.
- `emit_tex.py` — `units.json` → `latex/content.tex` + `latex/main_*.tex`.
- `typst/siddur.typ` — Typst template (page, sidebar, footnotes, two-column unit).
- `latex/siddur.tex` — XeLaTeX preamble (geometry, RTL via TeX-XeT `\beginR`/`\endR`, sidebar via eso-pic, footnotes).
- `typst/fontsample.typ` — Hebrew font comparison sheet.
- `impose_letter.py` — centers each trim page on US Letter with crop marks for home printing.

## Toolchain / environment notes

- **Typst** 0.15 (installed to `~/.local/bin`). Compile with `--font-path ~/.fonts`.
- **XeLaTeX** from the system TeX Live. Hebrew RTL uses TeX-XeT primitives because the
  `bidi`/`polyglossia` packages are not installable here (TeX Live 2021 vs. 2026 repo). Set
  `OSFONTDIR=~/.fonts` so it finds the fonts.
- **Fonts** in `~/.fonts`: David Libre, Frank Ruehl CLM, Ezra SIL, Keter YG, David CLM, Shofar
  (Hebrew); Libertinus Serif (English). SBL Hebrew was not obtainable (host unreachable).

Recommendation from the spike (`proofs/2026-07-03-spike-notes.md`): **Typst** as the primary
engine; XeLaTeX kept as a fallback since both come free from the same content source.

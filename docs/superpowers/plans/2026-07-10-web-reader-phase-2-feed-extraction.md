# Web Reader — Phase 2: Extractor, `feed.json`, Schema, Gate & Print-Bug #1 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.
> **Predecessor:** Phase 1 (feed foundation) is merged to `main @ b41a921` — gate green, evening book pixel-identical, `<ss-feed>` mechanism spike-confirmed (`docs/superpowers/spikes/2026-07-10-typst-query-serialization.md`), 52 AR-3 ids on all rail marks, `feed-mark()` helper in `book.typ`, two raw display blocks marked. This plan builds the canonical `feed.json` on that foundation.

**Goal:** Turn the instrumented Typst document into a canonical, JSON-Schema-validated `feed.json` per volume — the single projection every non-print renderer consumes — by emitting `<ss-feed>` from every content-bearing helper, writing a stdlib-only extractor, adding the full 9-check consistency + licensing gate with a committed golden-feed fixture, wiring the feed into `build-pdfs.sh`/CI as a third distribution form, and fixing print-bug #1 (block-anchored cross-references) with the block folios the feed now carries.

**Architecture:** Shirei Shabbat is a single Typst 0.13.1 project. Content lives once in declarative helper-call files; `book.typ` is the renderer. Phase 2 formalizes the "helpers additionally emit invisible `#metadata`" half of A-formalized: the body helpers (`stanza`/`ts`/`eng*`/`chatimah`/`rubric`/`seasonal`/`ritual`) and the boundary helpers (`startprayer`/`submark`/`sectionopener`) each emit a `<ss-feed>` mark carrying their payload + baked folio/phys. A single ordered `typst query "<ss-feed>"` then returns the whole book as an ordered stream of unit/section boundaries and blocks; a Python-stdlib extractor assembles that into the `feed.json` shape (spec §"feed.json — concrete shape"). The printed PDF stays **pixel-identical** (metadata is layout-inert) — proven per task via the Phase-1 render-diff harness.

**Tech Stack:** Typst 0.13.1 (vendored, `build/tools/`), OFL fonts (`build/fonts/`), Bash (`build/check.sh`, `build/build-pdfs.sh`, `build/select-mi-shebeirach.sh`), **Python 3 stdlib** (extractor + structural validator — no new runtime deps; `python3` is already used in `check.sh`/`build-pdfs.sh`), WSL for builds on Windows. CI additionally uses `pip install jsonschema` (publish-support only, like the existing `pypdf`/`reportlab` — the Typst compile stays vendored/zero-network).

## Global Constraints

- **Typst version:** vendored 0.13.1 only (`/tmp/typst-bin/typst`); `typst query` returns metadata **values only — never element locations/pages** (spike-confirmed). Page numbers ride *inside* each metadata value via `feed-mark`'s `folio`/`phys` bake-in (already in `book.typ:117-121`).
- **Zero liturgical text change; pixel-identical PDF.** Every emission edit is additive invisible metadata or a string-identical refactor. **Never transcribe Hebrew/transliteration from this plan.** When a helper must carry a raw block's text into the feed, **move the existing string by reference (cut/assign to a `let`), never re-type it** — the Phase-1 Fable review caught a draft that swapped the Sh'ma's curly `’` for ASCII `'`. Verify pixel-identity with `build/tools/render-diff.sh` after every source-touching task (baseline persists in `build/.rdiff/`, gitignored).
- **Build cwd:** `check.sh`/`build-pdfs.sh` run from **`build/`** (`cd "$(dirname "$0")"`). Use build-relative paths inside them (`--font-path fonts`, `typst/shirei-shabbat-FULL.typ`), NOT repo-root `build/...` paths. Scripts you invoke from repo root (e.g. `render-diff.sh`) take repo-root paths in their examples.
- **Build toolchain (WSL, vendored, zero-network):** always chain setup into the same invocation: `[ -x /tmp/typst-bin/typst ] || bash setup.sh` then the typst call. `/tmp` evaporates between WSL invocations — persist nothing important there. **Never run two WSL builds in parallel.**
- **Two labels, strictly distinct:** `<ss-unit>` drives the printed rail (first-unit-wins query in `book.typ`, behavior must stay byte-identical) and `<ss-feed>` feeds the reader (extractor enumerates *every* mark's value). Never mix them. The extractor reads `<ss-feed>` only; it does not need `<ss-unit>` because Phase-2 boundary marks (Task 3) put unit/section membership into the `<ss-feed>` stream.
- **AR-3 id scheme (unchanged from Phase 1):** unit marks → `<section-slug>.<unit-slug>@shabbat-maariv`; openers → `<section-slug>@shabbat-maariv`. Section slugs: `kabbalat`, `shma`, `amidah`, `concluding`, `seasonal`. Unit slug = manifest unit name, lowercased, `'`/`’` dropped, runs of space/`&`/`·`/`—` collapsed to a single `-`.
- **`typst query` document order is stable** and is the ordering the extractor relies on. A single `--field value` query returns each mark's dict in the order the marks appear in the document.
- **Func-tree → span mapping (from the Phase-1 spike, `docs/superpowers/spikes/2026-07-10-typst-query-serialization.md`):** `{"func":"text","text":X}`→`{"t":X}`; `{"func":"space"}`→a literal `" "` joiner; `{"func":"emph","body":N}`→`{"em":<convert N>}`; `{"func":"strong","body":N}`→`{"strong":<convert N>}`; `{"func":"sequence","children":[…]}`→flatten converted children; `{"func":"styled","child":N,"styles":".."}`→**recurse into `child`, discard `styles`** (opaque, unrecoverable). **Any func not in this table = fail loudly** (name the func + the offending mark). Semantic flags (`gold`, etc.) come only from explicit dict fields set at the call site — never inferred from `styles`.
- **String args vs content args:** `stanza`/`ts`/`engl`/`eng`/`engn`/`engnl`/`seasonal` receive **plain strings** for `tr`/`he`/`en`/translit (verified in `content/shabbat/lcha-dodi.typ`) — these serialize as JSON strings and carry nikud/te'amim as Unicode directly (no func-tree). Only **footnote bodies and `rubric` bodies are content** (`[…]`) and go through the func-tree mapping. A handful of call sites pass content for `tr`/`he` (e.g. the Sh'ma's in-place-gold `ts([#text(fill:GOLDD)…])` at `maariv-shma.typ:37-38`) — those serialize as func-trees too; the extractor's `convert-span` handles both a bare string and a func-tree uniformly.
- **Verse pairing = the shared label string.** A stanza and its trailing English carry the **identical `label`** (`stanza("9 · Bo'i v'shalom", …)` ↔ `engnl("9 · Bo'i v'shalom", …)` in `lcha-dodi.typ`). The extractor's `verse` join key is the label string; no new call-site param is needed for pairing.
- **Marks fold into the following block.** `ritual()` is placed in source *before* its block; its `<ss-feed>` mark precedes the next block's mark. The extractor attaches a `type:"ritual"` mark to the next non-mark block in the same unit.
- **Print-only allowlist (declared, Phase-1 spike doc):** frontmatter (`content/shabbat/frontmatter.typ`) and colophon (`content/shabbat/colophon.typ`) emit **no** `<ss-feed>` mark. The coverage check enforces it.
- **Licensing:** the gitignored licensed Mi Shebeirach (`mi-shebeirach-local.typ`) must **never** enter a feed. All public feeds emit the placeholder only (ruling 2026-07-10). The gate fails if licensed text reaches a feed. Do not commit `mi-shebeirach-local.typ`.
- **Process hygiene (`build/README.md`):** small surgical edits; `bash build/check.sh` green after every task; commit after every verified task; one agent at a time inside `build/typst/content/`; take a non-clean NUL scan seriously.

---

## Pre-flight (session owner, once — not a subagent task)

- [ ] STATUS.md baton row for this build/** session is **open**. `check.sh`'s `== baton ==` step warns on any OPEN cowork row touching `build/`; confirm none. The RH cowork lane is `planning/`/`research/` — disjoint from `build/`.
- [ ] Confirm no other WSL build is running. Phase-2 builds run serialized.
- [ ] Confirm the Phase-1 baseline is current: `bash build/tools/render-diff.sh baseline` at clean `HEAD` should reproduce `72 pages`. (If `build/.rdiff/baseline.sha` is stale/missing, re-capture ONLY from a clean pre-wave tree — never after edits.)

---

## File Structure

**Modified (Code lane, `build/**`):**
- `build/typst/book.typ` — every content-bearing body helper (`stanza`, `ts`, `eng`, `engn`, `engnl`, `engl`, `chatimah`, `rubric`, `seasonal`, `ritual`) gains an additive `feed-mark(...)` emission; `startprayer`/`submark` gain a feed unit-boundary mark; `sectionopener` gains a feed section-record mark. All additive and layout-inert.
- `build/typst/content/shared/maariv-shma.typ` — the raw Sh'ma display block gets a content-bearing `feed-mark` (strings moved by reference, not re-typed); the in-place-gold `ts(...)` Exodus close gets an explicit `gold: true`.
- `build/typst/content/**` — the ~3–5 other in-place-gold convergence blocks (per `CONVERGENCE-MAP.md §4–5`) get explicit `gold: true`; a couple of raw display blocks (if any beyond the Sh'ma) get content-bearing marks.
- `build/typst/content/shared/concluding-body.typ`, `content/shabbat/maariv-after.typ`, `content/shared/kaddish-shalem.typ`, `content/shabbat/amidah-silent.typ` — print-bug #1: literal `see p. NN` → derived cross-reference (Task 10).
- `build/check.sh` — replace the Phase-1 minimal id assertion with the full 9-check feed gate.
- `build/build-pdfs.sh` — add the per-volume feed-emit step + `dist/feeds.json` index.
- `.github/workflows/build-siddur.yml` — add feed emit + schema validation + golden-fixture diff to the build/pages/release jobs. (Note: the live workflow and the gitignored `publish-kit/build-siddur.yml` mirror must stay identical — `build/README.md`.)
- `.gitignore` — no change expected (dist/ already ignored; feeds land in dist/).

**New:**
- `build/tools/extract-feed.py` — stdlib-only extractor: `typst query "<ss-feed>"` → `feed.json`.
- `build/tools/validate-feed.py` — stdlib-only structural validator (zero-network, for `check.sh`).
- `build/schema/feed.schema.json` — the JSON Schema (canonical; CI runs full `jsonschema` against it).
- `build/tests/golden/shabbat-maariv-feed.golden.json` — committed golden-feed fixture, diffed in CI.

**Untouched invariants:** `build/fonts/`, `build/tools/typst*` tarball, `editions/shabbat-maariv.typ` liturgical data, all Hebrew text.

---

## Task 1: Emission spike — prove in-helper `<ss-feed>` on real content, resolve the raw-Sh'ma strategy

**Files:** temporary edit to `build/typst/book.typ` (`stanza` only), reverted at task end; append findings to `docs/superpowers/spikes/2026-07-10-typst-query-serialization.md` (a new "## Phase-2 emission spike" section).

**Interfaces:** Produces the confirmed answers Tasks 2–4 depend on: (a) in-helper `feed-mark` is pixel-identical; (b) string args (`tr`/`he`) round-trip nikud/te'amim as JSON strings; (c) content args round-trip as func-trees per the existing mapping; (d) the chosen raw-Sh'ma-block content strategy (reference-move vs. special-case).

- [ ] **Step 1: Temporarily instrument `stanza`** — in `build/typst/book.typ`, inside `#let stanza(tr, he, label: none)={` (line 484), add as the **first line of the block body** (before `block(breakable:false, {`):

```typst
  feed-mark((type:"stanza", tr:tr, he:he, label:label))
```

- [ ] **Step 2: Render-diff the whole book (pixel-identity of in-helper emission)**

Run:
```bash
bash build/tools/render-diff.sh spike-stanza && diff build/.rdiff/baseline.sha build/.rdiff/spike-stanza.sha && echo IDENTICAL
```
Expected: `IDENTICAL`. If not, in-helper emission is perturbing layout — STOP and report (likely a stray content node; `feed-mark` must emit only `context [#metadata(...)]`).

- [ ] **Step 3: Query and inspect real Hebrew round-trip**

Run:
```bash
bash -c '[ -x /tmp/typst-bin/typst ] || (cd build && bash setup.sh); \
  /tmp/typst-bin/typst query --font-path build/fonts --field value \
  build/typst/shirei-shabbat-FULL.typ "<ss-feed>" --pretty' | head -60
```
Expected: L'cha Dodi's refrain stanza appears with `"he"` carrying the pointed Hebrew string (nikud codepoints present, e.g. `לְכָה` not `לכה`), `"tr"` the transliteration, `"label":"Refrain"`, plus `"folio"` and `"phys"`. Confirm the Sh'ma's `ts([#text(fill:GOLDD)…])` gold close (a *content*-arg call — but note `ts` is not instrumented yet, so it won't appear; the point here is the string-arg stanzas). Record 2–3 verbatim dicts.

- [ ] **Step 4: Decide the raw-Sh'ma strategy** — inspect `content/shared/maariv-shma.typ:7-18` (the raw `#block(...)` with inline `text()` Hebrew/translit/English). The Phase-1 mark there carries only `(type:"display", unit:"…")` — no text. Decide and record ONE of:
  - **(A) reference-move (preferred):** lift the three existing string literals (the Ezra-SIL Hebrew line, the translit line, the English line) into `#let` bindings at the top of the raw block, reference them both in the `text()[…]` renders **and** in a content-bearing `feed-mark((type:"display", …, he:SHMA_HE, tr:SHMA_TR, en:SHMA_EN, gold:true))`. No glyph is re-typed — the string moves by reference. Verify pixel-identical.
  - **(B) special-case:** keep the mark content-less and have the extractor special-case `unit:"shma.the-shma@…"` from a tiny committed side-file. Only if (A) proves not pixel-identical.
  Record the decision + rationale in the spike doc; Task 4 executes it.

- [ ] **Step 5: Revert the temporary instrumentation** — `git checkout build/typst/book.typ` (drops the Step-1 edit; the real instrumentation lands in Task 2). Confirm `git status` shows `book.typ` unmodified.

- [ ] **Step 6: Write findings + commit the spike doc**
Append a `## Phase-2 emission spike (2026-07-10)` section to the spike doc with the verbatim dicts and the Step-4 decision. Then:
```bash
git add docs/superpowers/spikes/2026-07-10-typst-query-serialization.md
git commit -m "spike: confirm in-helper <ss-feed> emission is pixel-identical + real-Hebrew string round-trip; decide raw-Sh'ma strategy"
```

---

## Task 2: Instrument the value-bearing body helpers → `<ss-feed>`

**Files:** Modify `build/typst/book.typ` — `stanza` (484), `ts` (494), `eng` (501), `engn` (504), `engnl` (524), `engl` (523), `chatimah` (300), `rubric` (483), `seasonal` (531), `ritual` (264).

**Interfaces:** Each helper emits one `<ss-feed>` mark with a `type` and its payload, then renders exactly as before. Consumes: `feed-mark(v)` (already in `book.typ:117`). Produces: the block stream Task 5's extractor reads. Field conventions (locked here, used by the extractor):
- `stanza` → `(type:"stanza", tr, he, label)`
- `ts` → `(type:"trope", tr, he, label)`
- `eng` → `(type:"english", en:s)`
- `engn` → `(type:"english", en:s, footnote:n)`
- `engl` → `(type:"english", label, en:s)`
- `engnl` → `(type:"english", label, en:s, footnote:n)`
- `chatimah` → `(type:"chatimah", tr, he, gold:true)`
- `rubric` → `(type:"rubric", text:s)`
- `seasonal` → `(type:"seasonal", cue, tr, he, en)`
- `ritual` → `(type:"ritual", label)` (folds into the next block per the marks rule)

- [ ] **Step 1: Add emission to each helper** — insert a `feed-mark(...)` call as the **first statement** inside each helper body (before the rendering code), passing the fields above. Example for `stanza` (the others follow identically, matching each helper's own parameter names):

```typst
#let stanza(tr, he, label: none)={
  feed-mark((type:"stanza", tr:tr, he:he, label:label))
  block(breakable:false, {
    if label!=none{ eyebrowsm(label); v(2pt) }
    grid(columns:(1fr,1.05fr), column-gutter:18pt, align:(left+top,right+top),
      [#set par(leading:0.8em); #text(size:10pt, fill:rgb("#4a4a52"))[#tr]], hb(he))
  }); v(3pt)
}
```
For `chatimah` (line 300), place `feed-mark((type:"chatimah", tr:tr, he:he, gold:true))` before the `block(...)`. For `ritual` (line 264, which is already `context{…}`), place the `feed-mark(...)` as the first statement inside the `context{` block. `rubric` takes `s` (content) → `text:s`.

- [ ] **Step 2: Verify pixel-identical**
```bash
bash build/tools/render-diff.sh helpers && diff build/.rdiff/baseline.sha build/.rdiff/helpers.sha && echo IDENTICAL
```
Expected: `IDENTICAL`. (Every helper now emits invisible metadata; layout must be untouched.)

- [ ] **Step 3: Sanity-count the feed stream**
```bash
n=$(/tmp/typst-bin/typst query --font-path build/fonts --field value \
  build/typst/shirei-shabbat-FULL.typ "<ss-feed>" | grep -o '"folio"' | wc -l)
echo "ss-feed marks: $n"
```
Expected: `n` ≫ 2 (the two Phase-1 raw marks plus one per stanza/trope/english/chatimah/rubric/seasonal/ritual across the book — on the order of several hundred). Record the number; it becomes a coverage anchor.

- [ ] **Step 4: `check.sh` still green** — `bash build/check.sh` (the Phase-1 id check still passes; the full gate replaces it in Task 7).

- [ ] **Step 5: Commit** — `git add build/typst/book.typ && git commit -m "feed: value-bearing body helpers emit <ss-feed> (stanza/ts/eng*/chatimah/rubric/seasonal/ritual; pixel-identical)"`

---

## Task 3: Boundary marks — units & sections into the `<ss-feed>` stream

**Files:** Modify `build/typst/book.typ` — `startprayer` (435), `submark` (283), `sectionopener` (359).

**Interfaces:** Emits ordered boundary marks so the single `<ss-feed>` query is self-describing (no `<ss-unit>` needed downstream). Field conventions:
- unit boundary (`startprayer`/`submark`) → `(type:"unit", id, name:hit.name, section:hit.sec, caption:cap)`
- section record (`sectionopener`) → `(type:"section", idx, en, he, blurb, cue, epithet, id)`

The extractor assigns each subsequent block to the most recent `type:"unit"` mark, and each unit to the most recent `type:"section"`.

- [ ] **Step 1: `startprayer` emits a feed unit mark** — inside the second `context {…}` block (the one that drops `unit-mark`, lines 457-472), add a `feed-mark(...)` in the `hit != none` branch, immediately after `unit-mark(m)`:

```typst
      unit-mark(m)
      feed-mark((type:"unit", id:id, name:hit.name, section:hit.sec, caption:cap))
```
(When `id` is `none` the field is still emitted as `none`/null — acceptable; the current book supplies `id` on every `startprayer`. For unmatched titles — the `else` branch, back-matter Seasonal/Kiddush — do **not** emit a unit feed mark; those are handled as sections or are print-context. Leave the `else` branch unchanged.)

- [ ] **Step 2: `submark` emits a feed unit mark** — in `submark` (283), after `unit-mark(m)` (line 292):

```typst
  unit-mark(m)
  feed-mark((type:"unit", id:id, name:hit.name, section:hit.sec, caption:cap))
```

- [ ] **Step 3: `sectionopener` emits a feed section mark** — in `sectionopener` (359), immediately after the `unit-mark` boundary line (366), add:

```typst
  feed-mark((type:"section", idx:idx, en:en, he:he, blurb:blurb, cue:cue, epithet:epithet, id:id))
```
(`blurb`/`cue`/`epithet` may be content — the extractor's `convert-span` handles content or string. `cue`/`epithet` default `none` → null.)

- [ ] **Step 4: Verify pixel-identical + boundary counts**
```bash
bash build/tools/render-diff.sh boundaries && diff build/.rdiff/baseline.sha build/.rdiff/boundaries.sha && echo IDENTICAL
/tmp/typst-bin/typst query --font-path build/fonts --field value \
  build/typst/shirei-shabbat-FULL.typ "<ss-feed>" | grep -o '"type":"unit"' | wc -l   # expect 48
/tmp/typst-bin/typst query --font-path build/fonts --field value \
  build/typst/shirei-shabbat-FULL.typ "<ss-feed>" | grep -o '"type":"section"' | wc -l # expect 4
```
Expected: `IDENTICAL`; 48 unit marks (matching the manifest's 48 units — Mi Shebeirach counts once via whichever variant `select-mi-shebeirach.sh` activated); 4 section marks.

- [ ] **Step 5: Commit** — `git add build/typst/book.typ && git commit -m "feed: startprayer/submark/sectionopener emit <ss-feed> unit & section boundaries (pixel-identical)"`

---

## Task 4: Raw display blocks + explicit gold on in-place convergence blocks

**Files:** Modify `build/typst/content/shared/maariv-shma.typ`; the other in-place-gold sites enumerated in Step 1.

**Interfaces:** Ensures the feed carries (a) the raw Sh'ma block's text and (b) `gold:true` on every convergence block that print applies by in-place styling rather than via `chatimah()` (which Task 2 already flags). Per `CONVERGENCE-MAP.md §4–5`: the Sh'ma's Exodus close, Vayechulu's final clause, the Festival Kiddush seal.

- [ ] **Step 1: Enumerate the in-place gold blocks** — cross-check source against the map:
```bash
grep -rn "fill:GOLDD\|fill:GOLD" build/typst/content --include=*.typ | grep -iv "chatimah\|eyebrow\|seasonmark\|smallcaps\|rubric"
```
Read `liturgy-map/CONVERGENCE-MAP.md §4–5` and confirm the set = {Sh'ma Exodus close (`maariv-shma.typ:37-38`), Vayechulu final clause, Festival Kiddush seal}. Any in-place gold block NOT already a `chatimah()` call needs `gold:true` (Step 3). Record the exact sites.

- [ ] **Step 2: Sh'ma raw block → content-bearing feed mark** — apply the Task-1 Step-4 decision (strategy A: reference-move). In `maariv-shma.typ`, replace the Phase-1 content-less mark (`#feed-mark((type:"display", unit:"shma.the-shma@shabbat-maariv"))`, line 6) with a content-bearing mark whose `he`/`tr`/`en` reference `#let` bindings that ALSO drive the existing `text()` renders — **moving** the three existing string literals into bindings, never re-typing them. `gold:true` (the Sh'ma line is a convergence site). Do NOT alter any glyph. If strategy B was chosen in Task 1, implement that instead (extractor side-file), and skip the block edit here.

- [ ] **Step 3: Add `gold:true` at each in-place gold call site** — for a convergence block rendered through an instrumented helper with a content arg (e.g. `maariv-shma.typ:37` `#ts([#text(fill:GOLDD)[…]], [#text(fill:GOLDD)[…]], …)`), add `gold:true` to that call: `#ts([…], […], gold:true)`. This requires `ts`/`stanza`/`eng` to accept and forward a `gold: false` param — add `gold: false` to those helper signatures in `book.typ` and include `gold:gold` in their `feed-mark(...)` payload (a no-op for layout; verify pixel-identical). Do the same for Vayechulu's final clause and the Festival Kiddush seal at the sites found in Step 1.

- [ ] **Step 4: Verify pixel-identical + gold flags present**
```bash
bash build/tools/render-diff.sh gold && diff build/.rdiff/baseline.sha build/.rdiff/gold.sha && echo IDENTICAL
/tmp/typst-bin/typst query --font-path build/fonts --field value \
  build/typst/shirei-shabbat-FULL.typ "<ss-feed>" | grep -o '"gold":true' | wc -l
```
Expected: `IDENTICAL`; gold count = (chatimah blocks from Task 2) + (the in-place sites from Step 1) — record it; the golden fixture (Task 8) locks it. Kabbalat Shabbat carries no gold by ruling (2026-07-06) — confirm none of its blocks flag gold.

- [ ] **Step 5: Commit** (tracked files only; if `mi-shebeirach-local.typ` was touched it stays uncommitted) — `git add build/typst/content && git reset -- build/typst/content/shared/mi-shebeirach-local.typ 2>/dev/null || true && git commit -m "feed: raw Sh'ma block carries text (reference-move, no re-type) + explicit gold on in-place convergence blocks (pixel-identical)"`

---

## Task 5: The extractor — `build/tools/extract-feed.py`

**Files:** Create `build/tools/extract-feed.py`.

**Interfaces:** CLI: `python3 build/tools/extract-feed.py --entry <typst-entry> --slug <slug> --volume-json <path> --git-sha <sha> --pages <n> --typst <binpath> --font-path <fonts> --out <feed.json>`. Consumes: one `typst query "<ss-feed>" --field value` run (JSON array of dicts, document order). Produces: `feed.json` per spec §"feed.json — concrete shape". Stdlib only (`json`, `subprocess`, `argparse`, `unicodedata`, `re`, `sys`).

- [ ] **Step 1: Write the failing test** — `build/tests/test_extract_feed.py` (stdlib `unittest`): feed a small hand-built `<ss-feed>` array (a section, a unit, two paired stanzas + english, a ritual mark, a chatimah) through the pure functions and assert the assembled `feed.json` structure.

```python
import unittest
from extract_feed import convert_span, strip_nikud, assemble

class TestConvert(unittest.TestCase):
    def test_plain_string_span(self):
        self.assertEqual(convert_span("abc"), [{"t": "abc"}])
    def test_emph_functree(self):
        node = {"func":"sequence","children":[
            {"func":"text","text":"a"}, {"func":"space"},
            {"func":"emph","body":{"func":"text","text":"b"}}]}
        self.assertEqual(convert_span(node), [{"t":"a"},{"t":" "},{"em":[{"t":"b"}]}])
    def test_styled_recurses_child_drops_style(self):
        node = {"func":"styled","child":{"func":"text","text":"g"},"styles":".."}
        self.assertEqual(convert_span(node), [{"t":"g"}])
    def test_unknown_func_raises(self):
        with self.assertRaises(ValueError):
            convert_span({"func":"linebreak"})
    def test_strip_nikud(self):
        self.assertEqual(strip_nikud("שָׁלוֹם"), "שלום")

class TestAssemble(unittest.TestCase):
    def test_verse_pairing_and_marks_fold(self):
        marks = [
          {"type":"section","idx":0,"en":"Welcoming","he":"קבלת","blurb":"b","cue":None,"epithet":None,"id":"kabbalat@v","folio":1,"phys":7},
          {"type":"unit","id":"kabbalat.lcha-dodi@v","name":"L'cha Dodi","section":0,"caption":"c","folio":12,"phys":18},
          {"type":"ritual","label":"some bow","folio":13,"phys":19},
          {"type":"stanza","tr":"Bo'i","he":"בּוֹאִי","label":"9 · Bo'i","folio":13,"phys":19},
          {"type":"english","label":"9 · Bo'i","en":"Come in peace","footnote":None,"folio":14,"phys":20},
        ]
        feed = assemble(marks, volume="v", title={"en":"T","he":"ת"},
                        printing={"gitSha":"x","pages":72,"builtAt":"t"},
                        license={"spdx":"CC-BY-NC-SA-4.0","attribution":"a"})
        u = feed["units"][0]
        self.assertEqual(u["id"], "kabbalat.lcha-dodi@v")
        stanza = [b for b in u["blocks"] if b["type"]=="stanza"][0]
        self.assertEqual(stanza["verse"], "9 · Bo'i")
        self.assertEqual(stanza["marks"][0]["label"], "some bow")   # ritual folded in
        eng = [b for b in u["blocks"] if b["type"]=="english"][0]
        self.assertEqual(eng["verse"], "9 · Bo'i")                  # paired by label
        self.assertEqual(stanza["bare"], "בואי")                    # nikud stripped
        self.assertEqual(feed["pageIndex"]["13"][0]["unit"], "kabbalat.lcha-dodi@v")
```

- [ ] **Step 2: Run it, verify it fails** — `cd build/tools && python3 -m unittest -v ../tests/test_extract_feed.py` → FAIL (module not found / functions undefined).

- [ ] **Step 3: Implement `extract-feed.py`** — the pure functions first (so the test drives them), then the CLI wrapper:

```python
#!/usr/bin/env python3
"""Extract feed.json from an instrumented Shirei Shabbat volume via `typst query <ss-feed>`.
Stdlib only (zero-network invariant). Fails loudly on any unmapped Typst func."""
import argparse, json, re, subprocess, sys, unicodedata

# --- func-tree -> span array (per docs/superpowers/spikes/2026-07-10-typst-query-serialization.md)
_KNOWN = {"text","space","emph","strong","sequence","styled","linebreak","parbreak","smartquote"}
def convert_span(node):
    """node may be a plain string OR a Typst func-tree dict. Returns a list of span dicts."""
    if node is None: return []
    if isinstance(node, str): return [{"t": node}] if node else []
    f = node.get("func")
    if f == "text": return [{"t": node.get("text","")}]
    if f == "space": return [{"t": " "}]
    if f == "linebreak": return [{"t": "\n"}]
    if f == "parbreak": return [{"t": "\n\n"}]
    if f == "smartquote": return [{"t": node.get("double") and '"' or "'"}]
    if f == "emph": return [{"em": convert_span(node.get("body"))}]
    if f == "strong": return [{"strong": convert_span(node.get("body"))}]
    if f == "styled": return convert_span(node.get("child"))   # drop opaque styles, keep child
    if f == "sequence":
        out = []
        for c in node.get("children", []): out.extend(convert_span(c))
        return out
    raise ValueError(f"extract-feed: unmapped Typst func {f!r} in node {node!r}")

_NIKUD = "".join(chr(c) for c in list(range(0x0591,0x05C8)) + [0x05C0,0x05C3,0x05C6])
def strip_nikud(s):
    """Remove Hebrew points/te'amim, keep base letters + maqaf/space as-is."""
    return "".join(ch for ch in s if ch not in _NIKUD)

def _text_of(spans):
    """Flatten a span list back to plain text (for `bare`)."""
    out = []
    for sp in spans:
        if "t" in sp: out.append(sp["t"])
        elif "em" in sp: out.append(_text_of(sp["em"]))
        elif "strong" in sp: out.append(_text_of(sp["strong"]))
    return "".join(out)

def _he_bare(he):
    """he is a plain string (nikud) in the common case; strip to bare."""
    s = he if isinstance(he, str) else _text_of(convert_span(he))
    return strip_nikud(s)

def assemble(marks, volume, title, printing, license):
    sections, units = [], []
    cur_unit, pending_marks = None, []
    for m in marks:
        t = m.get("type")
        if t == "section":
            sections.append({"idx": m["idx"], "en": m.get("en"), "he": m.get("he"),
                             "blurb": _text_of(convert_span(m.get("blurb"))) if m.get("blurb") else None,
                             "cue": _text_of(convert_span(m.get("cue"))) if m.get("cue") else None,
                             "epithet": _text_of(convert_span(m.get("epithet"))) if m.get("epithet") else None,
                             "folio": m.get("folio")})
            continue
        if t == "unit":
            cur_unit = {"id": m.get("id"), "name": m.get("name"), "section": m.get("section"),
                        "caption": m.get("caption"), "folios": [], "blocks": []}
            units.append(cur_unit); pending_marks = []
            continue
        if t == "ritual":
            pending_marks.append({"type":"ritual","label": m.get("label")}); continue
        # a content block
        if cur_unit is None:
            raise ValueError(f"extract-feed: block before any unit: {m!r}")
        block = {"type": t, "folio": m.get("folio"), "phys": m.get("phys")}
        if "label" in m and m["label"] is not None:
            block["label"] = m["label"]; block["verse"] = m["label"]   # verse join key = label
        for k in ("tr",):
            if m.get(k) is not None: block[k] = m[k] if isinstance(m[k], str) else _text_of(convert_span(m[k]))
        if m.get("he") is not None:
            block["he"] = m["he"] if isinstance(m["he"], str) else _text_of(convert_span(m["he"]))
            block["bare"] = _he_bare(m["he"])
        if m.get("en") is not None:
            block["text" if t=="rubric" else "en"] = convert_span(m["en"]) if not isinstance(m["en"], str) else m["en"]
        if t == "rubric" and m.get("text") is not None:
            block["text"] = convert_span(m["text"])
        if m.get("footnote") is not None:
            block["footnote"] = convert_span(m["footnote"])
        if m.get("cue") is not None: block["cue"] = m["cue"]
        if m.get("occasion") is not None: block["occasion"] = m["occasion"]
        if m.get("gold"): block["gold"] = True
        if pending_marks: block["marks"] = pending_marks; pending_marks = []
        if m.get("folio") is not None and m["folio"] not in cur_unit["folios"]:
            cur_unit["folios"].append(m["folio"])
        cur_unit["blocks"].append(block)
    # pageIndex: folio -> [{unit, block-index-within-unit}]
    page_index = {}
    for u in units:
        for i, b in enumerate(u["blocks"]):
            fo = b.get("folio")
            if fo is None: continue
            page_index.setdefault(str(fo), [])
            if not any(e["unit"]==u["id"] for e in page_index[str(fo)]):
                page_index[str(fo)].append({"unit": u["id"], "block": i})
    return {"schemaVersion": 1, "volume": volume, "title": title,
            "printing": printing, "license": license,
            "sections": sections, "units": units, "pageIndex": page_index}

def _query(typst, entry, font_path):
    out = subprocess.run([typst, "query", "--font-path", font_path, "--field", "value", entry, "<ss-feed>"],
                         capture_output=True, text=True, encoding="utf-8")
    if out.returncode != 0:
        sys.exit(f"extract-feed: typst query failed:\n{out.stderr}")
    return json.loads(out.stdout)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--entry", required=True); ap.add_argument("--slug", required=True)
    ap.add_argument("--volume-json", required=True); ap.add_argument("--git-sha", required=True)
    ap.add_argument("--pages", type=int, required=True); ap.add_argument("--built-at", required=True)
    ap.add_argument("--typst", required=True); ap.add_argument("--font-path", required=True)
    ap.add_argument("--out", required=True)
    a = ap.parse_args()
    vj = json.load(open(a.volume_json, encoding="utf-8"))
    v = next(x for x in vj if x["slug"] == a.slug)
    marks = _query(a.typst, a.entry, a.font_path)
    feed = assemble(marks, volume=a.slug,
                    title=v.get("title", {"en": v.get("slug"), "he": ""}),
                    printing={"gitSha": a.git_sha, "pages": a.pages, "builtAt": a.built_at},
                    license=v.get("license", {"spdx":"CC-BY-NC-SA-4.0","attribution": v.get("attribution","")}))
    with open(a.out, "w", encoding="utf-8") as fh:
        json.dump(feed, fh, ensure_ascii=False, indent=2, sort_keys=True)
    print(f"extract-feed: wrote {a.out} — {len(feed['units'])} units, "
          f"{sum(len(u['blocks']) for u in feed['units'])} blocks")

if __name__ == "__main__": main()
```
(Note: `volumes.json` may need `title`/`license`/`attribution` fields per volume — add them in Task 9 Step 1 if absent; the extractor falls back gracefully.)

- [ ] **Step 4: Run the test, verify it passes** — `cd build/tools && python3 -m unittest -v ../tests/test_extract_feed.py` → all PASS.

- [ ] **Step 5: Run the extractor on the real book** (end-to-end smoke)
```bash
bash -c '[ -x /tmp/typst-bin/typst ] || (cd build && bash setup.sh); cd build && bash select-mi-shebeirach.sh; \
  python3 tools/extract-feed.py --entry typst/shirei-shabbat-FULL.typ --slug shabbat-maariv \
  --volume-json volumes.json --git-sha "$(git -C .. rev-parse --short HEAD)" --pages 72 \
  --built-at "2026-07-10" --typst /tmp/typst-bin/typst --font-path fonts --out /tmp/feed-smoke.json'
python3 -c "import json;d=json.load(open('/tmp/feed-smoke.json'));print(len(d['sections']),'sections',len(d['units']),'units')"
```
Expected: `4 sections 48 units`; the file parses; spot-check L'cha Dodi has 9 stanzas each paired with an english block by `verse`, and the `bo'i` stanza carries the folded ritual mark.

- [ ] **Step 6: Commit** — `git add build/tools/extract-feed.py build/tests/test_extract_feed.py && git commit -m "feed: stdlib extractor (typst query <ss-feed> -> feed.json) + unit tests"`

---

## Task 6: JSON Schema + stdlib structural validator

**Files:** Create `build/schema/feed.schema.json`, `build/tools/validate-feed.py`; test `build/tests/test_validate_feed.py`.

**Interfaces:** `python3 build/tools/validate-feed.py <feed.json>` exits 0 on valid, non-zero + message on invalid (stdlib only — for `check.sh`'s zero-network invariant). `feed.schema.json` is the canonical contract CI validates with full `jsonschema`.

- [ ] **Step 1: Write the schema** — `build/schema/feed.schema.json` (Draft 2020-12) encoding spec §"feed.json — concrete shape": required top-level `schemaVersion`,`volume`,`title`,`printing`,`license`,`sections`,`units`,`pageIndex`; `units[]` require `id`,`name`,`section`,`blocks`; `blocks[]` `type` ∈ {stanza,trope,english,rubric,chatimah,seasonal,display}; span arrays are `{t|em|strong}` objects; `id` matches `^[a-z0-9-]+(\.[a-z0-9-]+)?@[a-z0-9-]+$`.

- [ ] **Step 2: Write a failing validator test** — `build/tests/test_validate_feed.py`: a minimal valid feed passes; a feed missing `units[].id`, or with an unknown block `type`, or a malformed `id`, fails with a message naming the path.

- [ ] **Step 3: Implement `validate-feed.py`** — a small stdlib structural checker (walks the loaded JSON asserting the required keys/enums/regex above; NOT a general JSON-Schema engine — just the structural invariants the reader relies on). Print `validate-feed: OK (<n> units, <m> blocks)` on success.

- [ ] **Step 4: Run tests + validate the smoke feed** — `python3 -m unittest -v build/tests/test_validate_feed.py`; `python3 build/tools/validate-feed.py /tmp/feed-smoke.json` → OK.

- [ ] **Step 5: Commit** — `git add build/schema build/tools/validate-feed.py build/tests/test_validate_feed.py && git commit -m "feed: JSON Schema + stdlib structural validator (+ tests)"`

---

## Task 7: The full 9-check `check.sh` consistency + licensing gate

**Files:** Modify `build/check.sh` (replace the Phase-1 `== ids ==` block, lines 59-68, with the full feed gate, run per-volume after each compile).

**Interfaces:** Consumes the extractor + validator. Implements spec §Architecture item 5, checks 1–9, all fail-fast. Runs inside the existing `volumes.json` loop context (the selector already ran at line 36).

- [ ] **Step 1: Extract the feed inside the gate** — after each volume compiles (inside the loop, after the page count), run `extract-feed.py` to `/tmp/feed-$slug.json` with `--git-sha $(git rev-parse --short HEAD)` and `--pages $pages`. A non-zero extractor exit (unmapped func, query failure) → `fail=1`.

- [ ] **Step 2: Implement checks 1–9** as shell assertions over the extracted feed (using `python3 -c` one-liners against the JSON, stdlib only):
  1. **query parses** (extractor succeeded).
  2. **Manifest bijection:** `type:"unit"` count == manifest unit count (48) and section count == 4; ids ↔ manifest units one-to-one, in order.
  3. **IDs:** every unit `id` non-empty, unique, matches the AR-3 regex.
  4. **Layer completeness:** ≥1 Hebrew-bearing block per unit; english/translit presence per a small declared per-unit policy table (chatimah-only / rubric-only units declared, in a `build/tests/layer-policy.json`).
  5. **Pagination sanity:** every block `folio ≥ 1`; unit folios monotonically non-decreasing; `max(folio)` == `pages` minus the declared front/back-matter allowance; every in-range folio claimed by ≥1 anchor or allowlisted.
  6. **Verse pairing:** every `verse`-keyed english block's key matches a stanza `verse` in the same unit.
  7. **Coverage:** total Hebrew codepoint count within ±0.5% of the committed golden fixture (Task 8) — catches a raw block silently dropping out (the Sh'ma failure mode).
  8. **Licensing:** no block's text contains the licensed Mi Shebeirach signature string (declared in `build/tests/licensed-signatures.txt`, gitignored-safe: it holds only a short public-domain-incipit *fingerprint* to detect, not the licensed text); the Mi Shebeirach unit is present as the placeholder.
  9. **Schema:** `validate-feed.py` passes.

- [ ] **Step 3: Run the gate** — `bash build/check.sh` → green: 72 pages, 0 NUL, and each of checks 1–9 prints `OK`.

- [ ] **Step 4: Prove it fails loudly** — temporarily break one invariant (e.g. delete a `gold:true`, or comment out one `feed-mark` in a helper), run `check.sh`, confirm the relevant check reports `FAIL` and the script exits non-zero; then revert.

- [ ] **Step 5: Commit** — `git add build/check.sh build/tests/layer-policy.json && git commit -m "feed: full 9-check consistency + licensing gate in check.sh (per volume)"`

---

## Task 8: Golden-feed fixture

**Files:** Create `build/tests/golden/shabbat-maariv-feed.golden.json`.

**Interfaces:** The committed reference feed; `check.sh` check 7 (coverage) and CI diff against it. Liturgy edits become reviewable as feed diffs in PRs.

- [ ] **Step 1: Generate the golden feed** from the current green tree — run the extractor with a **fixed** `--git-sha GOLDEN --built-at GOLDEN` (so the volatile `printing` block does not churn the fixture) → `build/tests/golden/shabbat-maariv-feed.golden.json`.

- [ ] **Step 2: Add a golden-diff step** — a `check.sh` (or a separate `build/tools/diff-golden.sh`) comparison that diffs the freshly-extracted feed (with `printing` normalized to `GOLDEN`) against the committed golden, ignoring only the `printing` block. A mismatch prints the diff and fails — expected whenever liturgy changes (regenerate the golden deliberately).

- [ ] **Step 3: Verify** — `bash build/tools/diff-golden.sh` → `GOLDEN MATCH`.

- [ ] **Step 4: Commit** — `git add build/tests/golden build/tools/diff-golden.sh && git commit -m "feed: commit golden fixture + golden-diff (feed diffs become reviewable in PRs)"`

---

## Task 9: Wire the feed into `build-pdfs.sh` + CI as a third distribution form

**Files:** Modify `build/build-pdfs.sh`, `build/volumes.json`, `.github/workflows/build-siddur.yml` (+ the gitignored `publish-kit/build-siddur.yml` mirror).

- [ ] **Step 1: Add per-volume `title`/`license`/`attribution` to `volumes.json`** (if absent) so the extractor emits real feed metadata. Keep the existing `slug`/`entry`/`pdf` fields.

- [ ] **Step 2: `build-pdfs.sh` emits the feed** — inside the per-volume loop, after the screen PDF compiles, add a third form: `python3 tools/extract-feed.py … --out "$DIST/${slug}-feed.json"` (derived name, same rule-style as `-print-letter.pdf`), then `validate-feed.py`. After the loop, write `dist/feeds.json` — an index array of `{slug, title, feed, pdf, printLetter}` so the reader enumerates volumes without hardcoding.

- [ ] **Step 3: Run it** — `bash build/build-pdfs.sh` → `dist/shabbat-maariv-feed.json` + `dist/feeds.json` alongside the two PDFs; summary lists them.

- [ ] **Step 4: CI wiring** — in `build-siddur.yml` build job: after compile, `pip install jsonschema`, run the extractor, run **full** `jsonschema` validation against `build/schema/feed.schema.json`, run the golden diff; fail the job on any feed/schema/golden error. Pages job: publish `feed.json` + `feeds.json` as artifacts and add the "Read on your phone" affordance placeholder (the reader itself is Phase 3). Release job: attach `feed.json` so overlay consumers can pin a printing. Keep the live workflow and `publish-kit/build-siddur.yml` byte-identical.

- [ ] **Step 5: Commit** — `git add build/build-pdfs.sh build/volumes.json .github/workflows/build-siddur.yml && git commit -m "feed: emit feed.json as a third distribution form (build-pdfs.sh + CI schema/golden validation)"`

---

## Task 10: Print-bug #1 — block-anchored cross-references

**Files:** Modify `build/typst/book.typ` (add a `folio-of` helper after `unit-lookup`); `content/shared/concluding-body.typ:42`, `content/shabbat/maariv-after.typ:71`, `content/shared/kaddish-shalem.typ:13`, `content/shabbat/amidah-silent.typ` (×7).

**Interfaces:** `folio-of(target)` resolves a unit-or-block AR-3 id to its printed folio via the `<ss-unit>`/`<ss-feed>` marks (defined *after* `unit-lookup` to avoid the forward-reference compile error). Consumed by `seasonmark`/prose cross-refs so `see p. NN` derives from layout instead of a hard-coded literal.

- [ ] **Step 1: Enumerate the literals** — `grep -rn "see p\. \|p\. [0-9]" build/typst/content --include=*.typ` → confirm the ~10 sites (concluding-body:42 "see p. 59"; maariv-after:71; kaddish-shalem:13; amidah-silent ×7). Classify each as **unit-level** (first page of a unit — `unit-folio` suffices) or **sub-block** (a specific stanza, e.g. the l'eila line on p. 59 — needs the block folio the feed now carries).

- [ ] **Step 2: Add `folio-of`** to `book.typ` after `unit-lookup` (≈line 160): a `#context` helper that queries `<ss-feed>` for the mark whose `id`/block matches `target` and returns `counter(page).at(loc).first()`; falls back to `unit-folio` for unit-level targets. (Reuse the folio the feed marks already bake where possible.)

- [ ] **Step 3: Replace each literal** with the derived reference — e.g. `concluding-body.typ:42` `see p. 59` → `see p. #folio-of("seasonal.festival-kiddush@shabbat-maariv")` (or the correct block target). Sweep **all** sites together so no fixed/unfixed twins drift.

- [ ] **Step 4: Verify** — `bash build/tools/render-diff.sh printbug1`. Here the render **may legitimately differ** only if a derived folio prints a different (correct) number than the stale literal — inspect any diff page-by-page and confirm each changed number is the *correct* folio (this is the bug being fixed). Then `bash build/check.sh` green (including pagination check 5).

- [ ] **Step 5: Commit** — `git add build/typst && git commit -m "print-bug #1: block-anchored folio-of cross-references replace literal see-p.NN (derived from feed folios)"`

---

## Task 11: Phase-2 close-out — verify, log, update the roadmap

**Files:** Modify `liturgy-map/DECISIONS-LOG.md`; `planning/ROADMAP-FORWARD-2026-07-10.md`; `docs/superpowers/plans/2026-07-10-web-reader-phase-1-feed-foundation.md` (tick the Phase-2 outline as landed, optional).

- [ ] **Step 1: Full green gate from a clean tree** — `bash build/check.sh` → green: 72 pages, 0 NUL, checks 1–9 OK.
- [ ] **Step 2: Final pixel-identity proof (excluding the intended print-bug #1 folio corrections)** — `bash build/tools/render-diff.sh final && diff build/.rdiff/baseline.sha build/.rdiff/final.sha` — expect identical EXCEPT the print-bug #1 pages, which must be the corrected folios (document which pages changed and why).
- [ ] **Step 3: Golden + schema clean** — `bash build/tools/diff-golden.sh` → `GOLDEN MATCH`; `python3 build/tools/validate-feed.py dist/shabbat-maariv-feed.json` → OK.
- [ ] **Step 4: Log the wave** in `liturgy-map/DECISIONS-LOG.md` (dated block: full-helper `<ss-feed>` emission, extractor + feed.json, schema + validator, 9-check gate, golden fixture, CI feed form, print-bug #1 fixed with block folios; print book pixel-identical except the corrected cross-ref folios; no liturgical rulings — Code-lane mechanism).
- [ ] **Step 5: Update the roadmap** — mark ROADMAP-FORWARD §4 Phase 3 "Web-reader Phase 2+" and the print-bug queue as DONE; note Phase 3 (Next.js PWA) is now unblocked (consumes `feed.json`).
- [ ] **Step 6: Commit + close the baton** — `git add liturgy-map/DECISIONS-LOG.md planning/ROADMAP-FORWARD-2026-07-10.md docs/superpowers/plans && git commit -m "liturgy-map + roadmap: log web-reader Phase-2 (feed.json extraction pipeline) complete"`; set this session's STATUS.md row to closed.

---

## Subsequent plans (outline only — each gets its own writing-plans pass)

- **Phase 3 — Next.js static-export PWA reader.** The whole reader experience (spec §"The reader experience"): section-strip + rail nav, stanza-interleaved layers, on-tap footnotes, always-visible captions + ritual marks, sanctuary mode (wake lock + dim), first-run context chooser, offline PWA + scroll restore, press-and-hold page/unit bridge, accessibility, subsetted OFL fonts. Consumes only `feed.json`. Likely splits into sub-plans (nav shell; layer/typography engine; sanctuary mode; PWA/offline; page bridge). **Waits on this plan.**
- **Phase 4 — Broadcast data layer.** Thin Vercel service → Bitfocus Companion `(unitId, blockIndex)` → Singular.live → vMix. The `(unitId, blockIndex)` + verse keys are already in `feed.json`; built when Daniel calls it.

---

## Self-Review

**1. Spec coverage:** helper metadata emission ↔ Architecture item 2 (Tasks 2–4); `typst query` → `feed.json` ↔ item 3 (Task 5); canonical validated projection ↔ item 4 (Tasks 5–6); 9-check gate ↔ item 5 (Task 7, all nine mapped); feed.json shape (sections/units/blocks, verse pairing, marks-fold, bare, gold, pageIndex, license/printing) ↔ spec §"feed.json — concrete shape" (Task 5 `assemble`); golden fixture ↔ §Risks "Feed regression" (Task 8); feed as third distribution form + CI + `feeds.json` ↔ §"Framework, build & hosting" (Task 9); licensing/placeholder-only ↔ §Rights (Task 7 check 8); print-bug #1 ↔ §"seasonmark.target" (Task 10). Reader UI + broadcast → Phases 3–4 (out of scope, correctly deferred).

**2. Placeholder scan:** every code step carries real code (helper snippets, extractor with the full func-tree mapping, test bodies, gate check list). The only procedural steps (Task 4 Step 1 grep-and-cross-check; Task 10 Step 1 enumerate) name the exact command + the authoritative source (`CONVERGENCE-MAP.md`, the grep) rather than inventing site lists that could go stale — a deliberate accuracy choice, not a placeholder.

**3. Type consistency:** `feed-mark(v)` payload field names (`type`,`tr`,`he`,`en`,`label`,`gold`,`cue`,`occasion`,`footnote`,`id`,`name`,`section`,`caption`,`idx`,`blurb`,`epithet`) are used identically in the helpers (Tasks 2–4) and consumed identically in `assemble` (Task 5). `convert_span` accepts both a plain string and a func-tree everywhere it is called. `verse` join key = the `label` string throughout. `<ss-feed>` (feed) vs `<ss-unit>` (rail) strictly distinct.

**Open risk carried into execution (Task 1 gates it):** if in-helper `feed-mark` proves NOT pixel-identical (e.g. `context` introduces a spurious break), Tasks 2–4 must instead emit marks as additive lines at call sites (like Phase 1's raw-block marks) — a larger content-file surface. Task 1 is the go/no-go for the centralized-in-helper approach; do not proceed to Task 2 until it reports IDENTICAL.

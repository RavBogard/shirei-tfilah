# Web Reader — Phase 1: Feed Foundation Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.
> **Revision v2 (2026-07-10):** hardened after two adversarial Fable reviews. Sacred-text instrumentation is now **additive-mark-only** (never wrap or re-type Hebrew — see Task 5). The `folio-of`/`seasonmark` print-bug fix moved to **Phase 2** (it needs block-anchored folios to be correct). `check.sh` gate paths, the identity-check command, baseline persistence, and the Mi Shebeirach id-duality are all corrected below.

**Goal:** De-risk and lay the instrumentation foundation the whole web reader rests on — confirm the `typst query` serialization mechanism, then perform the bounded, string-identical content-instrumentation + AR-3 ID-population wave — so the shipped print book stays pixel-identical while the document becomes feed-extractable.

**Architecture:** Shirei Shabbat is a single Typst 0.13.1 project (`build/typst/`). Content lives once in declarative helper-call files (`content/{shared,shabbat}/*.typ`); `book.typ` is the template/renderer; an edition manifest (`editions/shabbat-maariv.typ`) carries volume data. Phase 1 formalizes the existing content/renderer split: promote a duplicated trope helper into `book.typ`, add a `<ss-feed>` metadata emitter, make the two raw display blocks feed-discoverable via additive marks, populate the already-wired-but-unused AR-3 `id:` on all 52 rail marks, and prove the emit + `typst query` mechanism end-to-end. **No liturgical text changes.** Every step is verified pixel-identical against a render-diff baseline.

**Tech Stack:** Typst 0.13.1 (vendored, `build/tools/`), OFL fonts (`build/fonts/`), Bash (`build/check.sh`, `build/setup.sh`, `build/select-mi-shebeirach.sh`), WSL for builds on Windows. No Node/network in Phase 1 (that arrives in Phase 2).

## Global Constraints

- **Typst version:** vendored 0.13.1 only (`/tmp/typst-bin/typst`); `typst query` on this version returns metadata **values only — never element locations or pages** (spike-confirmed). Page numbers ride *inside* each metadata value.
- **Zero liturgical text change:** every Phase 1 edit is a string-identical refactor or an invisible-metadata addition. The shipped PDF must render **pixel-identical** (render-diff gate, Task 2). **Never transcribe Hebrew/transliteration from this plan** — instrument sacred blocks with *additive* marks placed before them; never wrap or re-type their bodies.
- **Build cwd:** `check.sh` and the toolchain run from **`build/`** (`cd "$(dirname "$0")"`). Use build-relative paths — `--font-path fonts`, `typst/shirei-shabbat-FULL.typ` — NOT repo-root `build/...` paths.
- **Build toolchain (WSL, vendored, zero-network):** always chain setup into the same invocation: `[ -x /tmp/typst-bin/typst ] || bash setup.sh` then the typst call. **Never run two WSL builds in parallel** (a background subagent may hold the build lane). `/tmp/typst-bin` and anything else under `/tmp` evaporate between WSL invocations — so **persist baselines under `build/.rdiff/`** (gitignored), never `/tmp`.
- **Metadata byte-identity rule:** feed data uses a **fresh `<ss-feed>` label** — never the rail's `<ss-unit>`. `<ss-unit>` query semantics (first-unit-wins, in `book.typ`) drive the printed rail and must stay behavior-identical. Adding an `id:` key to `<ss-unit>` marks is permitted (the rail + `unit-folio` read only `.sec`/`.unit`/`.cap`; `id` is inert to layout — Fable-confirmed).
- **AR-3 id scheme:** unit marks → `<section-slug>.<unit-slug>@shabbat-maariv`; section openers → `<section-slug>@shabbat-maariv` (a deliberate deviation from AR-3's `<section>.<unit>@` shape, recorded here). **Section slugs:** `kabbalat`, `shma`, `amidah`, `concluding`, `seasonal`. **Unit slug** = the manifest unit name, lowercased, with `'`/`’` **dropped**, and every run of spaces / `&` / `·` / `—`(em-dash) collapsed to a single `-`. Worked: `L'cha Dodi`→`lcha-dodi`; `V'ahavta & Tzitzit`→`vahavta-tzitzit`; `The Sh'ma`→`the-shma`; `K'dushat HaShem`→`kdushat-hashem`; `Me'ein Sheva`→`meein-sheva`; `Mi Shebeirach — Healing`→`mi-shebeirach-healing`; `Remember Us for Life`→`remember-us-for-life`. Omitting `id:` is byte-identical to today; supplying it is the goal.
- **Print-only allowlist:** frontmatter and colophon emit **no** `<ss-feed>` mark (they are print-only). This is declared, not inferred; the Phase-2 coverage check enforces it.
- **Process hygiene (`build/README.md`):** small surgical edits; `bash build/check.sh` green after every task; commit after every verified task; one agent at a time inside `build/typst/content/`; take a non-clean NUL scan seriously (Windows↔Linux mount corruption).

---

## Pre-flight (session owner, once — not a subagent task)

- [ ] STATUS.md baton row for this build/** session is **open** (it is, for this session). `check.sh`'s `== baton ==` step warns on any OPEN cowork row touching `build/` — confirm none before committing. The live cowork Rosh-Hashanah row (`planning/`/`research/` lane) is disjoint and does not conflict.
- [ ] Confirm no other WSL build is running (a rail-prototype subagent held the lane earlier). Phase 1 builds run **serialized**, never concurrent with another build.

---

## File Structure

**Modified (Code lane, `build/**`):**
- `build/typst/book.typ` — gains `ts()` (promoted trope helper) + `feed-mark()` (`<ss-feed>` emitter); `sectionopener()` gains an `id:` parameter. All additive except the `sectionopener` signature.
- `build/typst/content/shared/{maariv-shma,concluding-body}.typ`, `build/typst/content/shabbat/{maariv-after,kiddush,amidah-vayechulu}.typ` — delete the five local `ts()` copies.
- `build/typst/content/**/*.typ` (every unit-bearing file, incl. **both** `mi-shebeirach-placeholder.typ` and gitignored `mi-shebeirach-local.typ`) — add `id:` to every `startprayer`/`submark`.
- `build/typst/content/shared/maariv-shma.typ`, `build/typst/shirei-shabbat-FULL.typ` — one additive `#feed-mark(...)` line before each of the two raw display blocks.
- `build/typst/shirei-shabbat-FULL.typ` — add `id:` to all four `sectionopener()` calls.
- `build/check.sh` — a minimal Phase-1 id assertion after the volumes loop (full 9-check gate is Phase 2).
- `.gitignore` — add `build/.rdiff/`.

**New:**
- `build/tools/render-diff.sh` — render-diff harness (durable baseline under `build/.rdiff/`).
- `docs/superpowers/spikes/2026-07-10-typst-query-serialization.md` — the spike's documented serialization contract (consumed by the Phase 2 extractor).

**Untouched invariants:** `build/fonts/`, `build/tools/typst*` tarball, `editions/shabbat-maariv.typ` liturgical data, all Hebrew text.

---

## Task 1: Serialization spike — confirm the `<ss-feed>` mechanism, document the contract

**Files:** Create `docs/superpowers/spikes/2026-07-10-typst-query-serialization.md`; scratch (throwaway) `/tmp/spike.typ`.

**Interfaces:** Produces the documented serialization contract (folio/phys bake-in; `styled` nodes drop style → gold/emph must be explicit fields; func-tree→span mapping) that Task 5 and all of Phase 2 rely on.

- [ ] **Step 1: Write the spike probe** — `/tmp/spike.typ`:

```typst
#set page(width:7in, height:10in)
#counter(page).update(5)   // simulate a post-reset folio
#let feed-mark(v) = context [#metadata((
  ..v,
  folio: counter(page).get().first(),
  phys:  here().page(),
)) <ss-feed>]

Plain body text.
#feed-mark((type:"stanza", label:"probe-a"))
#feed-mark((type:"english", note:"probe-b"))
Body with #text(fill:rgb("#b8860b"))[a gold span] and #emph[emphasis].
```

- [ ] **Step 2: Run the query, observe serialization**

Run (from repo root):
```bash
bash -c '[ -x /tmp/typst-bin/typst ] || (cd build && bash setup.sh); /tmp/typst-bin/typst query --font-path build/fonts --field value /tmp/spike.typ "<ss-feed>" --pretty'
```
Expected: a JSON array of two dicts, each carrying `folio: 5` and a `phys` number — proving page numbers bake into the value. Record the exact shape.

- [ ] **Step 3: Confirm the two sharp edges the spec claims**

(a) Add a metadata value whose payload is rich content (`#feed-mark((type:"t", body:[a *bold* word]))`) and re-query; confirm the payload serializes as a **func-tree** (`{"func":"sequence",...}` / `{"func":"text","text":"..."}`) and that a **styled node does not carry its fill/style** — this is why gold/emph must be explicit fields, not inferred. (b) Confirm the label must sit on the metadata **inside** the `context` block (labeling the context expression itself yields a valueless `{"func":"context"}` stub).

- [ ] **Step 4: Write the contract doc** — `docs/superpowers/spikes/2026-07-10-typst-query-serialization.md`

Paste the actual observed JSON. Document: the working `feed-mark` form; the sharp edges (interior label; styled-drops-style → explicit `gold:`/`em` fields; fresh `<ss-feed>` label distinct from `<ss-unit>`); and the func-tree→span mapping the Phase-2 extractor implements (`text`→`{"t":…}`, `emph`→`{"em":…}`, explicit gold field→`{"gold":…}`). If any claim fails to reproduce, STOP and report — the mechanism is the foundation.

- [ ] **Step 5: Commit**
```bash
git add docs/superpowers/spikes/2026-07-10-typst-query-serialization.md
git commit -m "spike: confirm typst-query <ss-feed> serialization contract (folio bake, style-drop, interior label)"
```

---

## Task 2: Render-diff harness + durable baseline (the pixel-identity gate)

**Files:** Create `build/tools/render-diff.sh`; modify `.gitignore`; baseline `build/.rdiff/baseline.sha` (gitignored).

**Interfaces:** `render-diff.sh <label>` → writes `build/.rdiff/<label>.sha` (per-page sha256 of a 150ppi PNG render). Later tasks verify pixel-identity via `diff build/.rdiff/baseline.sha build/.rdiff/<label>.sha`.

- [ ] **Step 1: Ignore the durable baseline dir** — add `build/.rdiff/` to `.gitignore` (under the process-directories section).

- [ ] **Step 2: Write the harness** — `build/tools/render-diff.sh`:

```bash
#!/usr/bin/env bash
# Render every page to PNG at 150ppi and sha256 them, to verify a string-identical
# refactor leaves the shipped PDF pixel-identical.
# Usage: bash build/tools/render-diff.sh <label>  -> build/.rdiff/<label>.sha
set -euo pipefail
cd "$(dirname "$0")/.."          # -> build/
label="${1:?usage: render-diff.sh <label>}"
[ -x /tmp/typst-bin/typst ] || bash setup.sh
bash select-mi-shebeirach.sh     # match check.sh's Mi Shebeirach selection
mkdir -p .rdiff
png="/tmp/rdiff-png-$label"; rm -rf "$png"; mkdir -p "$png"
/tmp/typst-bin/typst compile --font-path fonts \
  --format png --ppi 150 typst/shirei-shabbat-FULL.typ "$png/p-{p}.png"
( cd "$png" && sha256sum p-*.png | sort ) > ".rdiff/$label.sha"
echo "wrote build/.rdiff/$label.sha ($(wc -l < .rdiff/$label.sha) pages)"
```

- [ ] **Step 3: Capture the baseline at current HEAD (before ANY source change)**

Run: `bash build/tools/render-diff.sh baseline`
Expected: `wrote build/.rdiff/baseline.sha (72 pages)`.
**Recovery protocol:** if `baseline.sha` is ever lost, re-capture ONLY from a clean pre-wave tree (`git stash` your edits, or a fresh checkout at the pre-wave HEAD), never after edits — a post-edit "baseline" silently launders a pixel change.

- [ ] **Step 4: Prove determinism** — `bash build/tools/render-diff.sh baseline2 && diff build/.rdiff/baseline.sha build/.rdiff/baseline2.sha && echo IDENTICAL`
Expected: `IDENTICAL`. If PNG rendering proves non-deterministic on this machine, fall back to `pdfinfo` page-count + PNG spot-check of changed pages; note it in the harness header; do not block.

- [ ] **Step 5: Commit** — `git add build/tools/render-diff.sh .gitignore && git commit -m "build/tools: render-diff harness + durable baseline dir for pixel-identity checks"`

---

## Task 3: Promote `ts()` into `book.typ`, delete the five local copies (print-bug #2)

**Files:** Modify `build/typst/book.typ` (add `ts()` after `stanza`, ~line 482); delete the local `#let ts` block from `content/shared/{maariv-shma,concluding-body}.typ` and `content/shabbat/{maariv-after,kiddush,amidah-vayechulu}.typ`.

**Interfaces:** a single `#let ts(tr, he, label: none)` in `book.typ`, exported via each file's existing `#import "../../book.typ": *`. Signature unchanged.

- [ ] **Step 1: Prove the five copies are byte-identical before deleting**

Run:
```bash
for f in content/shared/maariv-shma.typ content/shared/concluding-body.typ content/shabbat/maariv-after.typ content/shabbat/kiddush.typ content/shabbat/amidah-vayechulu.typ; do
  sed -n '/#let ts(/,/^}$/p' "build/typst/$f" | md5sum
done
```
Expected: five identical md5 hashes. If any differs, STOP and reconcile before promoting.

- [ ] **Step 2: Add `ts()` to `book.typ`** immediately after the `stanza` helper (after line 482), verbatim:

```typst
// trope stanza: Ezra SIL cantillated Hebrew (hbt), translit left. Promoted
// 2026-07-10 from five byte-identical local copies (maariv-shma, concluding-body,
// maariv-after, kiddush, amidah-vayechulu). Differs from stanza() only in hbt vs hb.
#let ts(tr, he, label: none)={
  block(breakable:false,{
    if label!=none{ eyebrowsm(label); v(2pt) }
    grid(columns:(1fr,1.05fr), column-gutter:18pt, align:(left+top,right+top),
      [#set par(leading:0.8em); #text(size:10pt, fill:rgb("#4a4a52"))[#tr]], hbt(he))
  }); v(3pt)
}
```

- [ ] **Step 3: Delete the local `#let ts(...)` block** from each of the five files (the `#let ts…={ … }; v(3pt)` block through its closing `}`; also delete the `// trope stanza…` comment where present — only `maariv-shma.typ` carries it). Leave `#import "../../book.typ": *` intact.

- [ ] **Step 4: Verify pixel-identical + gate green**
```bash
bash build/tools/render-diff.sh ts-promote && diff build/.rdiff/baseline.sha build/.rdiff/ts-promote.sha && echo IDENTICAL
bash build/check.sh
```
Expected: `IDENTICAL`; `check.sh` green (72 pages, 0 NUL).

- [ ] **Step 5: Commit** — `git add build/typst && git commit -m "book.typ: promote ts() trope helper, delete 5 local copies (print-bug #2; string-identical)"`

---

## Task 4: `sectionopener` `id:` param + populate AR-3 ids on all 52 marks

**Files:** Modify `build/typst/book.typ:351,358`; `build/typst/shirei-shabbat-FULL.typ` (4 openers); every `content/**/*.typ` with a `startprayer`/`submark` — **including both** `content/shared/mi-shebeirach-placeholder.typ` and `content/shared/mi-shebeirach-local.typ`; `build/check.sh`.

**Interfaces:** Consumes the manifest `units` registry (`editions/shabbat-maariv.typ:24-46`) as the ordered source of 48 unit names + 4 opener sections. `startprayer`/`submark` already accept `id:`; only `sectionopener` needs it.

- [ ] **Step 1: Add `id:` to `sectionopener`** — signature (`book.typ:351`): insert `id: none,` before `compact: false`. Mark emission (`book.typ:358`): change
`  unit-mark((sec: idx, unit: -1, cap: ""))`
to
`  { let m=(sec: idx, unit: -1, cap: ""); if id != none { m.insert("id", id) }; unit-mark(m) }`

- [ ] **Step 2: Populate opener ids** in `shirei-shabbat-FULL.typ` — add `id:` to each `sectionopener(...)`: `sectionopener(0,…)`→`id: "kabbalat@shabbat-maariv"`; `(1,…)`→`"shma@shabbat-maariv"`; `(2,…)`→`"amidah@shabbat-maariv"`; `(3,…)`→`"concluding@shabbat-maariv"`.

- [ ] **Step 3: Populate unit ids** on every `startprayer`/`submark` across `content/**`, per the Global-Constraints slug scheme, in manifest `units` order. Work file-by-file; for each call resolve its unit via the manifest `units` list and emit `<section-slug>.<unit-slug>@shabbat-maariv`. Representative examples:

| call site | id: |
|---|---|
| `startprayer("L'cha Dodi", …` | `"kabbalat.lcha-dodi@shabbat-maariv"` |
| `startprayer("The Sh'ma", …` | `"shma.the-shma@shabbat-maariv"` |
| `submark("V'ahavta & Tzitzit")` | `"shma.vahavta-tzitzit@shabbat-maariv"` |
| `startprayer("Draw Near", …` (Avodah alias) | `"amidah.avodah@shabbat-maariv"` |
| `startprayer("Aleinu", …` | `"concluding.aleinu@shabbat-maariv"` |

The unit slug tracks the **manifest unit name** (post-alias), not the display title, so `unit-lookup` and the id agree.

- [ ] **Step 4: Id the Mi Shebeirach in BOTH variants (machine-independence)** — `select-mi-shebeirach.sh` includes exactly one of `mi-shebeirach-placeholder.typ` / `mi-shebeirach-local.typ` (the gitignored local wins on Daniel's machine; the placeholder in CI). Add the same `id: "concluding.mi-shebeirach-healing@shabbat-maariv"` to the `startprayer` in **both** files so the count is 52 regardless of which compiles. **Do not commit `mi-shebeirach-local.typ`** (gitignored, licensed — CLAUDE.md).

- [ ] **Step 5: Add the Phase-1 id assertion to `check.sh`** — insert **after** the `done < <(python3 … )` volumes loop (line 58) and **before** `exit $fail`, so it is not inside the loop (which was clobbered once, commit 695abf6):

```bash
echo "== ids (evening book, Phase-1 feed foundation) =="
ids=$(/tmp/typst-bin/typst query --font-path fonts \
  typst/shirei-shabbat-FULL.typ "<ss-unit>" --field value | grep -oE '"id":"[^"]*"')
n_ids=$(printf '%s\n' "$ids" | grep -c .)
n_uniq=$(printf '%s\n' "$ids" | sort -u | grep -c .)
if [ "$n_ids" -ne 52 ] || [ "$n_uniq" -ne 52 ]; then
  echo "   FAIL: expected 52 unique AR-3 ids, got $n_ids ($n_uniq unique)"; fail=1
else
  echo "   OK: 52 unique AR-3 ids"
fi
```
(No `2>/dev/null` — a query error must surface, not silently read as 0. The selector already ran at line 36, so whichever variant is active carries its id.)

- [ ] **Step 6: Verify pixel-identical (ids are invisible metadata) + new gate**
```bash
bash build/tools/render-diff.sh ids && diff build/.rdiff/baseline.sha build/.rdiff/ids.sha && echo IDENTICAL
bash build/check.sh
```
Expected: `IDENTICAL`; `check.sh` prints `OK: 52 unique AR-3 ids` and stays green.

- [ ] **Step 7: Commit** (tracked files only; the local Mi Shebeirach edit stays uncommitted)
```bash
git add build/typst/book.typ build/typst/shirei-shabbat-FULL.typ build/typst/content build/check.sh
git reset -- build/typst/content/shared/mi-shebeirach-local.typ 2>/dev/null || true
git commit -m "instrumentation: AR-3 ids on all 52 marks + sectionopener id: param + check.sh id gate (string-identical)"
```

---

## Task 5: Make the two raw display blocks feed-discoverable (additive `<ss-feed>` marks)

**Files:** Modify `build/typst/book.typ` (add `feed-mark()`); `build/typst/content/shared/maariv-shma.typ` (one line before the Sh'ma block); `build/typst/shirei-shabbat-FULL.typ` (one line before the back-matter header).

**Interfaces:** `feed-mark(v)` emits an invisible `<ss-feed>` metadata mark with `folio`/`phys` baked in. Placed as an **additive line before** each raw block — the sacred block itself is **not touched, wrapped, or re-typed** (this is the corruption-proof form; the Fable review caught an earlier draft that re-typed the Sh'ma and swapped its curly apostrophes for ASCII).

- [ ] **Step 1: Add `feed-mark` to `book.typ`** (near `unit-mark`, ~line 113):

```typst
// Feed emission (web reader). Distinct <ss-feed> label — never <ss-unit>.
// Page numbers bake into the value (typst query returns no locations on 0.13.1).
// Invisible: emits only metadata, so placement is layout-inert (like unit-mark).
#let feed-mark(v) = context [#metadata((
  ..v,
  folio: counter(page).get().first(),
  phys:  here().page(),
)) <ss-feed>]
```

- [ ] **Step 2: Mark the raw Sh'ma block** — in `maariv-shma.typ`, add ONE new line **immediately before** the existing `#block(breakable:false, align(center, {` line (the Sh'ma declaration). Do NOT edit the block. New line, verbatim (ASCII only — no Hebrew):
```typst
#feed-mark((type:"display", unit:"shma.the-shma@shabbat-maariv"))
```

- [ ] **Step 3: Mark the back-matter header** — in `shirei-shabbat-FULL.typ`, add ONE new line **immediately before** the `#text(size:22pt, weight:"bold", fill:TWID)[Seasonal Insertions & Kiddush]` line (line ~90) and **after** the preceding `#pagebreak(...)` (so the mark anchors to the header's own page, not the prior one). There is no Hebrew line in this header. New line, verbatim:
```typst
#feed-mark((type:"section-head", en:"Seasonal Insertions & Kiddush"))
```

- [ ] **Step 4: Verify pixel-identical + `<ss-feed>` now emits**
```bash
bash build/tools/render-diff.sh feedmark && diff build/.rdiff/baseline.sha build/.rdiff/feedmark.sha && echo IDENTICAL
n=$(/tmp/typst-bin/typst query --font-path build/fonts --field value build/typst/shirei-shabbat-FULL.typ "<ss-feed>" | grep -o '"folio"' | wc -l)
echo "ss-feed marks: $n"   # expect 2
bash build/check.sh
```
Expected: `IDENTICAL`; `ss-feed marks: 2` (each with a baked `folio`); `check.sh` green.

- [ ] **Step 5: Commit** — `git add build/typst && git commit -m "instrumentation: feed-mark helper + additive <ss-feed> marks on the two raw display blocks (Sh'ma head, back-matter head; string-identical, no text touched)"`

---

## Task 6: Phase-1 close-out — verify the whole foundation, declare the allowlist, log

**Files:** Modify `liturgy-map/DECISIONS-LOG.md`; `docs/superpowers/spikes/2026-07-10-typst-query-serialization.md` (append the allowlist).

- [ ] **Step 1: Declare the print-only allowlist** — append to the spike doc: "Print-only (emit no `<ss-feed>`): frontmatter (`content/shabbat/frontmatter.typ`), colophon (`content/shabbat/colophon.typ`). Enforced by the Phase-2 coverage check." (No code change — this is the declared allowlist the spec requires.)

- [ ] **Step 2: Full green gate from a clean tree** — `bash build/check.sh`
Expected: green — 72 pages, 0 NUL, `OK: 52 unique AR-3 ids`, no conflicting build/ claim.

- [ ] **Step 3: Final pixel-identity proof across the whole wave**
```bash
bash build/tools/render-diff.sh final && diff build/.rdiff/baseline.sha build/.rdiff/final.sha && echo "PRINT BOOK PROVABLY UNTOUCHED"
```
Expected: `PRINT BOOK PROVABLY UNTOUCHED`.

- [ ] **Step 4: Log the wave** in `liturgy-map/DECISIONS-LOG.md` — a dated block: instrumentation wave executed (ts promotion, AR-3 id population ×52, `<ss-feed>` marks on the two raw blocks), print book verified pixel-identical, `<ss-feed>` mechanism spike-confirmed. No liturgical rulings (Code-lane mechanism, not liturgy). (Cowork routes its rulings here via Code; a plain append does not collide with the live cowork RH lane.)

- [ ] **Step 5: Commit + close the baton** — `git add liturgy-map/DECISIONS-LOG.md && git commit -m "liturgy-map: log web-reader Phase-1 instrumentation wave (print-identical)"`; then set this session's STATUS.md row to closed.

---

## Subsequent plans (outline only — each gets its own writing-plans pass)

Named, not detailed — Phase 1's spike (Task 1) is what de-risks their design. Write each only after the prior lands.

- **Phase 2 — Extractor + `feed.json` + schema + full gate + build/CI wiring + print-bug #1.** A stdlib-only extractor turns `<ss-feed>` + `<ss-unit>` query output into the `feed.json` shape (spec §"feed.json — concrete shape"): func-tree→span conversion (per Task 1's contract), verse pairing, marks-fold-into-next-block, `bare` nikud-strip, **gold-flag emission** (convergence blocks that print applies by in-place styling — e.g. the Sh'ma's Exodus close — become explicit `gold:` fields; deferred from Phase 1 because they need per-block emission across `stanza`/`ts`/`eng`). Add the JSON Schema, the full 9-check `check.sh` gate (incl. the print-only allowlist coverage + the Mi Shebeirach placeholder licensing assertion), the golden-feed fixture, and the `build-pdfs.sh`/CI feed step. **Also lands print-bug #1 correctly here:** a `folio-of`-style cross-reference helper (defined *after* `unit-lookup` in `book.typ` to avoid the forward-reference compile error) resolving to **block-anchored** folios — the ~10 literal `see p. NN` seasonmarks (`concluding-body.typ:42`, `maariv-after.typ:71`, `kaddish-shalem.typ:13`, and ×7 in `amidah-silent.typ`) split into unit-first-page refs (p. 58, unit-level `unit-folio` suffices) and sub-block refs (p. 59, the l'eila stanza — needs the block-level folio the feed now carries). Swept together so no fixed/unfixed twins drift. **Waits on Phase 1**: the extractor mapping is what the spike locks, and the block folios come from Phase 1's `<ss-feed>` marks.
- **Phase 3 — Next.js static-export PWA reader.** The whole reader experience (spec §"The reader experience"): section-strip + rail nav, stanza-interleaved layers, on-tap footnotes, always-visible captions + ritual marks, sanctuary mode (wake lock + dim), first-run context chooser, offline PWA + scroll restore, press-and-hold page/unit bridge, accessibility, subsetted OFL fonts. Consumes only `feed.json`. Likely splits into sub-plans. **Waits on Phase 2.**
- **Phase 4 — Broadcast data layer (built later).** Thin Vercel service → Bitfocus Companion `(unitId, blockIndex)` → Singular.live → vMix. Contract already in `feed.json`; built when Daniel calls it.

---

## Self-Review

- **Spec coverage (Phase-1 boundary):** ✅ spike (Task 1) ↔ spec §"Next step (a)"; instrumentation wave — ts promotion (Task 3), raw-block feed-marks (Task 5), AR-3 ids ×52 (Task 4) ↔ Architecture item 2 + §"Next step (b)"; `<ss-feed>` emit (Tasks 1,5) ↔ Architecture item 3; minimal id gate (Task 4) ↔ gate check 3; print-only allowlist declared (Task 6). Extractor, schema, full gate, gold-flags, print-bug #1 (folio-of + the ~10 literals), reader, broadcast → explicitly Phases 2–4.
- **Fable findings resolved:** Sh'ma glyph corruption → additive marks, zero re-typing (Task 5); check.sh paths + after-loop placement + no `2>/dev/null` (Task 4 Step 5); `folio-of`/print-bug #1 → deferred to Phase 2 where block folios make it correct and complete; awk identity-check → sed+md5 (Task 3 Step 1); `/tmp` baseline → durable `build/.rdiff/` + recovery protocol (Task 2); Mi Shebeirach id-duality → both variants (Task 4 Step 4); `grep -c`→`grep -o|wc -l` and "no Hebrew line" + mark-after-pagebreak (Task 5); STATUS baton (Pre-flight); print-only allowlist (Task 6); slug rules for `'`/`—`/`&` and the opener-id deviation (Global Constraints).
- **Type consistency:** `feed-mark(v)` / `unit-mark(v)` / `unit-folio(sec,unit)` / `sectionopener(…, id: none, compact:false)` used identically throughout. `<ss-feed>` (feed) vs `<ss-unit>` (rail) strictly distinct.
- **52-count:** manifest 13+10+12+5+8 = 48 units + 4 openers = 52; both Mi Shebeirach variants carry the id so the count is selector-independent (Fable-confirmed).

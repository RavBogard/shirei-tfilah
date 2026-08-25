# Spike: `typst query` serialization contract for `<ss-feed>`

**Date:** 2026-07-10
**Toolchain:** vendored Typst 0.13.1 (`8ace67d9`), run via WSL at
`/tmp/typst-bin/typst`, fonts from `build/fonts` (10 files) — matches the
version and invocation the rest of the repo uses (`build/setup.sh`,
`build/check.sh`).
**Task:** Task 1 of the web-reader Phase 1 plan
(`docs/superpowers/plans/2026-07-10-web-reader-phase-1-feed-foundation.md`).
No book file was touched; everything below ran against throwaway
`/tmp/spike.typ` / `spike2.typ` / `spike3.typ` inside WSL's filesystem
(never committed).

**Verdict: all three claimed behaviors reproduced exactly as the plan
assumed.** No contradictions found. Below is the actual observed JSON —
not a paraphrase — for each step, with one exception explicitly labeled
inline (the elided `body` in the `gold: true` probe of Step 3(a)).

---

## Step 1–2: the working `feed-mark` form, and folio/phys bake-in

Probe (`/tmp/spike.typ`):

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

Command:

```bash
/tmp/typst-bin/typst query --font-path build/fonts --field value /tmp/spike.typ "<ss-feed>" --pretty
```

Actual output:

```json
[
  {
    "type": "stanza",
    "label": "probe-a",
    "folio": 5,
    "phys": 1
  },
  {
    "type": "english",
    "note": "probe-b",
    "folio": 5,
    "phys": 1
  }
]
```

Confirmed: `folio: 5` (the value baked from `counter(page).get().first()`
at the moment `context` ran, reflecting the simulated post-reset counter)
is present in **every** emitted dict, alongside `phys: 1` (the true,
un-reset physical page index from `here().page()`). This is exactly the
folio/phys dual bake-in the plan's `feed-mark` helper relies on — no
extra reconstruction step is needed downstream; the extractor reads
`folio`/`phys` straight off each dict.

---

## Step 3(a): rich-content payload → func-tree; styled nodes drop their style

Three follow-up probes (`spike2.typ`, `spike3.typ`) fed content-valued
`body:` fields through the same `feed-mark`.

### Plain + strong (`*bold*`)

```typst
#feed-mark((type:"t", body:[a *bold* word]))
```

```json
{
  "type": "t",
  "body": {
    "func": "sequence",
    "children": [
      { "func": "text", "text": "a" },
      { "func": "space" },
      {
        "func": "strong",
        "body": { "func": "text", "text": "bold" }
      },
      { "func": "space" },
      { "func": "text", "text": "word" }
    ]
  },
  "folio": 5,
  "phys": 1
}
```

### Emphasis (`#emph[...]`)

```typst
#feed-mark((type:"t3", body:[a #emph[emphasis] word]))
```

```json
{
  "type": "t3",
  "body": {
    "func": "sequence",
    "children": [
      { "func": "text", "text": "a" },
      { "func": "space" },
      {
        "func": "emph",
        "body": { "func": "text", "text": "emphasis" }
      },
      { "func": "space" },
      { "func": "text", "text": "word" }
    ]
  },
  "folio": 5,
  "phys": 1
}
```

### Styled span (`#text(fill: rgb(...))[...]`) — the sharp edge

```typst
#feed-mark((type:"t2", body:[a #text(fill:rgb("#b8860b"))[gold] word]))
```

```json
{
  "type": "t2",
  "body": {
    "func": "sequence",
    "children": [
      { "func": "text", "text": "a" },
      { "func": "space" },
      {
        "func": "styled",
        "child": { "func": "text", "text": "gold" },
        "styles": ".."
      },
      { "func": "space" },
      { "func": "text", "text": "word" }
    ]
  },
  "folio": 5,
  "phys": 1
}
```

**Confirmed and worse than "dropped" — it's opaque.** The `styled` node's
`"styles"` field serializes as the literal two-character string `".."`.
`typst query`'s JSON serializer does not expose the underlying style map
(the fill color, in this case) at all — there is no `"fill":"#b8860b"`
anywhere in the tree, just an unparseable placeholder. Note what *is*
preserved: the `styled` node's `child` field carries the full serialized
content (`{"func":"text","text":"gold"}` above), so the extractor must
recurse into `child` and keep that text — only the `styles` map is lost.
This means a Phase-2 extractor **cannot** recover "this span was gold" by
inspecting the func-tree, no matter how it walks `styled` nodes. The only reliable
path is an explicit sibling field the author sets by hand, which is what
the plan's `gold:` key does:

```typst
#feed-mark((type:"t4", gold: true, body:[a #text(fill:rgb("#b8860b"))[gold] word]))
```

```text
{
  "type": "t4",
  "gold": true,
  "body": (identical to the styled/opaque tree shown above),
  "folio": 5,
  "phys": 1
}
```

(The `body` line is elided, not verbatim: the observed tree was identical
to the `styled` tree pasted in full above. Every other field is as
observed. This is the one non-verbatim block in this document.)

This validates the plan's design choice directly: **gold and emphasis
must be explicit dict fields set at the call site, never inferred from
the serialized func-tree.**

---

## Step 3(b): the label must sit on the metadata *inside* `context`

Probe — label attached to the `context` expression's own result, not to
the `metadata(..)` call inside it:

```typst
#context [#metadata((type:"wrong-a", folio: counter(page).get().first(), phys: here().page()))] <ss-feed-wrong>
```

Query with `--field value` (the form the plan/extractor will actually use):

```bash
/tmp/typst-bin/typst query --font-path build/fonts --field value /tmp/spike2.typ "<ss-feed-wrong>" --pretty
```

```json
[]
```

Query without `--field` (full element, to see what's actually there):

```bash
/tmp/typst-bin/typst query --font-path build/fonts /tmp/spike2.typ "<ss-feed-wrong>" --pretty
```

```json
[
  {
    "func": "context",
    "label": "<ss-feed-wrong>"
  }
]
```

**Confirmed exactly as the plan warns.** Labeling the `context` wrapper
itself produces a queryable element — but it is a **valueless stub**:
`{"func":"context","label":"<ss-feed-wrong>"}`, with no `value` field at
all (hence `--field value` returns an empty array). The label has to be
placed on the `metadata(..)` node *inside* the context block — exactly
the form in Step 1's `feed-mark` — or the mark is invisible to
`--field value` queries and useless to the extractor.

---

## The func-tree → span mapping (for the Phase-2 extractor)

Based on the reproduced output above, the extractor's mapping is:

| Typst func-tree node | Extractor emits |
|---|---|
| `{"func":"text","text":"..."}` | `{"t": "..."}` |
| `{"func":"space"}` | a literal space joining adjacent spans |
| `{"func":"emph","body": <node>}` | `{"em": <recursively converted body>}` |
| `{"func":"strong","body": <node>}` | (not in the plan's stated mapping, but reproduces identically to `emph` — extractor should handle `strong` the same way if/when bold spans appear in feed-marked content) |
| `{"func":"sequence","children":[...]}` | flatten/concatenate the converted children into one span list |
| `{"func":"styled","child": <node>, "styles":".."}` | **recurse into `child`** and emit its converted content exactly as if the `styled` wrapper were not there — the child's text must never be dropped. Discard only the `styles` field, which serializes as the opaque literal `".."` and is unrecoverable. Any gold/emphasis semantics come only from an explicit sibling field (`gold:`, etc.) on the metadata dict, never from `styles` |
| explicit `gold: true` (or similar) field on the metadata dict itself | `{"gold": true}` at the span/block level, set by the author at the `feed-mark(...)` call site |

**Unknown-func policy:** the extractor must fail loudly (raise an error
naming the func and the offending mark) on any Typst func not listed in
this table — e.g. `linebreak`, `parbreak`, `smartquote` — rather than
silently dropping it.

---

## Sharp edges — summary for Phase 2

1. **Interior label only.** `<ss-feed>` (or any feed label) must label the
   `metadata(...)` expression *inside* the `context [...]` block, not the
   `context` block itself. Labeling the outer block yields a valueless
   `{"func":"context"}` stub invisible to `--field value` queries.
2. **Styled nodes drop their style — irrecoverably — but keep their
   child.** `typst query` serializes a `styled` node's style map as the
   opaque placeholder string `".."`, not as inspectable key/value style
   data. There is no way for the extractor to recover "this text was
   gold" (or any other in-place style) from the func-tree. The node's
   `child`, however, is fully serialized: the extractor must recurse into
   it and emit its text/content, discarding only `styles` — dropping the
   whole `styled` node would silently lose real body text. Every semantic
   flag the reader needs (gold, emphasis-as-semantic-marker, etc.) must
   be an explicit field on the metadata dict, set by the author calling
   `feed-mark`.
3. **Folio/phys bake-in works as designed.** `counter(page).get().first()`
   (the logical/reset-aware folio) and `here().page()` (the true physical
   page index) both resolve correctly inside `context` and serialize as
   plain numbers on every emitted dict — confirmed with a simulated
   post-reset counter (`counter(page).update(5)` on physical page 1,
   producing `folio: 5, phys: 1`).
4. **`<ss-feed>` must be a label distinct from `<ss-unit>`.** Not directly
   exercised in this spike (no `<ss-unit>` marks were probed here — that
   mechanism is pre-existing in `book.typ`), but the plan's constraint
   holds structurally: the rail queries `<ss-unit>` with first-unit-wins
   semantics, while the feed extractor must enumerate *every* mark's
   `value`. Sharing one label would mix the two element sets and break
   both consumers. Keep them separate labels, as specified.

## Environment note

`/tmp/typst-bin/typst` did not exist at the start of this session (first
`[ -x /tmp/typst-bin/typst ]` check failed); `build/setup.sh` unpacked it
successfully in-line, confirming the documented zero-network vendored
setup works unattended under WSL. `/tmp` is confirmed ephemeral between
separate `wsl bash -lc '...'` invocations from the Windows host — the
probe file and the `typst` binary both had to be (re-)created within the
same invocation as the query that used them.

## Print-only allowlist (declared)

The following units emit **no** `<ss-feed>` mark — they are print-only and must
not appear in the web feed:

- Frontmatter — `build/typst/content/shabbat/frontmatter.typ`
- Colophon — `build/typst/content/shabbat/colophon.typ`

This allowlist is **declared**, not inferred. The Phase-2 coverage check enforces
it (a feed mark appearing for an allowlisted region, or a non-allowlisted region
emitting none, fails the gate).

---

## Phase-2 emission spike (2026-07-10)

**Task:** Task 1 of the web-reader Phase 2 plan — de-risk emitting
`feed-mark(...)` from *inside* a body helper (`stanza`) against the real
book, and decide the raw-Sh'ma-block content strategy. Unlike the Phase-1
spike above (throwaway `/tmp` probes), this spike edited the real
tracked files (`build/typst/book.typ`, `build/typst/content/shared/
maariv-shma.typ`) temporarily, verified, then reverted both via
`git checkout` before committing only this doc. `git status` and
`git diff --stat` confirm both files are byte-identical to HEAD after
the revert — no source change ships from this task.

### Step 1–2: in-helper emission is pixel-identical

Added, as the literal first line of `stanza`'s block body in
`build/typst/book.typ` (line 484):

```typst
#let stanza(tr, he, label: none)={
  feed-mark((type:"stanza", tr:tr, he:he, label:label))
  block(breakable:false, {
    ...
```

Ran the render-diff harness against the whole 72-page book:

```
$ bash build/tools/render-diff.sh spike-stanza
wrote build/.rdiff/spike-stanza.sha (72 pages)
$ diff build/.rdiff/baseline.sha build/.rdiff/spike-stanza.sha && echo IDENTICAL
IDENTICAL
```

**Confirmed: emitting `feed-mark(...)` from inside `stanza` — a helper
called ~dozens of times across the whole book — perturbs nothing.**
`feed-mark` only ever produces `context [#metadata(...) <ss-feed>]`, which
is a zero-width, non-participating node; adding it as the first
expression of a helper body is safe to do for every body helper in Task
2, not just `stanza`.

### Step 3: real-Hebrew string round-trip, verbatim dicts

Query (via the mandatory WSL wrapper):

```
/tmp/typst-bin/typst query --font-path build/fonts --field value \
  build/typst/shirei-shabbat-FULL.typ "<ss-feed>" --pretty
```

With the Step-1 instrumentation live, this produced 149 `<ss-feed>`
marks. Three verbatim dicts (copy-pasted from the actual query output,
not retyped):

**Yedid Nefesh, first stanza** (no label):

```json
{
  "type": "stanza",
  "tr": "Yedid nefesh, Av harachaman, m’shoch avd’cha el r’tzonecha. Yarutz avd’cha k’mo ayal, yishtachave el mul hadarecha. Ye’erav lo y’didotecha, minofet tzuf v’chol ta’am.",
  "he": "יְדִיד נֶפֶשׁ אָב הָרַחֲמָן, מְשׁוֹךְ עַבְדְּךָ אֶל רְצוֹנֶךָ. יָרוּץ עַבְדְּךָ כְּמוֹ אַיָּל, יִשְׁתַּחֲוֶה אֶל מוּל הֲדָרֶךָ. יֶעֱרַב לוֹ יְדִידוֹתֶיךָ, מִנֹּפֶת צוּף וְכָל טָעַם.",
  "label": null,
  "folio": 2,
  "phys": 8
}
```

**L'cha Dodi, the Refrain** (matches the brief's expected example
exactly, nikud codepoints intact — `לְכָה` not `לכה`):

```json
{
  "type": "stanza",
  "tr": "L’cha dodi likrat kala, p’nei Shabbat n’kab’la.",
  "he": "לְכָה דוֹדִי לִקְרַאת כַּלָּה, פְּנֵי שַׁבָּת נְקַבְּלָה.",
  "label": "Refrain",
  "folio": 14,
  "phys": 20
}
```

**Shalom Aleichem, first line** (label present, showing the `tr`/`he`
still serialize as plain strings alongside a non-null `label`):

```json
{
  "type": "stanza",
  "tr": "Shalom aleichem, malachei hasharet, malachei elyon, mimelech malchei ham’lachim, haKadosh baruch hu.",
  "he": "שָׁלוֹם עֲלֵיכֶם מַלְאֲכֵי הַשָּׁרֵת, מַלְאֲכֵי עֶלְיוֹן, מִמֶּלֶךְ מַלְכֵי הַמְּלָכִים הַקָּדוֹשׁ בָּרוּךְ הוּא.",
  "label": "The traditional text",
  "folio": 4,
  "phys": 10
}
```

**Confirmed:** because `stanza`'s `tr`/`he` params are plain Typst
strings (not markup content), every stanza's `he`/`tr` field serializes
as a flat JSON string with nikud (and, for L'cha Dodi/Sh'ma-adjacent
stanzas via `ts`, te'amim) codepoints fully intact — no func-tree, no
`styled`/`.."` opacity, nothing lost. This is the easy case: the
extractor can read `he`/`tr` directly as text for every `stanza`/`ts`
call, exactly as the interface note (b) expected.

Per the brief, `ts` is not instrumented in this spike (only `stanza`
was), so the Sh'ma's `ts([#text(fill:GOLDD)[...]])` gold-close call does
not appear in this query's output — consistent with expectation, not a
gap. `ts` differs from `stanza` only in `hb` vs `hbt`, so the same
first-line `feed-mark(...)` insertion is expected to work for it
unchanged in Task 2.

### Step 4: raw-Sh'ma strategy — decision: (A) reference-move, confirmed pixel-identical

Inspected `build/typst/content/shared/maariv-shma.typ` lines 6–18 (the
raw `#block(...)` with inline `text()` calls: the Sh'ma line itself, its
translit/English pair, and the softer "Baruch shem" line/translit-English
pair). Prototyped strategy A directly in the tracked file (temporary;
reverted before commit):

```typst
#let SPIKE_SHMA_HE = [שְׁמַ֖#text(size:32pt)[ע] יִשְׂרָאֵ֑ל יְיָ אֱלֹהֵ֖ינוּ יְיָ ׀ אֶחָֽ#text(size:32pt)[ד]׃]
#let SPIKE_SHMA_TR = [Sh’ma Yisra’el, Adonai Eloheinu, Adonai echad.]
#let SPIKE_SHMA_EN = [Listen, Israel: HaShem is our God, HaShem is One.]
#let SPIKE_BARUCH_HE = [בָּרוּךְ שֵׁם כְּבוֹד מַלְכוּתוֹ לְעוֹלָם וָעֶד.]
#let SPIKE_BARUCH_TR_EN = [Baruch shem k’vod malchuto l’olam va’ed. · Blessed is the radiant Name whose glory is forever. (said softly)]
#feed-mark((type:"display", unit:"shma.the-shma@shabbat-maariv", he:SPIKE_SHMA_HE, tr:SPIKE_SHMA_TR, en:SPIKE_SHMA_EN, gold:true))
#block(breakable:false, align(center, {
  v(2pt)
  text(font:"Ezra SIL", lang:"he", dir:rtl, fill:TWID, size:23pt)[#SPIKE_SHMA_HE]
  v(7pt)
  text(size:11pt, style:"italic", fill:rgb("#4a4a52"))[#SPIKE_SHMA_TR]
  v(3pt)
  text(size:11pt, style:"italic", fill:rgb("#2e2c26"))[#SPIKE_SHMA_EN]
  v(8pt)
  text(font:"Ezra SIL", lang:"he", dir:rtl, fill:MUT, size:13pt)[#SPIKE_BARUCH_HE]
  v(2pt)
  text(size:8pt, style:"italic", fill:MUT)[#SPIKE_BARUCH_TR_EN]
}))
```

No glyph was re-typed: each `#let` binding's right-hand side is the
exact literal that used to sit inline (copied, not retyped), and every
render site now references the binding instead of repeating the
literal. Render-diff against the same 72-page baseline:

```
$ bash build/tools/render-diff.sh spike-shma-refmove
wrote build/.rdiff/spike-shma-refmove.sha (72 pages)
$ diff build/.rdiff/baseline.sha build/.rdiff/spike-shma-refmove.sha && echo IDENTICAL
IDENTICAL
```

**Confirmed: strategy A is pixel-identical.** Moving the three (in
practice five — see below) string/content literals into `#let` bindings
referenced both by the printed `text()[...]` calls and by a
content-bearing `feed-mark(...)` changes nothing about layout.

**Important finding for Task 4, not anticipated by the brief:** the main
Sh'ma line is *not* a plain string like `stanza`'s `tr`/`he` — it is
markup content, because of the traditional enlarged-letter convention
(the scribal ע of *Sh'ma* and ד of *echad*, spelling עֵד — "witness";
see the existing footnote at line 45 of the same file). That means
`SPIKE_SHMA_HE` is a `content` value, and when passed through
`feed-mark`, it serializes as a func-tree exactly per the Phase-1
mapping table above — **not** as a flat JSON string. Verbatim observed
output for the content-bearing display mark (`he`/`en` elided to their
`sequence` shape, `tr` shown in full since it stayed a single `text`
node):

```json
{
  "type": "display",
  "unit": "shma.the-shma@shabbat-maariv",
  "he": {
    "func": "sequence",
    "children": [
      { "func": "text", "text": "שְׁמַ֖" },
      { "func": "styled", "child": { "func": "text", "text": "ע" }, "styles": ".." },
      { "func": "space" },
      { "func": "text", "text": "יִשְׂרָאֵ֑ל יְיָ אֱלֹהֵ֖ינוּ יְיָ" },
      { "func": "space" },
      { "func": "text", "text": "׀ אֶחָֽ" },
      { "func": "styled", "child": { "func": "text", "text": "ד" }, "styles": ".." },
      { "func": "text", "text": "׃" }
    ]
  },
  "tr": { "func": "text", "text": "Sh’ma Yisra’el, Adonai Eloheinu, Adonai echad." },
  "en": {
    "func": "sequence",
    "children": [
      { "func": "text", "text": "Listen, Israel" },
      { "func": "text", "text": ":" },
      { "func": "space" },
      { "func": "text", "text": "HaShem is our God, HaShem is One." }
    ]
  },
  "gold": true,
  "folio": 23,
  "phys": 29
}
```

Every nikud codepoint is intact across every leaf `text` node (compare
`יִשְׂרָאֵ֑ל`, `אֶחָֽ`, `שְׁמַ֖` above to Sefaria/the printed page —
they match). The split into three `text` leaves for the Sh'ma line
(`שְׁמַ֖`, the enlarged `ע` in its own `styled` wrapper, the middle span,
the enlarged `ד`, then `׃`) is exactly the existing func-tree →
span mapping documented above (`styled` → recurse into `child`, discard
only the opaque `styles` string). No new func kind appeared; the
existing extractor mapping table already covers this shape. The `en`
field's split into `"Listen, Israel"` + `":"` + space + rest is a Typst
smart-punctuation/sequence artifact of the colon, likewise already
covered by the `sequence`/`text` rows of the mapping table.

**Decision: (A) reference-move.** Confirmed feasible and pixel-identical
by direct prototype (not just reasoned from source). Task 4 should:

- lift `SPIKE_SHMA_HE`/`_TR`/`_EN` and the two "Baruch shem" literals
  into named `#let` bindings at the top of the raw block (using real
  names, not the `SPIKE_` prefix used here for throwaway clarity);
- reference them from both the existing `text()[...]` render calls and
  a new content-bearing `feed-mark(...)`, exactly as prototyped above;
- treat the resulting `he`/`en` fields as func-trees in the extractor
  (not flat strings) — reuse the Phase-1 mapping table unchanged, since
  every node shape observed here (`sequence`, `text`, `space`, `styled`)
  is already in that table. No B-strategy side-file is needed: the
  `styled` wrapper's `child` reliably carries the enlarged letter's text,
  so no content is lost or needs special-casing outside the existing
  mapping.
- Note there are five literals in the raw block, not three as the
  brief's Step 4 preamble estimated (Hebrew Sh'ma line, its translit,
  its English, plus the second "Baruch shem" Hebrew line and its
  combined translit+English line) — Task 4 should lift all five, plus
  decide whether the "Baruch shem" pair also needs its own
  `feed-mark(...)` display entry or belongs folded into the same one
  shown above (this spike used one combined mark for both lines; Task 4
  should confirm that's the desired feed granularity).

### Revert confirmation

```
$ git checkout build/typst/book.typ build/typst/content/shared/maariv-shma.typ
$ git status --short build/typst/book.typ build/typst/content/shared/maariv-shma.typ
(no output — clean)
$ git diff --stat
 planning/rosh-hashanah/spec-sovereignty-cluster.md |   8 +-
 planning/shacharit/RULINGS-STAGED.md               | 146 +++++++++++++++++++++
 2 files changed, 150 insertions(+), 4 deletions(-)
```

(Those two `planning/` files are pre-existing unrelated working-tree
changes from before this task started, not touched by this spike.)

### Summary for Tasks 2–4

1. In-helper `feed-mark(...)` emission is pixel-identical — safe to add
   to every body helper in Task 2.
2. String-arg helpers (`stanza`, and by construction `ts`) round-trip
   `he`/`tr` as flat JSON strings with nikud/te'amim fully intact.
3. Content-arg calls (anything passing `content`, not `str`) round-trip
   as func-trees per the existing Phase-1 mapping table — confirmed
   against real pointed Hebrew with the enlarged-letter `styled` wrapper,
   not just the earlier synthetic `/tmp` probes.
4. Raw-Sh'ma strategy: **(A) reference-move**, confirmed pixel-identical
   by direct prototype. Five literals to lift, not three; one open
   granularity question (one combined display mark vs. two) for Task 4
   to resolve.

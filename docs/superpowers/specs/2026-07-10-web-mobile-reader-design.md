# Design — Shirei Shabbat, web / mobile reader

**Date:** 2026-07-10
**Author:** Code surface (brainstormed with Daniel)
**Status:** design v2 — awaiting Daniel's review before implementation planning
**Revision note (v2):** Revised after two adversarial Fable reviews (architecture
lens + product/UX lens, 2026-07-10). The architecture review *ran the `typst query`
spike* on the vendored 0.13.1 and falsified the v1 mechanism; that finding and the
accepted rewrites from both reviews are integrated below. Three items were flagged for a **Daniel ruling** and are now
**decided (2026-07-10)**: ritual-marks visibility (always-visible, tap-to-deepen),
caption visibility (always-visible wayfinding), and licensed content
(placeholder-only in all public feeds). See the Rulings section.

## Problem

Shirei Shabbat exists today as a print artifact: a single Typst project that
compiles to a 7×10 screen PDF and a US-Letter home-print imposition. Daniel
wants a **mobile-first, web-native edition** — something a congregant opens in a
browser on a phone or iPad that feels like a native app: it scrolls, reflows,
resizes, and is intuitive and beautiful. Crucially it must stay **connected to
the printed book's page numbers** so a leader can say "page 47" and everyone —
book-holders and phone-users — lands together.

The deeper requirement, surfaced during brainstorming: whatever we build must
make it easy to **edit one line of liturgy, or author a whole new service
(e.g. Slichot), and have that change propagate cleanly across every format** —
print PDF, home-print, web reader, and (later) livestream overlays.

## Users & use contexts (decided)

Primary: a **davening companion** for two moments, weighted equally:

- **In the room, during services** — congregants following on their phone/iPad
  instead of or alongside the physical book. Priorities: calm, glanceable,
  dark-friendly, fast, works on bad sanctuary wifi (offline), and — newly
  explicit — **does not lock, dim, or interrupt during prayer**.
- **At home / remote / streaming** — people praying along from elsewhere.
  Priorities: self-guiding via the openers' cue lines and captions (the at-home
  davener has no rabbi's live voice; the cues *are* it). The **livestream
  follower is a hybrid** — they hear the leader call pages through the stream,
  so the page bridge serves them too.

Secondary (architecture must not foreclose, but not v1 priorities): study/learning
and other communities forking the web edition as they can fork the print book.

Explicitly **not** a goal: non-technical authoring (a CMS/UI for rabbis or
volunteers to edit liturgy without touching the repo). Liturgy is authored by
developers/Claude in the repo via the Typst helpers. This decision is what makes
"A-formalized" (below) the right source-of-truth model.

## Decision ledger

| Area | Decision |
|---|---|
| Purpose | Offline-capable web davening companion — in-room **and** at-home. Edition-aware and fork-capable, but not a study/CMS tool in v1. |
| Nav spine | Units/prayers (the print rail, re-expressed screen-native). Page numbers are a **bridge**, not the primary navigation. |
| Page numbers | **Baked per block** into the feed from the real print layout; shown unobtrusively + a press-and-hold page/unit dial so leader callouts land everyone together. Screen and book cannot drift *at build time* (cache-layer drift handled separately). |
| Source of truth | **A-formalized.** Liturgy lives once, in the Typst helper-call content files. `book.typ` is the print renderer; a metadata-emit + `typst query` yields a canonical, JSON-Schema-validated `feed.json`; web + future overlays render only from the feed. No migration to a neutral data format. **Cost, priced honestly:** a one-time content-instrumentation + ID-population wave (see Architecture item 2) — not zero-touch. |
| The contract | Documented content **schema** + **`feed.json` as the canonical, validated projection** + a **consistency gate in `check.sh`**. Optional per-surface fields only when a real need appears. |
| Personalization | Text size / reflow (with an independent **Hebrew size offset**); independent Hebrew / transliteration / English toggles that **interleave per stanza**; footnotes collapsed / expand on tap; **captions and ritual marks always visible**; light / dark (sanctuary) theme; first-run **context chooser**. Persists on device. |
| Visual | Same soul (gold/twilight palette, type voice, wayfinding vocabulary), screen-native body. Convergence gold → a static on-screen landmark; ritual marks → always-visible, tap-to-**deepen**; fore-edge tabs → a section strip. **Dark theme needs a calibrated light-gold functional token** (print's dark GOLDD fails contrast on indigo). |
| Framework | **Next.js** (React), static export + PWA. One-stack coherence with centralreform.live and the future broadcast service; larger contributor pool; keep client JS minimal. |
| Hosting | GitHub Pages alongside the existing landing page; reader + `feed.json` are CI build artifacts. Zero backend, **zero tracking**, for v1. |
| Broadcast (future) | The same `feed.json` feeds a later thin **Vercel** service → **Bitfocus Companion** advances a `(unitId, blockIndex)` pointer → **Singular.live** overlays render onto the **vMix** livestream, keyed to the same page numbers. Data contract designed now; service built later. |
| v1 scope | See the v1 scope section (expanded in v2). Edition-aware for later volumes. |
| Deferred | Search → **v1.1** (but the extractor emits a nikud-stripped `bare` field now, so search isn't a schema retrofit). Also out: live-follow in the reader; the broadcast service itself; audio/melodies; accounts/sync. |
| First step | The `typst query` spike is **resolved** (below); day-one work is locking the extractor's serialization mapping. |

## Architecture — source of truth (A-formalized)

The content files are **already** a clean content-model / renderer split: they
contain mostly declarative helper calls (`startprayer`, `stanza`, `engl`,
`rubric`, `ritual`, `chatimah`, footnotes), while most layout intelligence lives
in `book.typ`. We formalize this rather than migrate it.

1. **Content stays in the Typst helper files.** One place each line of liturgy
   lives. Editing it rebuilds every format. Authoring a new service = new content
   files + edition manifest + one `volumes.json` line (the existing
   `NEW-SERVICE-PLAYBOOK.md`), and it appears in every format automatically.

2. **Helpers additionally emit invisible `#metadata` — plus a bounded
   content-side instrumentation wave.** Instrumenting `book.typ` alone misses
   real liturgy: the Sh'ma's six words are a raw `#block` in
   `content/shared/maariv-shma.typ`, and every trope passage flows through a
   local `ts()` helper duplicated across ~five content files
   (`maariv-shma.typ`, `concluding-body.typ`, `amidah-vayechulu.typ`,
   `kiddush.typ`, `maariv-after.typ`). The wave (**no liturgical *text* changes**;
   string-identical refactors, Code lane, render-diff verified):
   - promote `ts()` into `book.typ` as a first-class trope helper (or
     `stanza(trope: true)`) and delete the local copies;
   - wrap the raw Sh'ma declaration, the back-matter opener header in
     `shirei-shabbat-FULL.typ`, and remaining raw display text in a `display(...)`
     helper (or an explicit `feed-block(...)` escape hatch);
   - populate the AR-3 `id:` on every `startprayer`/`submark`/`sectionopener`
     call — today **zero of the 52 marks carry one**, so the feed's stable unit
     ids do not otherwise exist.
   A **coverage check** (see the gate) makes silent omission structural rather
   than vigilance-based. Frontmatter and colophon are print-only by declared
   allowlist.

3. **A `typst query` pass over the instrumented document exports `feed.json`.**
   `typst query` returns matched metadata **values only — it does not expose
   element locations or pages** (verified on the vendored 0.13.1). Page numbers
   therefore ride *inside* each metadata value, baked at emit time, using the
   pattern `unit-folio` already uses in `book.typ`:

   ```typst
   // in book.typ
   #let feed-mark(v) = context [#metadata((
     ..v,
     folio: counter(page).get().first(),  // printed page number (post-reset)
     phys:  here().page(),                // physical PDF page (deep links)
   )) <ss-feed>]
   ```

   Verified sharp edges: (a) the label must attach to the metadata *inside* the
   `context` block — labeling the context expression itself serializes as a
   valueless `{"func":"context"}` stub; (b) content payloads serialize as a
   func-tree in which `styled` nodes **drop their styles**, so semantic emphasis
   (the gold lines) must be an **explicit helper field**, never inferred from
   styling; (c) instrumentation uses a **fresh `<ss-feed>` label** — never the
   rail's `<ss-unit>` (whose first-unit-wins query semantics in `book.typ` must
   be byte-identical before/after, so the printed book is provably untouched).

4. **`feed.json` is the canonical projection**, validated against a **JSON
   Schema**. Every non-print renderer consumes only the feed — never the raw
   `.typ` — so they cannot drift from print at build time.

5. **A consistency gate in `check.sh`**, run per volume in the existing
   `volumes.json` loop, immediately after each compile with identical `--input`
   flags and the already-refreshed Mi Shebeirach selector (the query is a second
   compile; determinism requires identical inputs). Checks, all fail-fast:
   1. `typst query … "<ss-feed>"` succeeds and parses.
   2. **Manifest bijection:** unit-bearing marks ↔ the manifest `units` registry,
      one each, in order (today: 48 units + 4 openers = 52 — assert exact).
   3. **IDs:** every mark carries a non-empty, unique AR-3 `id`.
   4. **Layer completeness:** ≥1 Hebrew-bearing block per unit; English/translit
      presence per a small declared per-unit policy table (chatimah-only /
      rubric-only units are declared, not inferred).
   5. **Pagination sanity:** every block `folio ≥ 1`; unit folios monotonically
      non-decreasing; max folio == `pdfinfo` page count minus front/back-matter
      allowance; every folio in range claimed by ≥1 anchor or allowlisted.
   6. **Verse pairing:** every `verse`-keyed English block matches a stanza key
      in its unit.
   7. **Coverage:** feed Hebrew character count within tolerance of the previous
      committed run (catches a raw block silently dropping out — the Sh'ma
      failure mode) — backed by a committed golden-feed fixture diffed in CI.
   8. **Licensing:** the gitignored licensed Mi Shebeirach text never enters a
      public feed (see Rights).
   9. **Schema:** local validation uses a stdlib-only structural checker (or a
      vendored single-file validator under `build/tools/`) to preserve
      `check.sh`'s zero-network invariant; CI additionally runs full JSON-Schema
      validation where the network is already sanctified.

6. **Per-surface fields, only when needed.** Where formats genuinely diverge is
   *content*, not layout (e.g. an overlay wanting terser English). Optional
   surface-scoped helper fields (e.g. `overlay-en:`), added on demand.

### `feed.json` — concrete shape (v1 sketch)

```jsonc
{
  "schemaVersion": 1,
  "volume": "shabbat-maariv",
  "title": { "en": "Shirei Shabbat", "he": "שִׁירֵי שַׁבָּת" },
  "printing": { "gitSha": "…", "pages": 72, "builtAt": "…" },   // cache/drift identity
  "license": { "spdx": "CC-BY-NC-SA-4.0", "attribution": "…" }, // travels with the text
  "sections": [ { "idx": 0, "en": "Welcoming Shabbat", "he": "קַבָּלַת שַׁבָּת",
                  "blurb": "…", "cue": "…", "epithet": "…", "folio": 1 } ],
  "units": [ {
    "id": "kabbalat.lcha-dodi@shabbat-maariv",   // AR-3 id, REQUIRED in feed
    "name": "L'cha Dodi", "he": "לְכָה דוֹדִי",
    "section": 0, "caption": "…", "folios": [12, 14],
    "blocks": [
      { "type": "stanza", "tr": "…", "he": "…", "bare": "…",
        "label": "Refrain", "verse": "refrain", "folio": 12, "phys": 18 },
      { "type": "rubric", "text": [ {"t": "(refrain)"} ], "folio": 12 },
      { "type": "stanza", "tr": "…", "he": "…", "label": "9 · Bo'i v'shalom",
        "verse": "9", "folio": 13,
        "marks": [ { "type": "ritual", "label": "some bow to greet Shabbat the bride" } ] },
      { "type": "english", "text": [ … ], "label": "9 · Bo'i v'shalom", "verse": "9",
        "footnote": [ {"t":"Shabbat as a bride…"}, {"em":"Shechinah"}, … ], "folio": 14 },
      { "type": "chatimah", "tr": "…", "he": "…", "gold": true, "folio": … },
      { "type": "seasonal", "occasion": "ten-days", "tr": "…", "he": "…", "en": "…" },
      { "type": "trope", "tr": "…", "he": "…", "gold": true }    // Ezra SIL + gold line
    ]
  } ],
  "pageIndex": { "12": [ {"unit":"kabbalat.lcha-dodi@shabbat-maariv","block":0} ], … }
}
```

Commitments forced by real content:
- **Section records** (not only units): the openers carry real prose — intro,
  **cue line**, epithet — needed by the section strip and, above all, the
  at-home davener.
- **`verse` pairing keys** on stanzas and their trailing English (L'cha Dodi and
  the Sh'ma print *all Hebrew, then all English*, joined only by human labels).
  The reader's interleaved view and the overlay's "current verse" both need a
  machine key, not a display string.
- **Rich text as a minimal span array** (`t` plain / `em` / `sc` / `gold`),
  converted from the query's func-tree by the extractor — never raw Typst trees.
- **`trope` distinct from `stanza`** (Ezra SIL / cantillation — the web font
  stack must know).
- **Footnotes anchored to their block, unnumbered** (print numbering resets per
  page and is meaningless when scrolling). `engn`/`engnl`/`note` all flatten to
  `footnote`.
- **`marks` fold into the following block** (`ritual()` is `place()`d and
  precedes its block in source; "attaches to next" is the rule).
- **`bare`** = nikud-stripped Hebrew shadow text, emitted now for v1.1 search.
- **Convergence is a first-class `gold` flag on any block** — including golds
  print applies by *in-place styling* rather than `#chatimah` (the Sh'ma's
  Exodus close, Vayechulu's final clause, the Festival Kiddush seal, per
  `CONVERGENCE-MAP.md` §4–5). Helper-metadata alone would miss these, and the
  screen's "we gather here" would silently vanish at some of its most important
  sites.
- **`seasonmark.target`**: replace the literal printed cross-reference
  (`concluding-body.typ:42` embeds "see p. 59" in prose — a latent print bug when
  pagination shifts) with a `target:` unit id, deriving the printed folio via
  `unit-folio`.

### Why not neutral-data (rejected)

Flipping the source of truth to JSON/YAML with Typst as a "dumb renderer" buys
nothing for the two stated goals (both already satisfied by A-formalized) while
costing a full migration and re-encoding all the print editorial decisions that
live naturally in Typst — and it would disrupt the in-progress Shacharit / Rosh
Hashanah work. Reconsider only if non-technical authoring becomes a goal — and
even then, generate `.typ` downward from the data.

## The reader experience

- **Navigation spine = units.** A **section strip** (four movements + rail-only
  Seasonal & Kiddush; current section a solid indigo tab, position shown as a
  fine progress tick — the fore-edge staircase flattened onto glass) that opens
  the **rail**: sections → units, each with its caption line. This is also the
  **latecomer's answer** to "where is everyone?"
- **Reflow & resize.** Long-scroll within a unit; size slider/pinch; everything
  reflows; **independent Hebrew size offset** (Hebrew reads smaller at equal
  point size, and older eyes are core users). **Never justify Hebrew.**
- **Layer control — interleaved.** Independent Hebrew / transliteration / English
  as three always-reachable thumb-zone pills (not buried in settings). Layers
  **interleave per stanza** via the feed's `verse` join, so English appears with
  its stanza (never as print's end-of-unit block), and toggling one layer off
  never orphans its partner. On iPad-width, translit | Hebrew sit side-by-side as
  in print (the most book-faithful rendering the web can achieve, essentially
  free). Choices persist.
- **Teaching layer = footnotes only.** Collapse to a light ° marker, expand
  inline beneath their block on tap (generous target, no modal).
- **Captions are wayfinding, not teaching** (decided 2026-07-10). In print the
  per-unit caption is *always visible* under the rail; on screen it renders
  always-visible in the sticky unit header — one italic line behind a short gold
  rule — with a single "hide captions" setting, **not** folded into the collapsed
  teaching layer.
- **Sanctuary mode = a real in-room mode.** Dark, dimmed theme; **holds the
  screen awake** (Screen Wake Lock, re-acquired on focus, iOS-PWA fallback — a
  companion that locks mid-Amidah has failed); **in-app dim slider** so an
  hour-awake screen isn't a bright rectangle in a twilight room; the calibrated
  light-gold functional token (dark GOLDD fails contrast on indigo, and dark is
  the *primary* in-room theme — the most-seen text treatment in the app).
- **First-run context chooser.** Two cards — "In the sanctuary" (dark, dim, wake
  lock, He+translit on / English off) or "At home" (bright, all layers, teaching
  more prominent) — one tap, changeable any time.
- **Page-number bridge (unobtrusive) — block-anchored.** The mapping is
  many-to-many (units span pages; compact openers share a page with their first
  unit), so the anchor is the **block**: each block carries baked `folio`; the
  build derives `pageIndex: folio → [(unit, block)…]`; each block renders with a
  stable DOM id. When a number is called, **press-and-hold the ambient marker** →
  a full-height dial (large numerals, unit name beside each page) → drag/release
  to land — two gestures, no keyboard, one-handed — scrolling to the first block
  of that folio and marking it with a brief gold tick; if a folio has no block
  start (a long `eng()` paragraph can span a page turn), fall back to the nearest
  previous anchor. The dial's other axis is **names** (leaders call "L'cha Dodi"
  as often as "page 16"). A **"back to where I was"** chip appears after any jump.
  Folio (printed, post-reset) and physical PDF page are distinct fields; the
  bridge speaks folio, PDF deep links use phys. Front matter is unnumbered and
  stays outside the dial.
- **Wayfinding translated, not copied.**
  - **Gold convergence line:** the flagged block renders in functional gold in
    every visible layer, closed by a thin full-width gold rule — a **static
    landmark, not an animation** (motionless for everyone; honors
    `prefers-reduced-motion`). The screen norm is "we gather here," not "then
    turn." A one-line coach mark explains the gold on first visit. **Kabbalat
    Shabbat carries no gold lines by ruling (2026-07-06)** — the design assumes
    long gold-free stretches and leans on the openers' cues there; the affordance
    must not look broken in their absence.
  - **Ritual marks: always visible, tap-to-deepen** (decided 2026-07-10,
    following the 2026-07-05 print ruling that the glyph + label *is* the content
    and is always shown). Render glyph + micro-label inline as quiet gold
    marginalia, always visible; tap *expands* the why/source, never *reveals* the
    label — an invitation you must tap to receive is not an invitation.
  - **Section strip:** as under "Navigation spine."
- **Offline PWA.** Installable; a service worker caches the whole volume +
  `feed.json` + subsetted Hebrew fonts; **scroll-position restore** on relaunch
  (phone locks, notification tapped — reopen exactly where the davener was).

## Visual identity

Same soul — gold/twilight palette, typographic voice, wayfinding vocabulary —
re-expressed for glass. Hebrew renders RTL with nikud **and cantillation**
(te'amim: the Sh'ma, V'shamru, Vayechulu, Kiddush) intact; transliteration and
English are first-class layers. Ship subsets of the book's **own vendored OFL
fonts** (David Libre + Ezra SIL) via `@font-face`; verify nikud/te'amim mark
positioning on iOS/Android early — a naive subsetter strips combining marks and
silently unpoints the book.

## Accessibility (new in v2)

A liturgy reader is a first-order accessibility surface: `lang="he"` / `dir="rtl"`
per Hebrew block (screen readers mispronounce catastrophically otherwise);
semantic headings per unit; focus management on page/unit jumps; WCAG AA contrast
for gold-on-parchment in *both* themes (see the dark-gold token); full
`prefers-reduced-motion` support; large-print path via the size controls.

## Framework, build & hosting

- **Framework:** Next.js (React), static export, PWA. Keep client JS minimal
  (mostly static content + light interactivity) so the offline reader stays fast
  on low-end phones on sanctuary wifi.
- **Build (reconciled with the multi-form PDF spec):** the feed is a *distribution
  form* alongside screen/letter. `build-pdfs.sh` gains a third per-volume step —
  `typst query` → `dist/<slug>-feed.json` (derived naming, same rule-style as
  `-print-letter.pdf`) — plus a `dist/feeds.json` index so the reader enumerates
  volumes without hardcoding. CI runs compile + query in one step with identical
  `--input` flags and the refreshed Mi Shebeirach selector, validates, then
  builds the Next static export from the feed. Node/npm enter CI pinned; a feed or
  schema failure fails the job.
- **Hosting:** GitHub Pages, alongside the existing landing page (mind the
  project-path `basePath` and service-worker scope). The Pages card gains a third
  affordance ("Read on your phone") next to the two download buttons; the release
  job attaches `feed.json` so overlay consumers can pin a printing. Zero backend,
  **zero tracking** — stated as a feature for this audience, and to foreclose
  later drift.

## Broadcast-ready data layer (built later)

`feed.json` is shaped so a future thin Vercel service can serve it to the live
production stack: **Bitfocus Companion** advances a `(unitId, blockIndex)` pointer
(overlays advance by verse/stanza — L'cha Dodi is one unit, nine verses, so
block/verse keys are what actually make the contract "designed now");
**Singular.live** overlay templates render that block's Hebrew/translit/English
onto the **vMix** stream, keyed to the same page numbers the room and at-home
readers see. Not built in v1; the reader stays static/offline.

## Rights & the Mi Shebeirach swap (new in v2)

`feed.json` republishes the entire book as machine-readable text — a materially
greater exposure than a page in a PDF. Consequences:
1. The public build must emit the **placeholder** Mi Shebeirach (guaranteed if the
   feed step always runs after `select-mi-shebeirach.sh` in a checkout without the
   gitignored local file — asserted in CI and in the gate's licensing check).
2. **Decided 2026-07-10:** *all* public feeds emit the placeholder only —
   including CRC's own deployment. The schema still reserves a per-unit
   `license: "restricted"` field so such a unit renders a dignified stub ("sung in
   the room; text under license"), and the gate fails the build if licensed text
   ever reaches a feed.
3. CC BY-NC-SA attribution travels in the feed's `license` block (overlay and API
   consumers never see the colophon page). The reader carries an **about screen**
   (the colophon's equivalent: attribution + "companion to the printed siddur,
   page numbers match").

## How a change propagates (the payoff)

- **Edit one line of liturgy:** change the one `.typ` file → CI rebuilds the PDF,
  the Letter imposition, `feed.json` (revalidated + golden-fixture-diffed), and
  the web reader. The consistency gate blocks a half-update.
- **Author a new service (e.g. Slichot):** follow `NEW-SERVICE-PLAYBOOK.md` — new
  content files + edition manifest + one `volumes.json` line. It appears in print,
  home-print, the web reader, and future overlays, automatically.

## Risks & the required spike

- **`typst query` page-location — RESOLVED by spike (2026-07-10, vendored
  0.13.1), pending our own re-confirmation as build task 1.** The CLI does *not*
  return element locations; the working mechanism is baking
  `counter(page).get().first()` (folio) + `here().page()` (physical) into the
  metadata value inside a `context` block, label on the interior metadata. The
  narrowed day-one spike: confirm the func-tree serialization of every rich field
  we emit (footnotes with `emph`; gold spans, whose styles are dropped and must
  become explicit fields) and lock the extractor's tree→span conversion.
- **Content-instrumentation wave is real work, not zero-touch** — priced in the
  ledger and Architecture item 2. Declared as a Code-lane, string-identical
  refactor so it doesn't read as scope creep on implementation day two.
- **Offline / cache-layer drift.** Build-time drift is gated; but the service
  worker's job is serving stale content, so after a reprint a cached reader shows
  old pagination while the leader calls new numbers. Mitigations: the feed's
  `printing` block (git SHA + page count) is the cache key; content-hashed asset
  URLs; a non-blocking "updated for the new printing" toast; the bridge can show
  which printing it matches. Also named: iOS PWA storage eviction on the risky
  Friday-to-Friday cadence (test it); first-load weight (Hebrew fonts) on
  sanctuary wifi.
- **Failure UX.** If `feed.json` fails to load with no cache (first visit, dead
  wifi), show a static "use the book — the pages match" fallback.
- **Feed regression.** A committed golden-feed fixture diffed in CI is the
  propagation story's real safety net — and it makes liturgy edits reviewable *as
  feed diffs* in PRs.

## v1 scope (expanded in v2)

**In:** Friday-night volume; unit navigation (section strip + rail with captions);
reflow/resize with independent Hebrew size offset; stanza-interleaved
He/translit/English toggles; on-tap footnotes; always-visible captions and ritual
marks; light/dark sanctuary theme with wake lock and in-app dim; first-run context
chooser; offline PWA with scroll-position restore; page-number bridge (ambient
marker + press-and-hold page/unit dial + "back to where I was"); a one-screen
"how to use" (the front-matter's job retold for glass, incl. the CC BY-NC-SA
attribution and a gentle Do-Not-Disturb "sanctuary courtesy" line); the
metadata-emit + instrumentation wave, `feed.json` (with `bare` search field), its
JSON Schema, and the `check.sh` consistency + licensing gates; edition-aware
structure for later volumes.

**Out (deliberate):** search (→ v1.1, groundwork emitted now); live-follow in the
reader; the broadcast service itself (data contract only); audio/melodies;
accounts/sync; auto-inserted seasonal content (v1 shows the Seasonal & Kiddush
section in the rail; auto-insertion by occasion is later).

## Repo fit & two-surface notes

- New surface: a web reader beside the print pipeline. Content *text* unchanged;
  `book.typ` gains additive `<ss-feed>` emission and a promoted `ts()`/`display()`
  helper; content files gain AR-3 ids and raw-block wrapping (string-identical);
  `check.sh` gains the validation + licensing gate; `build-pdfs.sh`/CI gain feed
  emit + reader build.
- All implementation edits are in the **Code** lane (`build/**`, `.github/**`, a
  new web app dir, root/`docs` docs).
- This spec does not ship to the public repo (process/planning docs are excluded
  from the curated sync).

## Rulings (decided 2026-07-10, Daniel)

1. **Ritual marks:** always visible; tap-to-deepen, not tap-to-reveal (follows the
   2026-07-05 print ruling).
2. **Captions:** always-visible wayfinding in the unit header.
3. **Licensed Mi Shebeirach:** placeholder-only in *all* public feeds (CRC's own
   included); `license:"restricted"` stub mechanism + gate enforcement retained.

## Next step

On Daniel's approval (and the three rulings), proceed to the writing-plans skill
to produce a phased implementation plan, whose **phase 1** is: (a) re-confirm the
`typst query` serialization mechanism and lock the extractor mapping, and (b) the
content-instrumentation + ID-population wave — the prerequisites everything else
rests on.

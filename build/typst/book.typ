// ============================================================================
// Shirei Shabbat · Songs of Shabbat — PRODUCTION book template
// 7x10 trim, full color. Margin system v2 merged from design-lab/book-v2.typ
// on 2026-07-05 (Daniel blessed the .typ content files as canonical and
// approved the merge — 03_MARGIN_SYSTEM_PLAN.md Phase 2 complete).
// design-lab/book-v2.typ remains as a dated archive copy of this file.
//
// Revisions merged 2026-07-05 (Daniel's decisions):
//   · COLLAPSED-STEP 0.42in → 0.5in.
//   · GLYPH PIVOT: chor() rise/sit/bow/sung/leader + first-occurrence
//     counters DELETED. Replaced by ritual(label): one uniform quiet gold
//     mark (open circle over a stem — a person, standing) in the gutter at
//     the exact line, with a 4–8 word micro-label ALWAYS shown beneath it
//     in ~5.5pt italic gray. The label is the content.
//   · submark(name): advances the rail's current unit mid-prayer WITHOUT
//     rendering a unit header (Mi Chamocha inside Emet v'Emunah, V'ahavta &
//     Tzitzit inside The Sh'ma).
//   · sectionopener keeps the optional cue: param (default none) — existing
//     production calls compile unchanged.
//
// New in v2 (locked decisions, 2026-07-05 — liturgy-map/DECISIONS-LOG.md):
//   · Accordion rail: 0.98in flush to the trimmed edge inside the 1.25in outer
//     margin; indigo (TWID) section tab with parchment small-caps; expanded
//     unit list with the current unit marked in gold; italic "what's happening
//     now" caption below the accordion.
//   · Fore-edge bleed tab: the tab rect overruns the trimmed edge by BLEEDW.
//     NOTE ON BLEED: the page is set at 7x10 TRIM size, so the overrun is
//     clipped at the PDF media box — ink reaches exactly the trim edge, which
//     is correct for review renders. Final bleed handling may move to a
//     7.25x10.25 media box (page 0.125in larger each side + trim marks) once
//     the vendor confirms (Phase 0.1). Toggle with BLEED below.
//   · Automatic unit tracking: startprayer() resolves the current unit from
//     the UNITS registry (see unit-lookup) and updates curunit + caption —
//     always BEFORE its own pagebreak (state-before-pagebreak rule,
//     design-lab/README.md). The rail itself reads page-anchored <ss-unit>
//     marks (see the note above the states) so it never lags a page.
//   · Ritual-mark API: ritual(label) in the ~0.27in gutter between text
//     block and rail; the micro-label always renders (no first-occurrence
//     logic — the label IS the cue).
//   · chatimah(tr, he): the convergence line in dark gold, both columns.
//     No per-page corner cue (the lab's turncue is dropped — question e).
//   · sectionopener(..., cue: [...]): optional one-line gold-line-norm
//     sentence under the blurb.
// Everything else (hb, hbt, eyebrow, rubric, stanza, eng, note, engn,
// seasonal, seasonmark, footnotes, footer/numbering) is behavior-identical
// to the pre-merge book.typ.
// ============================================================================

// ---------------- palette (two colors: indigo + gold on parchment) ----------
#let INK=rgb("#1b1b24"); #let TWI=rgb("#2c3566"); #let TWID=rgb("#222a54")
#let GOLD=rgb("#bd8a2e"); #let GOLDD=rgb("#6f4f0f")   // GOLDD: dark gold, chatimah (R-0803-244 / P2-PRINT-MZ-505: 8a6416 measured 5.02:1 on PARCH vs 12.87:1 for TWID body Hebrew; 6f4f0f = 7.02:1, same hue, adds a black component to a 3-ink build, changes no metric and repaginates nothing)
#let PARCH=rgb("#fbf7ef"); #let MUT=rgb("#59564f"); #let FAINT=rgb("#7a7263")   // R-0803-246 / P2-ACCESS-MZ-502: MUT 6d6a63 = 5.05:1 nominal, which every class at or below 8pt loses 23-47% of once rendered; 59564f = 7.04:1 buys the AA floor back for rail, folios, footnotes and captions at zero page cost. FAINT 8a8171 = 3.60:1 -> 7a7263 = 4.55:1.

// ---------------- opt-in draft build-stamp (off by default) ------------------
// The published edition and check.sh (no flags) print nothing extra. Enable with:
//   --input draft=true --input "btime=2026-07-09 13:40" --input "bsha=abc1234"
// Compose the mid-dot in Typst; keep exotic glyphs out of the shell (see the
// brief's stamp mechanism). btime/bsha are plain ASCII passed from the caller.
#let DRAFT = sys.inputs.at("draft", default:"false")
#let BTIME = sys.inputs.at("btime", default:none)
#let BSHA  = sys.inputs.at("bsha",  default:none)
// PB-1 / R-0803-150..152: bleed is a per-COMPILE opt-in, not a per-volume token, so
// one entry file yields both distribution forms — `screen` (no input, 7x10 trim,
// byte-identical to today) and `press` (--input bleed=1, 7.25x10.25 + stamped boxes).
#let BLEEDON = sys.inputs.at("bleed", default:"0") == "1"

// ---------------- geometry (locked 2026-07-05) ------------------------------
#let MARGIN-OUT=1.25in       // outer margin (question a: back to 1.25in)
#let RAILW=0.98in            // rail block, flush to the trimmed edge
#let GUT=MARGIN-OUT - RAILW  // ≈0.27in glyph gutter between text block and rail
#let RAILPAD=0.16in          // breathing room between rail text and trimmed edge
#let COLLAPSED-STEP=0.5in    // fixed slot height of a collapsed section line.
                             // NAMED CONSTANT — 0.42in→0.5in per Daniel, 2026-07-05.
#let BLEED=true              // fore-edge bleed tab on/off (vendor fallback: false
                             // + small inset tweak, see Phase 0.1)
#let BLEEDW=0.125in          // bleed allowance beyond the trimmed edge
#let RAIL-DY=0.82in          // rail drop from the top trimmed edge
#let PAGEH=10in              // trim height — the rail's hard bottom limit
#let RAILBOT=0.16in          // keep-out between the rail's deepest ink and the bottom trim

// ---------------- edition data (AR-1, ARCH W2 2026-07-09) --------------------
// The volume-specific data — UNITS registry, ALIASES, CAPTIONS, wordmark, title,
// opener-count — used to live here as module globals. It now lives in a per-
// volume manifest (build/typst/editions/<volume>.typ) passed to book() via
// `#show: book.with(edition: EDITION)`. book() stores it in the `ss-edition`
// state (see below); unit-lookup, the rail, submark, startprayer, sectionopener,
// and the footer read it through that state. book.typ stores no volume of its
// own. See editions/shabbat-maariv.typ for the evening book's manifest.

// ---------------- state ------------------------------------------------------
// Same keys as the pre-merge book.typ ("cursec", "started") so nothing else
// has to change. curunit: index into the current section's unit list; -1 = no
// unit marked.
//
// HOW THE RAIL FINDS THE CURRENT UNIT — two mechanisms, on purpose:
//   · states (below) are updated by sectionopener/startprayer BEFORE any
//     pagebreak they emit (state-before-pagebreak rule) — they serve the
//     footer and anything that reads state in flow;
//   · the rail itself does NOT read curunit state at page start (that lags
//     one page whenever a unit header lands at a page top via natural block
//     migration or a content-file pagebreak). Instead, startprayer and
//     sectionopener drop an invisible <ss-unit> metadata mark AFTER their
//     pagebreak, and the rail queries for the last mark on-or-before the
//     current page — so the marked unit is always one that is actually
//     visible on (or before) this page, never one page stale.
#let cursec=state("cursec",0)
#let curunit=state("curunit",-1)
#let caption=state("caption","")
#let started=state("started",false)
// R-0803-... / V4+V5: back matter carries no rail. `started` cannot do this job --
// it also gates the folio, and the colophon keeps its folio. Set once, never unset.
#let railoff=state("railoff",false)
// R-0803-458(1) (Daniel, 2026-08-18) — A TITLE LEAF CARRIES NO RAIL. Reverses R-0803-180
// and DECISIONS-LOG s10 ("openers carry the rail (full accordion + current unit marked)").
// A section opener set in the title-page idiom IS a title page, and this book's volume
// title page has never carried a sidebar; printing the accordion beside a bare lockup made
// the leaf read as a body page with the body missing.
//
// WHY A SECOND STATE AND NOT `railoff`, AND NOT A QUERY. `railoff` is set-once by design
// (the colophon; "Set once, never unset"), so it cannot be scoped to one leaf. A
// page-anchored metadata mark queried from the page background — the unit-mark idiom — was
// tried first and made the EVENING volume's layout non-convergent ("layout did not
// converge within 5 attempts"): the background reads the query, the query's result changes
// what the page holds, and the loop never settles. A plain state read at page start has no
// such feedback, so this is the mechanism, updated under the repo's own
// state-before-pagebreak rule: true before the leaf's opening break, false before its
// closing break, so the leaf's page-start reads true and the next page's reads false.
#let railbare=state("railbare",false)
// AR-1 (ARCH W2): the active edition manifest, set once by book() at body start
// and read by unit-lookup / rail / submark / startprayer / sectionopener / footer
// via context. Constant for the whole document, so reading it is layout-stable.
#let ss-edition=state("ss-edition", none)
// Page-counter reset, extracted so the entry file owns "pagination starts here"
// (AR-1). Called once, at the first numbered page (Kabbalat Shabbat).
#let start-pagination()=counter(page).update(1)
// invisible page-anchored mark the rail queries for; value is a dict
// (sec: int|none, unit: int, cap: str)
#let unit-mark(v)=[#metadata(v) <ss-unit>]
// Feed emission (web reader). Distinct <ss-feed> label — never <ss-unit>.
// Page numbers bake into the value (typst query returns no locations on 0.13.1).
// Invisible: emits only metadata, so placement is layout-inert (like unit-mark).
#let feed-mark(v) = context [#metadata((
  ..v,
  folio: counter(page).get().first(),
  phys:  here().page(),
)) <ss-feed>]
// print-only cross-reference anchor: an invisible mark folio-of() can target a
// specific block by key. Distinct <ss-xref> label — NOT <ss-feed>/<ss-unit>, so
// the web feed and the rail are both untouched. Layout-inert (metadata only).
// R-0803-252.3b (C1, 2026-08-15): the anchor now bakes in its own folio/phys,
// exactly as feed-mark does and for the same reason — typst query returns no
// locations on 0.13.1, so an anchor that carries only its key can be found but
// not MEASURED. xref_gate.py had to fall back to scraping the rendered page for
// the pointer's own prose and reading the digits after it, which cannot work
// when that prose is Typst markup (#emph[...], #context nm()). With the folio in
// the value the gate reads the anchor the same way it reads <ss-feed>. Metadata
// only, so the printed page is byte-identical.
#let xref-anchor(key) = context [#metadata((
  key:   key,
  folio: counter(page).get().first(),
  phys:  here().page(),
)) <ss-xref>]
// P1 (v1.1): folio of a unit's first page, by (sec, unit). Reads the same
// page-anchored <ss-unit> marks the rail uses (startprayer + submark drop one
// per unit). Returns the logical page number — which equals the printed folio,
// since the page counter resets at Kabbalat Shabbat. The opener precedes its
// units, so this is a forward reference; Typst resolves it in its fixed-point
// layout passes. MUST be called inside #context. Returns none if no mark yet.
#let unit-folio(sec, unit)={
  let ms=query(<ss-unit>).filter(m => m.value.sec==sec and m.value.unit==unit)
  if ms.len()>0 { counter(page).at(ms.first().location()).first() } else { none }
}

// ---------------- small helpers (identical to pre-merge book.typ) -------------
#let hb(s, size: 14.5pt, weight: "regular", fill: TWID)=text(font:"David Libre", lang:"he", dir:rtl, fill:fill, size:size, weight:weight)[#s]
#let hbt(s, size: 14.5pt, fill: TWID)=text(font:"Ezra SIL", lang:"he", dir:rtl, fill:fill, size:size)[#s]  // cantillated Hebrew (14.5pt: optical match to David Libre body Hebrew — Daniel, 2026-07-06)
// R-0803-243.3, heading-orphan half: an eyebrow is a heading, and a heading may not set alone
// at the foot of a page with its paragraph on the far side of the leaf. sticky:true binds it
// to whatever follows. All 31 uses are standalone lines, and neither par.spacing nor
// block.spacing is set anywhere in this template, so both default to 1.2em and the gap above
// an eyebrow is the same gap it always was.
#let eyebrow(s)=block(sticky:true, breakable:false, text(size:7.5pt, tracking:2pt, fill:GOLDD, weight:"bold")[#upper(s)])
#let eyebrowsm(s)=text(size:7pt, tracking:1.5pt, fill:GOLDD, weight:"bold")[#upper(s)]
// R-0803-325 (Daniel, 2026-08-15): the SUNG cue gets its OWN slot. `label:` is a CITATION
// slot — "The Song at the Sea", "Ex 15:1", "Refrain", "1"…"13", "א–ד" — and on fourteen of
// the thirty elements the ruling names it is already occupied by exactly the thing a reader
// needs. Writing "Sung" into it would delete a citation to print a performance cue. The two
// are orthogonal — what this text IS, and whether the room sings it — so `cue:` prints
// ALONGSIDE the citation, never instead of it. It is deliberately not called `sung:`: that
// name is taken by R-0803-273's weight-500 Hebrew.
// Content, not string, concatenation — a label may be an acrostic in Hebrew, not text.
// R-0803-448(5) (Daniel, 2026-08-17): the gold small-caps label register carries
// ROOM-PARTS ONLY — "All", "Leader", "All respond", "Congregation (quietly, bowing)",
// "Recited". A label that states a CONDITION ("Ten Days of Awe", "the first night",
// "name the festival") is not the room's part: it is the calendar's, and it now renders
// in the conditional register's ink instead of the gold that means "this is yours to do".
// `cond: true` recolours to MUT at the eyebrow's own metrics — 7pt / 1.5pt tracking,
// unchanged — so no line moves and the `label` slot in the feed is untouched.
#let eyebrowcond(s)=text(size:7pt, tracking:1.5pt, fill:MUT, weight:"bold")[#upper(s)]
#let eyebrowcue(label, cue, cond: false)={
  let _eb = if cond { eyebrowcond } else { eyebrowsm }
  if label != none and cue != none { _eb([#label · #cue]) }
  else if cue != none { _eb(cue) }
  else { _eb(label) }
}
// citation eyebrow (P2-TYPO-MZ-513 / R-0803-255 §6-79, MINIMAL as marked): a scripture
// reference is not an instruction to the room. Same metrics, recessive ink and regular
// weight, so the gold caps stay reserved for things the reader is asked to DO. Additive:
// no existing call site changes in this wave, so output is byte-identical.

// ---------------- section -> service (VOLUME-ARCH-1b; R-0803-402) -------------
// Map every section INDEX to its service index. Defined here, above unit-lookup,
// because the resolver now consults it (Typst closures capture the scope at their
// definition point, so a helper used by unit-lookup must precede it).
//
// R-0803-402 (Daniel, 2026-08-16 — "fix the rail problem. Get rid of the words."):
// this used to answer the question BY NAME — walk `services`, return the first one
// whose `sections` list contains the section's display name. That is exactly the
// mechanism that forced the "Ma'ariv · " prefixes: the moment two services in one
// volume carry a section of the SAME display name, a name lookup can only ever
// return the first, so the machzor's morning "Sh'ma & Its Blessings" would have
// been told it belongs to Ma'ariv — and with it the rail's service label, the
// accordion's scope, the fore-edge staircase and the opener's sibling grid.
//
// It is now POSITIONAL, which makes that misroute impossible rather than merely
// unlikely. `services` is an ordered list of ordered section lists, and the
// registry is in document order (each services-bearing manifest already requires
// this of itself — see shirei-tshuvah.typ's own note), so consuming the registry
// with a forward cursor pairs the k-th occurrence of a repeated name with the
// k-th service that claims it. Duplicate display names are then not merely
// tolerated, they are unambiguous: identity comes from position, not from prose.
//
// Tolerances kept deliberately: a name the forward cursor cannot reach falls back
// to a global search (so a manifest that lists a service's sections out of
// document order still resolves exactly as it does today, and only ORDERED
// duplicates need the cursor); a section no service claims stays `none`, which
// the rail already reads as "render the whole volume"; and no `services` layer at
// all returns none for every section, so both single-service volumes are
// untouched by construction. Only a services layer naming a section the registry
// does not contain fails, loudly, at compile — that was a silent none before.
#let service-map(ed) = {
  let svcs = ed.at("services", default: none)
  if svcs == none { none } else {
    let n = ed.units.len()
    let names = ed.units.map(s => s.name.replace("\u{2019}", "'"))
    let out = (none,) * n
    let cur = 0
    for (si, sv) in svcs.enumerate() {
      for want in sv.sections {
        let w = want.replace("\u{2019}", "'")
        let found = none
        // forward from the cursor: the k-th occurrence for the k-th claimant
        let k = cur
        while k < n and found == none {
          if names.at(k) == w and out.at(k) == none { found = k }
          k += 1
        }
        // out-of-document-order manifests keep working: search from the top for
        // any still-unclaimed section of that name
        if found == none {
          let k2 = 0
          while k2 < n and found == none {
            if names.at(k2) == w and out.at(k2) == none { found = k2 }
            k2 += 1
          }
        }
        assert(found != none, message: "edition manifest: service '" + sv.name
          + "' lists section '" + want + "', which the units registry does not "
          + "contain (or which another service already claimed)")
        out.at(found) = si
        cur = found + 1
      }
    }
    out
  }
}
#let service-of(ed, secidx) = {
  let m = service-map(ed)
  if m == none { none } else { m.at(secidx) }
}

// ---------------- unit lookup -------------------------------------------------
// Resolve a startprayer() English title to (sec, unit, name) in UNITS.
// Strategy: take the stem (text before "·"), lowercase, normalize curly
// apostrophes; run it through ALIASES; then case-insensitive prefix match
// in either direction against unit names. `unit:` overrides the stem.
#let unit-lookup(ed, en, unit: none, sec: none, svc: none)={
  let stem = lower(if unit != none { unit } else { en.split("·").at(0) })
    .trim().replace("\u{2019}", "'")
  if stem in ed.aliases { stem = lower(ed.aliases.at(stem)).replace("\u{2019}", "'") }
  let hit = none
  // `svc:` (R-0803-402) — the SERVICE the caller is printing in, as a service index
  // (startprayer/submark derive it from cursec, the section the document is actually
  // inside; see the note there). It is the whole answer to "two services, one display
  // name": with a service in hand, a `sec:` reference can be resolved inside the
  // caller's own service and never reaches another service's section of the same
  // name. `none` means "no service scope known" — every single-service volume, and
  // every direct caller that does not pass it — and then every pass below behaves
  // exactly as it did before this ruling.
  let insvc = (i) => svc == none or service-of(ed, i) == svc
  // Pass 0 (RH-ARCH-1, 2026-07-21; service-scoped by R-0803-402) — section-scoped
  // EXACT match. When the caller names its section (startprayer/submark pass `sec:`),
  // an exact unit-name match WITHIN the section of that name wins first — so a name
  // reused across services (the machzor's Ma'ariv / morning / Mincha) resolves to the
  // section the reader is actually in, not merely the first in reading order.
  //
  // The `insvc` filter is what makes the SECTION name reusable too. Without it this
  // pass takes the first section of that name in reading order, which is why every
  // machzor Ma'ariv section had to be spelled "Ma'ariv · …": drop the prefix and the
  // morning's Bar'chu, Sh'ma, Mi Chamocha, Aleinu, Mourner's Kaddish, Birkat Kohanim
  // and Adon Olam would all have resolved into the evening's sections (the collision
  // Cowork's rename table traced as HIGH-1/HIGH-2). With it, the evening's section and
  // the morning's section of the same name are different candidates and only the
  // caller's own service can win.
  //
  // Volumes whose unit names are unique per section (Shabbat, Shacharit) resolve to
  // the identical unit either way, so their output is byte-unchanged; ANY miss here
  // falls through to the passes below.
  if sec != none {
    let want = lower(sec).trim().replace("\u{2019}", "'")
    for (i, s) in ed.units.enumerate() {
      if lower(s.name).trim().replace("\u{2019}", "'") == want and insvc(i) {
        for (j, u) in s.units.enumerate() {
          let k = lower(u).replace("\u{2019}", "'")
          if k == stem { hit = (sec: i, unit: j, name: u); break }
        }
      }
      if hit != none { break }
    }
  }
  // Pass 0b (R-0803-402) — still inside the caller's service, but no longer inside a
  // named section: an exact unit-name match anywhere in this service. This is the pass
  // that makes a cross-service misroute IMPOSSIBLE rather than merely avoided. Pass 0
  // handles a well-formed `sec:`; a call whose `sec:` is absent, stale or misspelled
  // used to fall straight into the GLOBAL passes below, where the first volume-wide
  // match wins — and in a five-service volume that is a coin flip between services.
  // Now the caller's own service is exhausted first, and the global passes remain as
  // the last resort they always were. Skipped entirely when svc is none, so every
  // single-service volume is byte-identical here by construction.
  if hit == none and svc != none {
    for (i, s) in ed.units.enumerate() {
      if insvc(i) {
        for (j, u) in s.units.enumerate() {
          let k = lower(u).replace("\u{2019}", "'")
          if k == stem { hit = (sec: i, unit: j, name: u); break }
        }
      }
      if hit != none { break }
    }
  }
  // Pass 1 — exact match wins over any prefix match, so a shorter earlier unit
  // name that is a prefix of a longer later one (e.g. Awakening "Hodu" vs.
  // P'sukei "Hodu — David's Song") cannot shadow the intended unit.
  if hit == none {
  for (i, s) in ed.units.enumerate() {
    for (j, u) in s.units.enumerate() {
      let k = lower(u).replace("\u{2019}", "'")
      if k == stem { hit = (sec: i, unit: j, name: u); break }
    }
    if hit != none { break }
  }
  }
  // Pass 2s (R-0803-402) — the same bidirectional prefix fallback as Pass 2, but
  // inside the caller's service first, for the same reason Pass 0b exists: a prefix
  // match is the weakest evidence in this resolver, and the weakest evidence is
  // exactly where a volume-wide search is most likely to land in the wrong service.
  // Skipped when svc is none.
  if hit == none and svc != none {
    for (i, s) in ed.units.enumerate() {
      if insvc(i) {
        for (j, u) in s.units.enumerate() {
          let k = lower(u).replace("\u{2019}", "'")
          if k.starts-with(stem) or stem.starts-with(k) {
            hit = (sec: i, unit: j, name: u)
            break
          }
        }
      }
      if hit != none { break }
    }
  }
  // Pass 2 — fall back to bidirectional prefix match (original behavior).
  if hit == none {
    for (i, s) in ed.units.enumerate() {
      for (j, u) in s.units.enumerate() {
        let k = lower(u).replace("\u{2019}", "'")
        if k.starts-with(stem) or stem.starts-with(k) {
          hit = (sec: i, unit: j, name: u)
          break
        }
      }
      if hit != none { break }
    }
  }
  hit
}

// VOLUME-ARCH-1 (2026-07-14, DECISIONS-LOG): resolve a per-unit manifest value
// (a caption, a spread flag) by the AR-3 stable id FIRST, then fall back to the
// resolved unit NAME. The id is unique across services (`<section>.<unit>@<occasion>-
// <service>`), so a combined multi-service volume's repeated units — two Bar'chus,
// three Hayom Harat Olam — can carry distinct values keyed by id. Current manifests
// are name-keyed and declare NO id keys, so `id in dict` is false and this falls
// straight through to the former `dict.at(name, default: fb)` — byte-identical. The
// name fallback is precisely what keeps a single-service volume that omits ids
// unchanged (VOLUME-ARCH-1a, schema-first / prove byte-identity). This is the
// collision half of Option C; the rail/opener service-scoping lands in Wave 2b with
// the first services-bearing manifest (where it can be exercised and re-proven).
#let ed-lookup(dict, id, name, fallback) = {
  if id != none and (id in dict) { dict.at(id) } else { dict.at(name, default: fallback) }
}

// VOLUME-ARCH-1 Wave 2b: `service-of` (section index -> service index, if the
// edition declares the optional `services` layer — VOLUME-ARCH-1b) now lives
// ABOVE unit-lookup, because the resolver consults it. R-0803-402 replaced its
// name lookup with a positional one; the reasoning is at its definition.

// R-0803-374 (Daniel) / P2-USE-MZ-521 gave the rail its per-service scope and EXEMPTED
// single-section services: a service whose only section is its own showed the reader a rail
// with ONE entry on it — in the machzor that is Mincha, Havdalah and Tashlich — so where the
// scope collapsed to a single section the rail fell back to the whole volume, which is what
// it did before the services layer existed.
//
// R-0803-406 (Daniel, 2026-08-17, on the measured rail study — "Yes, probe D") WITHDRAWS
// that exemption, deliberately. The fallback was the root of the overflow class: mid-Mincha
// the fourteen other sections are noise, and the 504pt of staircase slots they cost pushed
// the assembled rail past the bottom trim on 39 pages (worst: 250pt PAST the trim at folio
// 248), where the tier ladder shrank the unit list and the caption still lost words. A
// single-section service now scopes its rail to ITSELF — its own section, its own units, no
// whole-volume staircase. Measured (probe D, fresh tree, full gate): the overflow closes on
// all 39 pages (Mincha 33, Havdalah 4, Tashlich 2) with 268-529pt of residual headroom, every
// page back at ladder tier 0, and no page count moves in any volume. The ruled cost, named:
// on those three services the rail shows their own service alone. No other volume declares a
// services layer, so this branch cannot fire there.
// Used by the accordion and the fore-edge tab, which must agree.
#let rail-seclist(ed, sec) = {
  let svcs = ed.at("services", default: none)
  if svcs == none { range(ed.units.len()) } else {
    let cur = service-of(ed, sec)
    range(ed.units.len()).filter(i => service-of(ed, i) == cur)
  }
}

// resolve a cross-reference target to its printed folio. target is either an
// <ss-xref> key (block-level) or a unit's AR-3 id (unit-level). MUST be used in
// content (it is context-wrapped). Forward references resolve in Typst's layout
// passes (like unit-folio). Returns the printed folio number, or "?" if unresolved.
//
// XREF-1 (2026-08-02, R-0802-5): the fallback used to be a bare "?" and nothing
// else — so a shipped volume could promise a page it did not have and no gate
// could see it. The Shabbat-morning siddur printed "see p. ?" five times before
// anyone noticed, and two of those pages had been READ during an earlier wave: a
// lone ? inside a seasonmark reads as punctuation. The fallback now also drops an
// invisible <ss-xref-missing> mark naming the target it could not resolve, and
// tools/xref_scan.py queries it. Layout-inert, exactly like feed-mark: metadata
// only, page numbers baked into the value (typst query returns no locations on
// 0.13.1). The "?" comes FIRST and the mark carries no surrounding whitespace, so
// the printed page is byte-identical to the old fallback.
#let folio-of(target) = context {
  let x = query(<ss-xref>).filter(m => m.value.key == target)
  if x.len() > 0 {
    [#counter(page).at(x.first().location()).first()]
  } else {
    let u = query(<ss-unit>).filter(m => m.value.at("id", default: none) == target)
    if u.len() > 0 { [#counter(page).at(u.first().location()).first()] } else {
      [?#metadata((
        target: target,
        folio: counter(page).get().first(),
        phys:  here().page(),
      ))<ss-xref-missing>]
    }
  }
}

// ---------------- accordion rail (replaces railbox) ---------------------------
// Collapsed sections in fixed COLLAPSED-STEP slots (keeps the fore-edge
// staircase honest); current section as the indigo bleed tab + expanded unit
// list; caption below. Rendered from the page background, flush to the
// trimmed edge.
#let rail = context {
  let ed=ss-edition.get()
  // last <ss-unit> mark on or before this page (see note above the states)
  let pg=here().page()
  let ms=query(<ss-unit>).filter(m => m.location().page() <= pg)
  let sec=0
  for m in ms { if m.value.sec != none { sec=m.value.sec } }
  // R1 (2026-07-07): first-unit-wins. Prefer the FIRST unit-bearing mark that
  // starts ON this page, so a unit sharing a page with a later one still gets a
  // rail-current page (fixes The Sh'ma f22, Emet v'Emunah f24). Else carry the
  // last unit-bearing mark from earlier in the same section. Guarded by sec so
  // the chosen unit always belongs to the section the tab is showing.
  let unit=(-1); let cap=""
  let here-units=ms.filter(m => m.location().page()==pg and m.value.unit != -1 and m.value.sec==sec)
  let prior-units=ms.filter(m => m.value.unit != -1 and m.value.sec==sec)
  if here-units.len() > 0 {
    unit=here-units.first().value.unit; cap=here-units.first().value.cap
  } else if prior-units.len() > 0 {
    unit=prior-units.last().value.unit; cap=prior-units.last().value.cap
  }
  let outer-right=calc.even(here().page())
  let bw = if BLEED { BLEEDW } else { 0pt }
  let entry(i, us: 4.6pt)={
    let s=ed.units.at(i)
    if i==sec {
      // --- bleed tab: the rect overruns the trimmed edge by bw (clipped at
      //     the 7x10 media box for now — see BLEED note in the header) ---
      block(width:RAILW, spacing:0pt,
        move(dx: if outer-right {bw} else {-bw},
          align(if outer-right {right} else {left},
          rect(fill:TWID, width:RAILW + bw, inset:(y:4.5pt,
              left: if outer-right {7pt} else {RAILPAD + bw},
              right: if outer-right {RAILPAD + bw} else {7pt}),
            align(if outer-right {left} else {right},
              text(size:7.2pt, weight:"bold", fill:PARCH, tracking:0.6pt)[#upper(s.name)])))))
      v(6pt)
      // --- expanded unit list, current unit marked with the gold bar ---
      block(width:RAILW, inset:(
          left: if outer-right {7pt} else {RAILPAD},
          right: if outer-right {RAILPAD} else {7pt}),
        align(if outer-right {left} else {right},
          stack(spacing:us,
            ..s.units.enumerate().map(((j,u))=>{
              if j==unit {
                box(grid(columns:2, column-gutter:4pt, align:horizon,
                  if outer-right { rect(fill:GOLD, width:2.2pt, height:0.95em) } else { text(size:7pt, weight:"bold", fill:TWID)[#u] },
                  if outer-right { text(size:7pt, weight:"bold", fill:TWID)[#u] } else { rect(fill:GOLD, width:2.2pt, height:0.95em) }))
              } else { text(size:7.5pt, fill:MUT)[#u] }
            }))))
      v(9pt)
    } else {
      // --- collapsed line, fixed slot height ---
      // R-0803-375 (Daniel) / P2-SHATZ-EV-511: an edition may hang a live folio off a
      // collapsed rail entry, for a section a reader HUNTS for rather than arrives at.
      // The evening's Kiddush runs fifty times a year and sits behind three items used
      // four times a year; rather than reorder the back matter (declined), the rail says
      // where it is, from every page of the service. `rail-folio` maps a section name to
      // the AR-3 unit id whose folio to print; absent the key nothing renders and the
      // line is byte-identical, so every other section and volume is untouched. The slot
      // height is fixed, so this cannot move a page.
      box(height:COLLAPSED-STEP, width:RAILW,
        align(if outer-right {left+top} else {right+top},
          block(inset:(
              left: if outer-right {7pt} else {RAILPAD},
              right: if outer-right {RAILPAD} else {7pt}),
            text(size:6.8pt, fill:MUT, tracking:0.6pt)[#upper(s.name)#{
              let rf = ed.at("rail-folio", default: (:))
              if s.name in rf { [ #folio-of(rf.at(s.name))] }
            }])))
    }
  }
  // VOLUME-ARCH-1 Wave 2b (2026-07-14): if the edition declares a `services` layer,
  // scope the accordion to the CURRENT service's sections and name the service atop
  // the rail (SPREAD-11 fixed service word). No `services` layer → iterate every
  // section, exactly as before — a strict no-op, so single-service volumes stay
  // byte-identical. `seclist` collapses to `range(ed.units.len())` when svcs==none.
  let svcs = ed.at("services", default: none)
  let seclist = rail-seclist(ed, sec)   // R-0803-406: per-service scope, no single-section exemption
  // ---- caption-at-trim fit (P2-ACCESS-MZ-301) --------------------------------
  // The rail is `place`d in the page background and flows downward unbounded, so
  // on pages whose CURRENT section carries a long unit list the caption crossed
  // the bottom trim and lost words. Measure the assembled rail; only if it would
  // cross the floor (PAGEH - RAIL-DY - RAILBOT) do we re-emit it one tier tighter.
  // Tier 0 reproduces the former geometry exactly, so every page that already
  // cleared the floor is byte-identical (the evening volume never leaves tier 0).
  let railbody(us, capgap, capstack, capsize, caplift: 0pt) = block(width:RAILW, {
    if svcs != none {
      let si = service-of(ed, sec)
      if si != none {
        block(width:RAILW, inset:(
            left: if outer-right {7pt} else {RAILPAD},
            right: if outer-right {RAILPAD} else {7pt}),
          align(if outer-right {left} else {right},
            // R-0803-246.2 amends P2-ACCESS-MZ-506's drafted TWID to the NEW GOLDD: in a
            // five-service book this line is the only thing on a body page that answers
            // "which service", and at 6.5pt it measured 4.84:1 rendered. 8.5pt in the
            // darkened gold keeps the rail's own ink and clears the AA floor.
            text(size:8.5pt, weight:"bold", fill:GOLDD, tracking:1pt)[#upper(svcs.at(si).name)]))
        v(5pt)
      }
    }
    for i in seclist { entry(i, us: us) }
    // --- "what's happening now" caption, below the accordion ---
    if cap!="" {
      v(capgap)
      // R-0803-332: the caption takes the same vertical bound the ritual() helper got
      // under R-0803-324. That helper was DELETED with the margin channel by R-0803-480;
      // this caption bound is the surviving half of the pair, and it survives because the
      // caption still prints.
      // The tier ladder below is a best-effort fit, not a guarantee — when
      // no tier fits it falls through to the tightest one and prints anyway, and the ink
      // runs off the bottom trim. `caplift` is the measured overshoot at the chosen tier;
      // move() shifts the caption up by exactly that much WITHOUT changing layout height,
      // so the tier measurement above is unaffected and every page that already fit
      // passes caplift: 0pt and renders byte-identically.
      move(dy: -caplift,
        block(width:RAILW, inset:(
            left: if outer-right {7pt} else {RAILPAD},
            right: if outer-right {RAILPAD} else {7pt}),
          align(if outer-right {left} else {right},
            stack(spacing:capstack,
              line(length:0.45in, stroke:0.6pt+GOLD),
              text(size:capsize, style:"italic", fill:MUT)[#cap]))))
    }
  })
  let RAIL-TIERS = (
    // R-0803-176 (#123): a relaxed top tier. Pages with room breathe at 7.5pt; a page
    // that cannot fit it falls to 4.6pt — the former tier 0 — and renders exactly as it
    // did before this ruling, never tighter. Flat 7.5pt was rejected by measurement
    // (it demoted 30 busy morning-book page-contexts to the 3.0pt tier).
    (7.5pt, 4pt, 5pt, 7pt),
    (4.6pt, 4pt, 5pt, 7pt),
    (3.0pt, 2.5pt, 3.5pt, 7pt),
    (2.2pt, 2pt, 3pt, 7pt),
  )
  let _maxh = PAGEH - RAIL-DY - RAILBOT
  let _pick = RAIL-TIERS.last()
  for t in RAIL-TIERS { if measure(railbody(..t)).height <= _maxh { _pick = t; break } }
  // R-0803-332: the floor the ladder cannot promise. If even the tightest tier overruns
  // _maxh, the caption is lifted by exactly the overshoot rather than printed off the paper.
  // Zero on every page that fits, so this is inert wherever the ladder already worked.
  let _over = measure(railbody(.._pick)).height - _maxh
  railbody(.._pick, caplift: if _over > 0pt { _over } else { 0pt })
}

// ---------------- ritual marks -------------------------------------------------
// R-0803-458(2) (Daniel, 2026-08-18) — THE GUTTER IS RETIRED; THE MARK RIDES ON THE WORD.
//
// A ritual mark is now an ORDINARY NUMBERED FOOTNOTE. Its marker sits on the words it
// governs — one number at the head of the transliteration, the SAME number on the Hebrew —
// and its text sets at the foot of the page with every other footnote. There is no glyph,
// no micro-label, and no gutter channel.
//
// WHY THE CHANNEL DIED, in one paragraph, so no future wave re-litigates it. R-0803-390(1)
// moved the WORDS to the footnotes but left the GLYPH in the gutter. Five successive
// rulings then tried to make the gutter hold it — R-0803-179 (conditional width),
// R-0803-270 (ink over geometry), R-0803-288 (narrow always, reword three labels),
// R-0803-324 (the vertical bound, after mz 173 / mz 252 / mo 42 printed below the trim),
// R-0803-451 FIX-A (the evening Aleinu's exception path) — and after all five the mark was
// still not on the word it was about. Daniel, 2026-08-18, on renders: "it shouldn't be in
// that side column anymore, but directly on top of the word."
//
// AND THE BUG THE CHANNEL WAS HIDING. The retired ritual() emitted a bare footnote marker
// as its own paragraph. startprayer()'s header block carries `sticky: true` (keep-with-next)
// — but a zero-height marker paragraph is a LEGAL sticky target, so the header bound to the
// marker and the prayer itself broke to the next page. That is the mechanism behind the
// orphaned "The Sh'ma" (mz folio 5), "Modim" (mz folio 27) and "Shalom Rav" headers, and it
// was invisible to every gate because no gate looked at display unit headers. Attaching the
// mark to a stanza makes the class STRUCTURALLY IMPOSSIBLE: a ritual mark can no longer
// exist as a block of its own, so it can never again stand between a header and its body.
//
// ONE NUMBER, TWO MARKERS. The transliteration column carries the footnote; the Hebrew
// column carries a REFERENCE to it, so Typst resolves both to the same numeral and prints
// one entry. The reference label is generated from a document counter — no call site names
// one, and none can collide.
// ONE MARKER, NOT TWO — MEASURED, NOT PREFERRED. Daniel asked for the number on the word
// "in hebrew and transliteration." Typst can print one note's number twice only through a
// footnote REFERENCE, and a reference needs a unique label. Both available label sources
// fail on this corpus: a document counter read inside a repeatedly laid-out block makes the
// label move between layout passes and the EVENING volume then does not converge ("layout
// did not converge within 5 attempts" — measured, all three volumes compiled); a
// compile-time key built from the mark's words plus the line's transliteration COLLIDES,
// because the same seal recurs verbatim (measured on the five identical Oseh shalom seals,
// whose shared wording R-0803-480 has since DELETED — the collision is recorded here, not
// reproducible). So the mark sets ONCE, at the head of the transliteration —
// on the word, out of the side column, which is the defect Daniel named. Marking the Hebrew
// column as well is left OPEN, with this measurement attached.
#let ritmarks(label) = if label == none { (none, none) } else {(
  { feed-mark((type:"ritual", label:label)); footnote(label) },
  none,
)}
// R-0803-458(8) (Daniel, 2026-08-18): A NOTE ABOUT NOTATION IS NOT AN INSTRUCTION.
// Four conditional() call sites said only "the lines in parentheses are added when Rosh
// Hashanah falls on Shabbat" — a note about the book's own typography, standing in the main
// text at the top of the very line it describes. Daniel: "notes about things happening in
// shabbat being in paranthesis should be moved to footnotes and out of the main text."
// It becomes a footnote on that line, by the same mechanism as a ritual mark. The other
// twenty-three conditional() sites are real what-does-the-room-do instructions and STAY in
// the main text — R-0803-448(1)'s register is retired for this class only, not withdrawn.
// Feed type stays "rubric", exactly as conditional() emitted, so no schema or golden moves.
#let condmark(label) = if label == none { none } else {
  feed-mark((type:"rubric", text:label)); footnote(label)
}

// ---------------- sub-marks -----------------------------------------------------
// #submark(name): advance the rail's current unit mid-prayer WITHOUT rendering
// a unit header — for units that live inside another prayer's text (Mi
// Chamocha inside Emet v'Emunah; V'ahavta & Tzitzit inside The Sh'ma). Drops
// the same page-anchored <ss-unit> metadata mark startprayer does, so the
// rail's gold bar and the caption switch from this exact line onward; a page
// carrying both units marks the later one, per the locked rail semantics.
// `name` must resolve in UNITS (ALIASES apply); typos fail loudly at compile.
#let submark(name, id: none, sec: none, newpage: false)=context{
  let ed=ss-edition.get()
  // R-0803-402: resolve inside the service this submark is printing in. cursec is the
  // section the document is currently inside — set by the sectionopener that preceded
  // these includes, then by each startprayer — so service-of(cursec) is the caller's
  // own service without any content file having to name it. See startprayer.
  let hit=unit-lookup(ed, name, sec: sec, svc: service-of(ed, cursec.get()))
  assert(hit != none, message: "submark(): '" + name + "' not found in UNITS/ALIASES")
  let cap=ed-lookup(ed.captions, id, hit.name, "")
  cursec.update(hit.sec); curunit.update(hit.unit); caption.update(cap)
  // SPREAD (Wave 1): a flagged unit that opens via submark (e.g. Mi Chamocha inside
  // Emet v'Emunah) forces its verso spread start here — after the state update, before
  // the mark so the mark anchors to the new page. Same parity as startprayer (see the
  // note there). `true` (≤2pp spread) and `"scene"` (SPREAD-9 multi-page opener) both
  // open on a verso; they differ only in what the gate enforces. All flags false until
  // SPREAD-2/3 flip them, so inert for now.
  let _sp=ed-lookup(ed.at("spread", default:(:)), id, hit.name, false)
  // R-0803-491(2)-adjacent, HANDOFF-CODE-LAYOUT §1 census item 6 (2026-08-20):
  // `newpage:` mirrors startprayer's — a WEAK break, taken after the state
  // update and before the mark, so the state is set for the page-start readers
  // (the footer) and the mark anchors to the unit's first page. DEFAULTED FALSE,
  // so every existing submark call site is byte-identical; one call site passes
  // true (the machzor's Mi Chamocha, which shared a page with Emet v'Yatziv).
  if _sp == true or _sp in ("scene", "open", "rise") { pagebreak(to:"even") }
  else if newpage { pagebreak(weak:true) }
  // AR-3: optional stable unit id, recorded only when supplied (byte-identical when absent)
  let m=(sec: hit.sec, unit: hit.unit, cap: cap)
  if id != none { m.insert("id", id) }
  unit-mark(m)
  // Feed: tag as a submark and carry the ORIGINAL arg (`name`, e.g. "El Adon")
  // alongside the resolved unit name (`hit.name`, e.g. "Yotzer Or"). The extractor
  // folds a submark whose resolved name == the current open unit into that unit as a
  // sub-section (El Adon within Yotzer Or); a submark that opens a DISTINCT unit
  // (Mi Chamocha) still starts a unit. Layout-inert (metadata); print unchanged.
  feed-mark((type:"unit", submark:true, subname:name, id:id, name:hit.name, section:hit.sec, caption:cap))
}

// ---------------- convergence line -------------------------------------------
// The chatimah in dark gold, both columns — "everyone re-gathers at the gold
// line, then turns together." The norm is explained in the front matter and
// on section openers (cue: parameter); pages carry only the gold line itself.
// (The lab's per-page turncue is dropped — question e, resolved.)
// `label:` (R-0803-248.1, 2026-08-14) exists so a conditional insert that sits INSIDE a
// sung gold seal can carry the book's one fork band without leaving the gold. The Ten-Days
// Uch'tov is the case: it is the only Ten-Days insert in the machzor that is not its own
// paragraph — Zochreinu, Mi chamocha and B'sefer chayim are standalone #stanza calls and
// were labelled for free, while Uch'tov sits mid-sentence in V'al kulam's chatimah. Default
// none, so every existing call is byte-identical.
#let chatimah(tr, he, label: none, cond: false, tr2: none, cue: none, ritual: none, condnote: none,
              fork: ("who gives life to all", "who revives the dead"))={
  // R-0803-458(2): `ritual:` carries a ritual mark ON this line. Absent = byte-identical
  // output and feed, so no unflagged call site moves.
  let _rm = ritmarks(ritual)
  // emitted WITHOUT the key when unlabelled, so the evening book's golden feed fixture
  // (the only golden fixture in the repo) stays byte-identical
  if label == none and tr2 == none and cue == none { feed-mark((type:"chatimah", tr:tr, he:he, gold:true)) }
  else {
    // R-0803-248.3: the seal carries the fork too — the machzor’s G’vurot seals on it.
    let _m=(type:"chatimah", tr:tr, he:he, gold:true)
    if label != none { _m.insert("label", label) }
    if tr2 != none { _m.insert("tr2", tr2); _m.insert("fork", fork) }
    if cue != none { _m.insert("cue", cue) }   // R-0803-325, present-only (see stanza)
    feed-mark(_m)
  }
  // R-0803-458(3): THE SEAL IS STICKY. A chatimah is a blessing's convergence line and its
  // English follows immediately; folio 29's Shalom Rav severed exactly there. A seal is two
  // to four lines, so binding it to what follows costs almost nothing and cannot strand a
  // long prayer.
  block(breakable:false, sticky: true, {
    v(2pt)
    if label != none or cue != none { eyebrowcue(label, cue, cond: cond); v(2pt) }
    grid(columns:(1fr,1.05fr), column-gutter:18pt, align:(left+top,right+top),
      [#set par(leading:0.8em)
       #_rm.at(0)#condmark(condnote)
       #if tr2 == none { text(size:11pt, style:"italic", weight:"semibold", fill:GOLDD)[#tr] } else {
         eyebrowsm(fork.at(0)); linebreak()
         text(size:11pt, style:"italic", weight:"semibold", fill:GOLDD)[#tr]
         v(3pt); eyebrowsm(fork.at(1)); linebreak()
         text(size:11pt, style:"italic", weight:"semibold", fill:GOLDD)[#tr2]
       }],
      [#_rm.at(1)#text(font:"David Libre", lang:"he", dir:rtl, fill:GOLDD, weight:"medium", size:14.5pt)[#he]])
  });
}

// R-0803-258: one row of the closing Birkat Kohanim display — a verse set centered,
// Hebrew above its transliteration, in the idiom of the shofar calls pages. It lives HERE
// rather than in the content file because tofu_scan derives helper→face from book.typ
// alone: a Hebrew-bearing helper defined in content is invisible to that map, and the
// scanner then attributes its cantillated strings to whatever call preceded them — which
// reported six false boxes against David Libre for text that in fact sets in Ezra SIL.
#let bk-row(he, tr, gold: false) = {
  align(center, hbt(he, size: 15.5pt, fill: if gold { GOLDD } else { TWID }))
  v(2pt)
  align(center, text(size: 11.5pt, style: "italic", fill: if gold { GOLDD } else { rgb("#4a4a52") })[#tr])
}

// ---------------- non-gold seal ------------------------------------------------
// A blessing's chatimah (seal) set WITHOUT the gold convergence ink. Same
// two-column layout as #chatimah, but in dark indigo/ink so it reads as the
// prayer's seal while reserving gold strictly for the convergence lines
// (Shirei Shabbat/Shacharit GOLD DISCIPLINE, SH-16/31/40: gold = convergence
// only). Additive helper — no existing volume calls it, so all prior output is
// byte-identical. feed-mark records gold:false.
#let sealn(tr, he, label: none, cond: false, cue: none, ritual: none, condnote: none)={
  // R-0803-458(2): `ritual:` carries a ritual mark ON this line. Absent = byte-identical
  // output and feed, so no unflagged call site moves.
  let _rm = ritmarks(ritual)
  // Wave B (R-0803-22 §2/§4): optional Sung eyebrow on a seal. The label key
  // is inserted into the feed dict ONLY when present — absent = byte-identical
  // feed (evening golden, CHECK 10). Hebrew weight is already medium here.
  let _m=(type:"chatimah", tr:tr, he:he, gold:false)
  if label != none { _m.insert("label", label) }
  if cue != none { _m.insert("cue", cue) }   // R-0803-325, present-only (see stanza)
  feed-mark(_m)
  block(breakable:false, sticky: true, {   // R-0803-458(3), as chatimah
    if label != none or cue != none { eyebrowcue(label, cue, cond: cond); v(2pt) }
    v(2pt)
    grid(columns:(1fr,1.05fr), column-gutter:18pt, align:(left+top,right+top),
      [#set par(leading:0.8em); #_rm.at(0)#condmark(condnote)#text(size:11pt, style:"italic", weight:"semibold", fill:INK)[#tr]],
      [#_rm.at(1)#text(font:"David Libre", lang:"he", dir:rtl, fill:TWID, weight:"medium", size:14.5pt)[#he]])
  });
}

// ---------------- non-gold seal, CANTILLATED -----------------------------------
// #sealn in every respect except the Hebrew face: Ezra SIL (as hbt(), line 139),
// which carries the ta'amim David Libre lacks — David Libre has no glyph for 32 of
// the 37 cantillation marks, so a ta'am handed to #sealn/#chatimah/#stanza prints
// as an empty box (TOFU-1/TOFU-2, 2026-07-29).
//
// Use ONLY where the seal's Hebrew is a biblical verse carrying its OWN accents.
// First and only call site: the close of Shirat HaYam, Ex 15:18 — a verse #ts
// already sets cantillated in three other places (shabbat/maariv-after.typ:18,
// shared/shma-blessings-shacharit.typ:264, rosh-hashanah/maariv-rh.typ:79), so the
// book's own practice is that this verse shows its accents.
//
// Weight is omitted deliberately: SILEOT.ttf ships a single weight, and asking for
// "medium" (as #sealn does of David Libre, which has a Medium face) would only make
// Typst synthesise one. This matches hbt(), the proven cantillated treatment.
// 14.5pt is Daniel's optical match to David Libre body Hebrew (line 139, 2026-07-06).
//
// Additive: no existing call site changes, so all prior output stays byte-identical.
#let sealnt(tr, he, ritual: none)={
  // R-0803-458(2): `ritual:` carries a ritual mark ON this line. Absent = byte-identical
  // output and feed, so no unflagged call site moves.
  let _rm = ritmarks(ritual)
  feed-mark((type:"chatimah", tr:tr, he:he, gold:false))
  block(breakable:false, sticky: true, {   // R-0803-458(3), as chatimah
    v(2pt)
    grid(columns:(1fr,1.05fr), column-gutter:18pt, align:(left+top,right+top),
      [#set par(leading:0.8em); #_rm.at(0)#text(size:11pt, style:"italic", weight:"semibold", fill:INK)[#tr]],
      [#_rm.at(1)#text(font:"Ezra SIL", lang:"he", dir:rtl, fill:TWID, size:14.5pt)[#he]])
  });
}

// R-0803-243.1 (Daniel, 2026-08-14, on P2-KOREN-MZ-501 CRIT) — the who-shall-live display.
// Re-applied under R-0803-298 (Daniel, 2026-08-15) after the F/open cap was made per-unit.
// This is the one passage in the book that leaves the transliteration grid, exactly as the
// Torah reading already does. `mi-clauses` splits a stanza string on the punctuation ALREADY
// INSIDE IT, at compile time, so the content file keeps one unbroken string and no sacred
// byte is ever re-typed, re-pointed or re-ordered to obtain this layout. One clause a line
// means מִי lands line-initial every time, which is the passage's only formal device and the
// thing a greedy fill was destroying.
#let mi-clauses(t) = t.matches(regex("[^,.]+[,.]")).map(m => m.text.trim())
// the climax's three companions, set small above the three words they gloss — the marginal
// convention the footnote has always described and the page never set.
#let mi-companions(words) = {
  align(center, text(size: 8pt, style: "italic", fill: MUT, tracking: 0.4pt)[#words])
  v(2pt)
}
#let mi-he(t, gold: false, size: 14pt, gap: 3.5pt, companions: none, ritmark: none) = {
  let cs = mi-clauses(t)
  for (i, c) in cs.enumerate() {
    if companions != none and i == cs.len() - 1 { mi-companions(companions) }
    block(breakable: false, width: 100%, above: 0pt, below: gap,
      align(right, [#if i == 0 and ritmark != none { ritmark }#hb(c, size: size, fill: if gold { GOLDD } else { TWID },
                      weight: if gold { 500 } else { "regular" })]))
  }
}
#let mi-tr(t, gold: false, size: 11pt, gap: 3.5pt, companions: none, ritmark: none) = {
  let cs = mi-clauses(t)
  for (i, c) in cs.enumerate() {
    if companions != none and i == cs.len() - 1 { mi-companions(companions) }
    block(breakable: false, width: 100%, above: 0pt, below: gap,
      [#if i == 0 and ritmark != none { ritmark }#text(size: size, style: "italic", fill: if gold { GOLDD } else { rgb("#4a4a52") },
           weight: if gold { "semibold" } else { "regular" })[#c]])
  }
}

// ---------------- page wrapper ------------------------------------------------
#let book(body, edition: none, bleed: BLEEDON)={
  // PB-1 / R-0803-150. `bleed` defaults to the compile-time input (0 = off), so the
  // default path reproduces today's 7x10 output EXACTLY — proved byte-identical
  // under a fixed creation timestamp on all three volumes. With bleed on, the MEDIA
  // box grows by BLEEDW on every side AND every margin grows by the same BLEEDW, so
  // the text block, the rail and the footer keep their exact position relative to the
  // 7x10 TRIM while the two edge-touching ink classes (the PARCH page flood and the
  // fore-edge tab rect) run off the trim into the strip.
  // Typst 0.13.1 emits no TrimBox/BleedBox: tools/bleed_postprocess.py stamps them
  // after the compile, and that step is REQUIRED for any bleed file that leaves the
  // repo (R-0803-154) — an unstamped bleed file is worse than no bleed at all.
  let BL = if bleed { BLEEDW } else { 0pt }
  set page(width:7in + 2*BL,height:10in + 2*BL,fill:PARCH, binding:right,
    margin:(outside:MARGIN-OUT + BL,inside:0.85in + BL,top:0.8in + BL,bottom:1.05in + BL),
    // footer-descent defaults to 30% OF THE BOTTOM MARGIN. Growing that margin would
    // drop the folio 0.0375in further from the text block — a real shift INSIDE the
    // trim. Pin it to the absolute length 30% of 0.85in already resolves to.
    footer-descent: if bleed {0.255in} else {30%},
    background: context{
      counter(footnote).update(0)   // footnotes restart each page
      // R-0803-458(1): a leaf that dropped a <ss-norail> mark prints no rail.
      if started.get() and not railoff.get() and not railbare.get() {
        let outer-right=calc.even(here().page())
        // rail flush to the trimmed edge — the glyph gutter is the space left
        // between it and the text block. `place` in the page background resolves
        // against the MEDIA box, so under bleed the rail must be pulled BL back
        // inward (and BL down) to stay flush to TRIM; the tab rect's own +bw
        // overrun then lands in the bleed strip instead of being clipped at the cut.
        place(top+(if outer-right {right} else {left}),
          dx: if outer-right {-BL} else {BL}, dy:RAIL-DY + BL, rail)
      }
    },
    footer: context{
      let phys=here().page()                       // physical page — governs outer-edge placement
      let shown=started.get()                       // front matter (before first section) stays unnumbered
      let n=counter(page).at(here()).first()        // logical page number (reset to 1 at Kabbalat Shabbat)
      let ed=ss-edition.get()                        // wordmark from the edition manifest (AR-1)
      set text(size:10pt, fill:TWID, font:"Libertinus Serif")
      grid(columns:(1fr,auto,1fr),
        align(left)[#if shown and calc.odd(phys){[#n]}],
        align(center)[#if phys != 1 {
          // AR-6 series mark (family line above the volume wordmark). Absent
          // manifests read none and render nothing → byte-identical.
          if ed.at("series", default:none) != none {
            text(fill:FAINT, size:6pt, tracking:1pt, style:"italic")[#ed.series]
            linebreak()
          }
          text(fill:FAINT, size:7.5pt, tracking:1pt)[#ed.wordmark#{
            let _p = ed.at("printing", default:none)
            let _m = if _p != none { _p.at("mark", default:none) } else { none }
            if _m != none [ · #_m ]
          }]
          if DRAFT == "true" {
            linebreak()
            text(fill:FAINT, size:7pt)[built #BTIME · git #BSHA]
          }
        }],
        align(right)[#if shown and calc.even(phys){[#n]}])
    })
  set text(font:"Libertinus Serif", size:11pt, fill:INK, lang:"en")
  set par(leading:0.62em)
  set footnote(numbering: "1")
  show footnote: set text(fill:GOLDD, weight:"bold")   // in-text marker: small gold superscript (R-0803-246 / P2-PRINT-MZ-508: at ~6.5pt superscript in a 3-ink gold, semibold renders as a blob; bold is the minimum that survives dot gain as a legible numeral)
  show footnote.entry: set text(size:8pt, fill:MUT, weight:"regular")
  // A7 (layout CRITICAL): footnote entries must not split across a page turn.
  // Per-page counter reset (background, above) made continuations unnumbered
  // orphans (f9→10). Forbid breaking a single note across pages.
  // R-0803-451 FIX-N: `set block(breakable:false)` only reaches blocks NESTED inside the
  // entry — the entry's own paragraph still splits at a leaf turn, which is the TAIL the
  // gate reports. Wrapping the entry in an unbreakable block makes the entry itself atomic.
  // R-0803-458(4) (Daniel, 2026-08-18): HANGING INDENT. The entry set its marker with a
  // first-line indent and ran every wrapped line back to the flush left edge, so a two-line
  // note read as two unrelated fragments ("the 2nd line isn't as indented as the first").
  // The marker now hangs and the note's text block aligns under itself on every line.
  show footnote.entry: it => block(breakable:false, {
    set par(hanging-indent: 1.1em, justify: false)
    it
  })
  // R-0803-458(4): the entry's OWN first-line indent must go to zero, or the two indents
  // fight and the note reads as first-line-in, rest-out — the shape Daniel flagged.
  set footnote.entry(indent: 0pt)
  set footnote.entry(separator: line(length:30%, stroke:0.6pt+GOLD))
  // AR-1: publish the edition manifest before any body content, so every page's
  // rail/footer/helpers read it. It precedes all body nodes (hence every page),
  // exactly like `started` — the frontmatter page needs neither, and shows
  // neither, so page 1 is unaffected.
  ss-edition.update(edition)
  body
}

// ---------------- section opener ----------------------------------------------
// cue: optional one-line gold-line-norm sentence rendered under the blurb
// (final copy from R4 / HOWTO-COPY.md). Default none — existing production
// calls compile unchanged.
//
// R-0803-405 / A7-STUDY §5-§8: the width the one-row opener title borrows from the
// INSIDE (spine) margin, and only from there. The outer margin is not available at any
// price — the rail, its caption and the fore-edge bleed tab live in it — so the borrow
// is mirrored per page parity (see the lockup below). 14pt is the measured figure that,
// together with closing the row's 12pt gutter, lets 14 of the machzor's 15 opener titles
// set on ONE line at the sizes they already had.
#let OPENER-BORROW=14pt
// R-0803-456(2) · N-13 · THE STANDFIRST DEVICE WAS DELETED (R-0803-482(3) as amended by
// R-0803-484(2), executed 2026-08-19). It set one short display paragraph under a BARE
// section heading, at the morning volume's own standfirst typography, and it had exactly
// one call site: the machzor P'sukei D'zimra opener. R-0803-471(1) then retired the whole
// category of section-level prose above the liturgy, Daniel named that instance directly
// ("i thought we removed all of these. REMOVE IT/THEM"), and the call site went; the
// function had no caller after that and followed it out. Nothing below reads it, and
// OPENER-BORROW above is unrelated and live.
// The record is kept because N-13 closed BY DELETION rather than by device: if a
// standfirst is ever wanted again that is a new ruling, not a revival of this one.
#let sectionopener(idx, en, he, blurb, items, cue: none, epithet: none, id: none, compact: false, bare: false, onerow: true, titleleaf: false,
    // R-0803-513(14) (Daniel, 2026-08-24): the leaf lockup's type size, a PARAMETER
    // rather than the literal it was. Default 34pt, so every existing call site is
    // byte-identical; the machzor's two service leaves pass 28pt (R-0803-508(2)
    // amended knowingly -- see shirei-tshuvah-FULL.typ for the geometry).
    leafsize: 34pt)={
  // states BEFORE the pagebreak (page-start readers: footer);
  // the rail's <ss-unit> mark AFTER it, so it anchors to the opener page and
  // never claims the previous section's last page.
  cursec.update(idx); curunit.update(-1); caption.update("")
  started.update(true)
  // R-0803-472(5) (Daniel, 2026-08-19) — AN OPENER IS NEVER STRANDED ON A LEAF OF ITS OWN.
  // Machzor folio 33 printed the single word "Concluding" and its gold rule on an otherwise
  // empty page. Mechanism: the opener takes a weak break, and the section's FIRST unit is
  // verso-pinned (Kaddish Shalem, spread: true — since cleared), so its pagebreak(to:"even") jumped a
  // leaf whenever the opener happened to land on a verso. The opener now breaks to a RECTO when
  // the unit that follows it pins a verso — opener on the odd page, unit on the even page facing
  // it, no leaf manufactured. Derived from the manifest, not hard-coded per section, so it
  // follows the spread flags wherever they are set or cleared.
  context {
    let ed=ss-edition.get()
    let sec=ed.units.at(idx, default: none)
    let first=if sec != none and sec.units.len() > 0 { sec.units.first() } else { none }
    let sp=if first != none { ed-lookup(ed.at("spread", default:(:)), none, first, false) } else { false }
    if sp == true or sp in ("scene", "open", "rise") { pagebreak(to:"odd") } else { pagebreak(weak:true) }
  }
  { let m=(sec: idx, unit: -1, cap: ""); if id != none { m.insert("id", id) }; unit-mark(m) }
  feed-mark((type:"section", idx:idx, en:en, he:he, blurb:blurb, cue:cue, epithet:epithet, id:id))
  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-M1.
  // bare: true emits the same states, pagebreak, unit-mark and feed-mark as
  // above (unchanged payload/id — the rail, footer and golden feed keep their
  // section semantics), then ONLY the title lockup (en/he heading + gold rule)
  // in the existing compact/full metrics — no blurb, no items grid, no cue,
  // no epithet. Default false: byte-identical to today's opener.
  // Book §7-104 / P2-USE-MZ-504 (ACCEPTED): the CUE prints again. R-0803-188 reduced every
  // opener to a bare title lockup, which left the blurb, the cue and the unit grid still
  // authored in the FULL files and printing nowhere. Where the first unit carries its own
  // rubric a reader is fine; where it does not, the page gave a title, a gold rule and
  // nothing else at exactly the moment the room is being told what is about to happen. The
  // cue alone comes back — one italic line, the smallest thing that answers the defect, and a
  // surgical amendment to R-0803-188's effect rather than a reversal of it.
  // R-0803-405 (Daniel, on the measured A7 study: "v3b single row… approved"): THE BARE
  // OPENER'S TITLE IS ONE ROW. The transliteration and the Hebrew share a single row —
  // grid, no gutter, both at the sizes they already had (Daniel rejected the size cut
  // outright) — with the gold rule beneath and minimal gaps. Measured: the block goes
  // 108.25pt -> 45.33pt, which is most of a page turn's worth of paper across fifteen
  // openers, and is why A7's heading question was asked at all. Two details of the
  // geometry are load-bearing, both measured, neither guessable:
  //   · the row and its rule borrow OPENER-BORROW of width from the spine margin, and the
  //     borrow is MIRRORED — on a verso (even physical page) the outer margin is at the
  //     right, so the widened block is moved back by exactly the borrow and grows leftward
  //     into the spine; on a recto it grows rightward. Nothing ever grows toward the rail.
  //   · the rule drops to 0.7pt, the weight startprayer's own lockup uses. At 1.2pt under a
  //     one-row title the rule reads as a divider rather than an underscore.
  // onerow: false keeps the former stacked lockup, byte-identical, for the one title no
  // one-row geometry can hold: "Erev Rosh Hashanah · Ma'ariv", whose transliteration wraps
  // to three lines beside its Hebrew and so saves nothing (measured 108.58pt, i.e. worse
  // than stacked). R-394's standalone opener page supersedes that exception in Wave D.
  // R-0803-394(2), Wave D: THE STANDALONE OPENER LEAF. The section opens on a decorative
  // page of its own, in the title page's own idiom (frontmatter.typ's lockup metrics, the
  // same ones the MORNING TITLE LEAF at shirei-tshuvah-FULL.typ:151 already borrows), and
  // the service starts on the next page. Everything above this branch is unchanged — the
  // same state updates, the same weak pagebreak, the same <ss-unit> mark and the same
  // feed-mark payload/id — so the rail, the footer, folio-of() and the golden feed keep
  // their section semantics exactly; only the printed lockup differs. Where this is used
  // the compound in-flow heading, and with it R-0803-405's onerow:false stacked fallback,
  // retire.
  if titleleaf {
    // R-0803-458(1): the leaf drops the rail with a SCOPED page set-rule, not a state. A
    // state read from page.background resolves at one end of the page or the other depending
    // on where the update sits, and the two candidate placements disagree (measured: the
    // update before the closing break left the rail printing; the update after it would have
    // stripped the rail from the page overleaf). A set-rule at the very top of a page the
    // function itself bounded by pagebreaks on both sides has no such ambiguity.
    set page(background: none)
    set align(center)
    v(1fr)
    text(font:"David Libre", lang:"he", dir:rtl, size:44pt, weight:"bold", fill:GOLD)[#he]
    v(12pt)
    text(size:leafsize, weight:"bold", fill:TWID)[#en]
    v(22pt); line(length:28%, stroke:1pt+GOLD); v(20pt)
    if epithet != none { text(size:12.5pt, style:"italic", fill:MUT)[#epithet] }
    v(1fr)
    v(0.4in)
    pagebreak(weak: true)
  } else if bare {
    if compact {
      if onerow {
        context {
          let spine-left = calc.even(here().page())
          let widen = (c) => {
            let b = block(width: 100% + OPENER-BORROW, breakable: false, c)
            if spine-left { move(dx: -OPENER-BORROW, b) } else { b }
          }
          v(4pt)
          widen(grid(columns:(1fr,auto), align:(left+bottom,right+bottom), column-gutter:0pt,
            text(size:25pt,weight:"bold",fill:TWID)[#en],
            text(font:"David Libre",lang:"he",dir:rtl,size:21pt,weight:"bold",fill:GOLD)[#he]))
          v(4pt)
          widen(line(length:100%, stroke:0.7pt+GOLD))
          v(8pt)
        }
      } else {
        v(0.08in)
        text(size:25pt,weight:"bold",fill:TWID)[#en]; linebreak(); v(2pt)
        text(font:"David Libre",lang:"he",dir:rtl,size:21pt,weight:"bold",fill:GOLD)[#he]
        v(8pt); line(length:100%, stroke:1.2pt+GOLD); v(12pt)
      }
      if cue != none { text(size:10pt, style:"italic", fill:MUT)[#cue]; v(14pt) }
    } else {
      // The full-size bare lockup keeps its stacked heading. R-0803-405's geometry was
      // measured at the compact sizes — the only bare arm any volume calls — and no call
      // site reaches this one, so a one-row variant here would ship unmeasured gaps for
      // nobody. Whichever way it is written the output is identical today; when a volume
      // first calls it, that is the wave that measures it.
      v(0.25in)
      text(size:30pt,weight:"bold",fill:TWID)[#en]; linebreak(); v(3pt)
      text(font:"David Libre",lang:"he",dir:rtl,size:26pt,weight:"bold",fill:GOLD)[#he]
      v(12pt); line(length:100%, stroke:1.2pt+GOLD); v(20pt)
    }
  } else if compact {
    // (2026-07-06/07) Compact variant — folded in from the two former inline
    // copies in shirei-shabbat-FULL.typ (R6 dedupe). Tightened vertical
    // metrics so the opener and its first unit share one page; the cue is
    // tucked under the blurb inside the grid (the section list at left is
    // the taller cell, so the cue adds no page height).
    v(0.08in)
    text(size:25pt,weight:"bold",fill:TWID)[#en]; linebreak(); v(2pt)
    text(font:"David Libre",lang:"he",dir:rtl,size:21pt,weight:"bold",fill:GOLD)[#he]
    if epithet != none { v(4pt); text(size:10pt, style:"italic", fill:GOLDD)[#epithet] }
    v(8pt); line(length:100%, stroke:1.2pt+GOLD); v(12pt)
    grid(columns:(auto,1fr), column-gutter:26pt,
      box(width:2.3in)[
        #context{ let ed=ss-edition.get();
          // VOLUME-ARCH-1 Wave 2b-2: per-service opener grid — list only the CURRENT
          // service's sections. Guard: no `services` layer → the former
          // slice(0, opener-count), so single-service volumes stay byte-identical.
          let _svcs=ed.at("services", default:none)
          // R-0803-247 / P2-FIRSTTIMER-EV-503: a prayer could only be found by name if the
          // reader already knew which section held it — every opener listed its siblings as
          // bare grey words with no folio, and the evening's fifth block (Seasonal &
          // Kiddush, which holds the Kiddush) was on no opener at all. Both fixes are
          // opt-in per edition and DEFAULT OFF, so every volume that omits them is
          // byte-identical: `opener-list-count` (how many sections the grid lists, default
          // = opener-count) and `opener-sibling-folios` (default false).
          //
          // ADDITIVE AND CURRENTLY INERT — no edition sets either field. The evening
          // manifest carries them commented out with the measurement: enabling them
          // reflows phys 41-48 (the evening's Amidah opener shares its page with the
          // section's first prayer), so the item is a named Wave-2 transfer. Same pattern
          // as sealn() when it landed: the mechanism ships proven and unused, and the wave
          // that turns it on is a manifest edit, not a template edit.
          let _n=ed.at("opener-list-count", default: ed.opener-count)
          let _sibf=ed.at("opener-sibling-folios", default: false)
          let _secs=if _svcs==none { range(_n) } else { range(ed.units.len()).filter(k => service-of(ed,k)==service-of(ed,idx)) }
          for i in _secs { let s=ed.sections.at(i)
          if i==idx{
            grid(columns:(3pt,1fr), column-gutter:9pt,
              rect(fill:GOLD,width:3pt, height: (items.len()+1)*1.02em),
              stack(spacing:3.4pt,
                text(size:10pt,weight:"bold",fill:TWID,tracking:0.5pt)[#upper(s)],
                ..items.enumerate().map(((j,it))=> text(size:8pt,fill:MUT)[#it#h(1fr)#context{ let f=unit-folio(idx,j); if f!=none [#text(fill:GOLDD)[#f]] }])))
          } else if _sibf {
            text(size:10pt,fill:MUT,tracking:0.5pt)[#upper(s)#h(1fr)#context{ let f=unit-folio(i,0); if f!=none [#text(fill:GOLDD)[#f]] }]
          } else { text(size:10pt,fill:MUT,tracking:0.5pt)[#upper(s)] }
          v(5pt)
        } }
      ],
      [#set par(leading:0.72em, justify:true); #text(size:11pt)[#blurb]
       #if cue != none {
         v(14pt)
         stack(spacing:5pt,
           line(length:0.5in, stroke:0.8pt+GOLDD),
           text(size:9.5pt, style:"italic", fill:MUT)[#cue])
       }])
  } else {
    v(0.25in)
    text(size:30pt,weight:"bold",fill:TWID)[#en]; linebreak(); v(3pt)
    text(font:"David Libre",lang:"he",dir:rtl,size:26pt,weight:"bold",fill:GOLD)[#he]
    if epithet != none { v(5pt); text(size:11pt, style:"italic", fill:GOLDD)[#epithet] }
    v(12pt); line(length:100%, stroke:1.2pt+GOLD); v(20pt)
    grid(columns:(auto,1fr), column-gutter:26pt,
      box(width:2.3in)[
        #context{ let ed=ss-edition.get();
          // VOLUME-ARCH-1 Wave 2b-2: per-service opener grid — list only the CURRENT
          // service's sections. Guard: no `services` layer → the former
          // slice(0, opener-count), so single-service volumes stay byte-identical.
          let _svcs=ed.at("services", default:none)
          // R-0803-247 / P2-FIRSTTIMER-EV-503 — same two opt-in fields as the compact
          // branch above; both default off, so no volume that omits them changes.
          let _n=ed.at("opener-list-count", default: ed.opener-count)
          let _sibf=ed.at("opener-sibling-folios", default: false)
          let _secs=if _svcs==none { range(_n) } else { range(ed.units.len()).filter(k => service-of(ed,k)==service-of(ed,idx)) }
          for i in _secs { let s=ed.sections.at(i)
          if i==idx{
            grid(columns:(3pt,1fr), column-gutter:9pt,
              rect(fill:GOLD,width:3pt, height: (items.len()+1)*1.15em),
              stack(spacing:4.5pt,
                text(size:10.5pt,weight:"bold",fill:TWID,tracking:0.5pt)[#upper(s)],
                ..items.enumerate().map(((j,it))=> text(size:8.5pt,fill:MUT)[#it#h(1fr)#context{ let f=unit-folio(idx,j); if f!=none [#text(fill:GOLDD)[#f]] }])))
          } else if _sibf {
            text(size:10.5pt,fill:MUT,tracking:0.5pt)[#upper(s)#h(1fr)#context{ let f=unit-folio(i,0); if f!=none [#text(fill:GOLDD)[#f]] }]
          } else { text(size:10.5pt,fill:MUT,tracking:0.5pt)[#upper(s)] }
          v(12pt)
        } }
      ],
      [#set par(leading:0.8em, justify:true); #text(size:12pt)[#blurb]])
    if cue != none {
      v(18pt)
      block(width:100%, inset:(left: 2.3in + 26pt),
        stack(spacing:6pt,
          line(length:0.5in, stroke:0.8pt+GOLDD),
          text(size:9.5pt, style:"italic", fill:MUT)[#cue]))
    }
  }
}

// ---------------- prayer header -------------------------------------------------
// v2: resolves the unit via unit-lookup and updates curunit + caption
// automatically. The state updates are emitted BEFORE the (optional)
// pagebreak, so a newpage prayer's own first page already shows the right
// unit and caption. `unit:` overrides the title-based match; if nothing
// matches (back matter: Seasonal Insertions, Kiddush), the unit marker and
// caption are cleared rather than left stale.
#let startprayer(en, he, sec: "Kabbalat Shabbat", newpage: false, unit: none, id: none)={
  // state updates BEFORE the pagebreak (state-before-pagebreak rule); computed
  // inside context so hit/cap can read the edition manifest. The block emits
  // only invisible state-update nodes — same position/behavior as the former
  // plain updates, so layout is unchanged.
  // R-0803-402 — WHERE THE SERVICE COMES FROM. No content file names its service, and
  // none should have to: the document is already inside one. `cursec` is set by the
  // sectionopener that precedes a section's includes (state-before-pagebreak, above)
  // and then by each startprayer in turn, so at the moment a prayer resolves, cursec
  // names a section of the service being printed — the first prayer of a section reads
  // its opener's index, every later one reads its predecessor's. service-of(cursec) is
  // therefore the caller's own service, derived rather than declared, which is what
  // lets WAVE-A2 drop the "Ma'ariv · " prefixes without touching a single call site's
  // meaning. Volumes with no `services` layer get none and nothing changes for them.
  context {
    let ed=ss-edition.get()
    let hit=unit-lookup(ed, en, unit: unit, sec: sec, svc: service-of(ed, cursec.get()))
    let cap=if hit != none { ed-lookup(ed.captions, id, hit.name, "") } else { "" }
    if hit != none {
      cursec.update(hit.sec)
      curunit.update(hit.unit)
      caption.update(cap)
    } else {
      curunit.update(-1)
      caption.update("")
    }
  }
  // SPREAD-1/2/3 mechanism (2026-07-11, HANDOFF-SPREAD-INTEGRITY Wave 1/4): the edition
  // manifest's per-unit `spread` flag governs this break. spread:true forces a verso
  // start so the unit opens a fresh two-page spread; `"scene"` (SPREAD-9) also opens on
  // a verso but caps nothing — the three shofar soundings run their verse chains uncut
  // for as many pages as they need (the gate enforces the turn-at-the-blast instead).
  // `"open"` also opens on a verso and runs uncut, but has NO blast/Hayom Harat Olam
  // after it (Un'taneh Tokef, Hineni) — the gate bounds its span (<=4pp) and enforces
  // no turn. `"rise"` (SPREAD-10, standing = fresh page) opens on a verso with NO span
  // cap and no turn — so turning the leaf and rising are one gesture. false/"flow"
  // keeps the former weak break (byte-identical). Read like captions (AR-1).
  //
  // PARITY (Wave 0 finding, verified uniform across all three volumes): an even PDF
  // page number ≡ verso ≡ the first page of a facing open spread. verso≡even is
  // definitional (recto=front=odd); all three volumes share the single
  // `set page(binding:right)` below with no per-volume override; a codex pairs leaves
  // (2,3),(4,5),… so an even landing always begins a spread; and pagebreak(to:"even")
  // inserts a blank leaf to self-heal whatever reflows upstream. Hence to:"even" is
  // the verso parity here — a derived, asserted fact, not an assumption.
  context {
    let ed=ss-edition.get()
    let hit=unit-lookup(ed, en, unit: unit, sec: sec, svc: service-of(ed, cursec.get()))
    let sp=if hit != none { ed-lookup(ed.at("spread", default:(:)), id, hit.name, false) } else { false }
    // R-0803-472(7) WITHDRAWN BEFORE IT SHIPPED, and recorded so it is not rebuilt: a state
    // flag set by sectionopener and read here to suppress this break made the EVENING volume
    // non-convergent ("layout did not converge within 5 attempts"). Reading state in flow to
    // decide a pagebreak is the same feedback loop as the withdrawn startlow(); Typst cannot
    // settle it. An opener that still takes a lonely page is fixed by clearing the following
    // unit's verso pin or its newpage at that call site — statically, per site.
    if sp == true or sp in ("scene", "open", "rise") { pagebreak(to:"even") } else if newpage { pagebreak(weak:true) }
  }
  // ... the rail's mark AFTER it, so it anchors to the unit's first page
  // (sec: none for unmatched titles — the rail keeps the last real section
  // expanded but clears the unit marker and caption)
  context {
    let ed=ss-edition.get()
    let hit=unit-lookup(ed, en, unit: unit, sec: sec, svc: service-of(ed, cursec.get()))
    let cap=if hit != none { ed-lookup(ed.captions, id, hit.name, "") } else { "" }
    // AR-3: optional stable unit id, recorded in the mark only when supplied so
    // the dict is byte-for-byte unchanged when absent (the current evening book).
    if hit != none {
      let m=(sec: hit.sec, unit: hit.unit, cap: cap)
      if id != none { m.insert("id", id) }
      unit-mark(m)
      feed-mark((type:"unit", id:id, name:hit.name, section:hit.sec, caption:cap))
    } else {
      let m=(sec: none, unit: -1, cap: "")
      if id != none { m.insert("id", id) }
      unit-mark(m)
    }
  }
  v(9pt)
  // R-0803-404(3) (Daniel, 2026-08-17) — THE REDUNDANT EYEBROW DOES NOT PRINT.
  // `eyebrow(sec)` names the section above the prayer title. The rail already prints that
  // same name as the current-section bleed tab (entry(), the i==sec branch) on every page,
  // and under the tab it prints the section's unit list. On a SINGLE-UNIT section those are
  // the same words three times within inches of each other — which is what WAVE-A2's rename
  // exposed on the machzor's folio 1, where a fourth copy (the candle blessing's own stanza
  // label, R-0803-195) made "Candle Lighting" print four times on one page (A2 return §6.2).
  // The eyebrow is the copy that carries no information the rail has not already given, so
  // it is the copy that goes.
  //
  // The edge is exact, per the ruling: a MULTI-unit section's opener KEEPS its eyebrow even
  // when its first unit shares the section's name. There the eyebrow is doing real work —
  // the rail's expanded list holds siblings, and the eyebrow says which group this page
  // belongs to. Only the single-unit case, where section and unit are the same one thing,
  // suppresses. Machzor: Candle Lighting, Kiddush, Havdalah, Tashlich. Evening and
  // Shacharit have no single-unit section, so both volumes are byte-identical here.
  //
  // `cursec` is the section the rail WILL show as current on this page: the context above
  // has already updated it to hit.sec (state-before-pagebreak), and the rail's
  // first-unit-wins picks this unit's own mark. Comparison runs the resolver's own
  // normalization (lower/trim/curly-fold) so a straight-vs-curly apostrophe cannot smuggle
  // the duplicate back in. Suppression takes the eyebrow's trailing 5pt with it — an
  // eyebrow's gap is not a gap of its own (R-0803-243.3) — so an affected page loses
  // exactly one line's height and nothing else about it moves.
  // R-0803-471(1) (Daniel, 2026-08-18) — THE SECTION EYEBROW DOES NOT PRINT, ANYWHERE.
  // R-0803-404(3) suppressed it on single-unit sections and left it everywhere else. Daniel,
  // on renders: "you get the 'sh'ma & its blessings' and then below it in gold it says it
  // again ... we know we're there from the guide on the side of the page. lets get rid of
  // this entire category." The rail prints the current section as a bleed tab on EVERY page
  // and the section's unit list beneath it, so the eyebrow never carried information the
  // page did not already have twice. Measured: ev 82->78, mo 158->153, mz 266 — the line it
  // took per unit paid for the whole of Wave E.
  //
  // R-0803-471(2) — AND A SINGLE-UNIT SECTION DOES NOT PRINT ITS NAME TWICE. Where the
  // section opener's own lockup already sets these very words (Kiddush, Candle Lighting,
  // Havdalah, Tashlich), the unit header is the second copy and does not print either; the
  // rail still marks the unit, and the gold rule the header carried is set by the opener.
  context {
    let ed=ss-edition.get()
    let s=ed.units.at(cursec.get(), default: none)
    let nm=(x)=>lower(x).trim().replace("\u{2019}", "'")
    let dup=(sec != none and s != none and s.units.len() == 1 and nm(sec) == nm(s.name))
    if not dup {
      block(breakable:false, sticky:true, {
        grid(columns:(1fr,auto), align:(left+bottom,right+bottom), column-gutter:12pt,
          text(size:18pt,weight:"bold",fill:TWID)[#en], hb(text(weight:"bold")[#he], size:19pt))
        v(4pt); line(length:100%, stroke:0.7pt+GOLD); v(9pt)
      })
    }
  }
}

// R-0803-472(6) (Daniel, 2026-08-19) — DO NOT BEGIN A DISPLAY IN THE TAIL OF A PAGE.
// "I want mi chamocha on p11, not p10. there's room. just move it there. can we set up some
// sort of rule to intelligently do this always when there's room and it doesn't shift things
// outside of its own page shift?"
//
// THE OBVIOUS FORM OF THIS RULE DOES NOT WORK, AND HERE IS THE MEASUREMENT. A rule that reads
// the remaining space and decides — `context { if here().position().y > frac * textblock
// { pagebreak(weak: true) } }` — was written, applied at one call site, and compiled: the
// machzor reported "layout did not converge within 5 attempts". It is a feedback loop by
// construction. The break changes y; y decides the break. Typst gives up after five passes and
// emits whatever the fifth produced, which is a non-deterministic book. Do not rebuild it.
//
// THE CONVERGENT FORM is to make the display group genuinely taller than a page-tail rather
// than asking how much tail is left: bind the display and the lines that belong with it into
// one unbreakable block, and it moves whole because it cannot fit, not because it measured.
// keeptail() (R-0803-243.3) already is that block, so there is no new machinery — the rule is
// a placement decision applied per display, not a global switch, and that limitation is real:
// it cannot be turned on book-wide without a human deciding what belongs in each group.

// ---------------- body helpers (identical to pre-merge book.typ) ----------------
#let rubric(s)={
  feed-mark((type:"rubric", text:s))
  block(width:100%, align(center, text(size:10pt, style:"italic", fill:INK)[#s]))
}

// R-0803-448(1) (Daniel, 2026-08-17): THE CONDITIONAL REGISTER, corpus-wide. V3 of
// B-REGISTER-STUDY ("eyebrow + hairline") is adopted as the one register for one-line
// calendar conditionals in all three volumes — not just folio 62. R-0803-443(1)'s defect
// was that a conditional and a translation were typeset in the same clothes: rubric() is
// 10pt italic centred INK, eng()/engn() are 10.5pt italic near-black. This shares nothing
// with either — small-caps sans, bold, letterspaced, MUT, over a short FAINT hairline —
// so a reader's eye sorts it before a word is read. No gold is spent: GOLD/GOLDD stay
// reserved for convergence marks and chatimah. Feed-marks as type:"rubric", exactly as
// rubric() does, so no schema, feed shape or BLOCK_TYPES allowlist moves.
#let _condeyebrow(s) = text(size:8pt, tracking:2pt, fill:MUT, weight:"bold")[#upper(s)]
#let conditional(s)={
  feed-mark((type:"rubric", text:s))
  block(width:100%, sticky:true, breakable:false, {
    _condeyebrow(s)
    v(3pt)
    line(length:35%, stroke:0.5pt+FAINT)
  })
  v(2pt)
}

// sung: a NEW flag (never a reuse of gold:, which carries convergence marks at 8
// live call sites). Weight 500 = DavidLibre-Medium, read out of built PDFs; 600
// would silently fall to DavidLibre-Bold, which clogs the nikud -- build/fonts
// ships no SemiBold. Additive: no call site uses it yet (R-0803-60 Wave A).
// R-0803-248.3 (Daniel, 2026-08-14): the m'chayeih fork. KNOWN-DIVERGENCES D-8 keeps
// BOTH readings on the page, and the Hebrew keeps its slashed both-text untouched — but a
// slash inside a transliterated word is unsingable, and the transliteration exists to be
// sung. `tr2:` sets the second reading as its own complete line under the book's small-caps
// fork band, the same device the seasonal alternates use. Additive: without tr2 the feed
// mark and the layout are byte-identical, so no other call site moves.
// R-0803-293 (Daniel, 2026-08-15): `acro:` carries an acrostic letter INLINE at the head
// of the transliteration — the device R-0803-265 designed for the Ashrei flow path,
// now available to the default path so the letters read the same wherever Ashrei prints.
// It is not `label:`: a band costs a line per verse, and Ashrei has twenty-two of them.
// The FEED still gets the letter in the `label` slot it has always occupied, so the
// extractor, the content floor, and the golden fixture see nothing change here.
#let stanza(tr, he, label: none, cond: false, gold: false, sung: false, tr2: none, acro: none, cue: none,
            ritual: none, condnote: none,
            fork: ("who gives life to all", "who revives the dead"))={
  // R-0803-458(2): `ritual:` carries a ritual mark ON this line. Absent = byte-identical
  // output and feed, so no unflagged call site moves.
  let _rm = ritmarks(ritual)
  let _cn = condmark(condnote)
  let _m=(type:"stanza", tr:tr, he:he, label:(if label != none { label } else { acro }),
          gold:gold, sung:sung)
  if tr2 != none { _m.insert("tr2", tr2); _m.insert("fork", fork) }
  // R-0803-325: the key is inserted only when the cue is present, so every unflagged call
  // site's feed stays byte-identical and check 10 sees exactly the ruled set and no more.
  if cue != none { _m.insert("cue", cue) }
  feed-mark(_m)
  // R-0803-458(3): a LABELLED stanza is sticky. A label opens a display or a movement
  // (THE SONG AT THE SEA, TEN DAYS OF AWE); those are the stanzas whose translation was
  // severing across the leaf turn. Unlabelled stanzas stay breakable, so long prayers
  // still fill their pages.
  block(breakable:false, sticky: label != none, {
    if label!=none or cue!=none { eyebrowcue(label, cue, cond: cond); v(2pt) }
    grid(columns:(1fr,1.05fr), column-gutter:18pt, align:(left+top,right+top),
      [#set par(leading:0.8em)
       #_rm.at(0)#_cn
       #if acro != none {
         text(font:"David Libre", lang:"he", dir:rtl, size:9.5pt, fill:MUT)[#acro]
         h(5pt)
       }
       #if tr2 == none { text(size:11pt, style:"italic", fill:rgb("#4a4a52"))[#tr] } else {
         eyebrowsm(fork.at(0)); linebreak(); text(size:11pt, style:"italic", fill:rgb("#4a4a52"))[#tr]
         v(3pt); eyebrowsm(fork.at(1)); linebreak(); text(size:11pt, style:"italic", fill:rgb("#4a4a52"))[#tr2]
       }],
      // R-0803-273 (Daniel, 2026-08-15): stanza() finally READS the flag it has been
      // recording since the convergence marks were built. Gold Hebrew sets at 500 —
      // DavidLibre-Medium, the same weight chatimah() already uses — so the nine gilded
      // stanzas stop drifting across three weights for one meaning. The gold weight FLOOR
      // IS TWO and stays two: the four trope loci run through ts()/hbt in Ezra SIL, which
      // ships a single weight, and the house rule forbids synthesising a heavier face; the
      // three special shapes (the seasonstar glyph, the hand-built chatimah in
      // psukei-reserve, and the Ashrei device) keep their own by the same ruling.
      // The LATIN column is deliberately untouched: the drafted change is the hb() half,
      // and Un'taneh Tokef's bold transliteration is R-0803-201, ruled live on renders.
      [#_rm.at(1)#hb(he, fill: if gold { GOLDD } else { TWID },
         weight: if gold or sung { 500 } else { "regular" })])
  }); v(3pt)
}
// trope stanza: Ezra SIL cantillated Hebrew (hbt), translit left. Promoted
// 2026-07-10 from five byte-identical local copies (maariv-shma, concluding-body,
// maariv-after, kiddush, amidah-vayechulu). Differs from stanza() only in hbt vs hb.
#let ts(tr, he, label: none, cond: false, gold: false, cue: none, ritual: none, condnote: none)={
  // R-0803-458(2): `ritual:` carries a ritual mark ON this line. Absent = byte-identical
  // output and feed, so no unflagged call site moves.
  let _rm = ritmarks(ritual)
  let _m=(type:"trope", tr:tr, he:he, label:label, gold:gold)
  if cue != none { _m.insert("cue", cue) }   // R-0803-325, present-only (see stanza)
  feed-mark(_m)
  block(breakable:false, sticky: label != none, {
    if label!=none or cue!=none{ eyebrowcue(label, cue, cond: cond); v(2pt) }
    grid(columns:(1fr,1.05fr), column-gutter:18pt, align:(left+top,right+top),
      [#set par(leading:0.8em); #_rm.at(0)#condmark(condnote)#text(size:11pt, style:"italic", fill:rgb("#4a4a52"))[#tr]],
      [#_rm.at(1)#hbt(he)])
  }); v(3pt)
}
#let eng(s, gold: false)={ feed-mark((type:"english", en:s, gold:gold)); v(1pt); block(breakable:false, width:100%, text(size:10.5pt, fill:rgb("#2e2c26"))[#s]); v(4pt) }
#let note(s)={ footnote[#s] }
// R-0803-243.3, the tail half. A translation that fits at the foot of a page but whose
// footnote does not leaves the note to spill onto the far side of the leaf — and Typst
// cannot be asked to reserve footnote room, so no global switch fixes it. What DOES fix it
// is binding a unit's closing translations into one group: the group is too tall for the
// foot, so it moves whole to the next page, and the note it raises moves with it and finds
// a full page's footnote area waiting. Layout only — nothing is restyled, reworded or
// renumbered, and the note stays a floor note with its marker.
// The empty guard is load-bearing: several call sites wrap conditional verse blocks that
// vanish in a compact printing, and a block with nothing in it still emits block spacing.
#let keeptail(body)={ if body != [] { block(breakable:false, width:100%, body) } }
// english line with its teaching-note marker anchored inline at the end of the text
#let engn(s, n)={ feed-mark((type:"english", en:s, footnote:n)); v(1pt); block(breakable:false, width:100%, text(size:10.5pt, fill:rgb("#2e2c26"))[#s#footnote(n)]); v(4pt) }
// R-0803-471(4) (Daniel, 2026-08-18) — NO TEACHING NOTE PRINTS IN THE BODY OF A PAGE.
// engn-near existed to dodge a footnote area: D2's "marooned footnotes" fix set the note
// IN FLOW, directly under its line, so a short unit could not strand a floor note under a
// void. Daniel, reading machzor folio 13: "i do not understand 'hashkivenu is the prayer of
// nightfall's vulnerability' right in the middle of the page. why is it there? makes no
// sense. maybe make it a footnote, but nothing like that -- anywhere -- should be in the main
// page of the siddur."
//
// So both near-variants now delegate to the ordinary footnote forms. They are kept as NAMES
// rather than deleted at every call site, because the call sites are correct as written —
// this is a change of register, not of content, and one definition changes all of them.
// Consequence, accepted by the ruling: a note that lands on a short page prints at the foot
// under some white space. That is what a footnote does, and R-0803-471 prefers it to a
// teaching paragraph standing in the liturgy.
#let engn-near(s, n) = engn(s, n)

// labeled variants for L'cha Dodi-style English (Wave 3 · T7): a compact inline
// small-caps tag before the line, NOT a separate eyebrow block, so it never adds
// line-height / reflows the spread.
#let engl(label, s)={ feed-mark((type:"english", label:label, en:s)); v(1pt); block(breakable:false, width:100%, text(size:10.5pt, fill:rgb("#2e2c26"))[#text(size:7pt, tracking:0.5pt, fill:GOLDD)[#smallcaps(label)] #h(4pt) #s]); v(4pt) }
#let engnl(label, s, n)={ feed-mark((type:"english", label:label, en:s, footnote:n)); v(1pt); block(breakable:false, width:100%, text(size:10.5pt, fill:rgb("#2e2c26"))[#text(size:7pt, tracking:0.5pt, fill:GOLDD)[#smallcaps(label)] #h(4pt) #s#footnote(n)]); v(4pt) }
// R-0803-483(1) (Karen, 2026-08-19): R-0803-322's IN-FLOW labelled note is RETIRED.
// It set L'cha Dodi's verse-9 teaching note in the body of the page behind a short gold
// rule, which is the register R-0803-471(4) closed. The labelled variant now delegates to
// engnl() and the note prints at the foot like every other one. engnl keeps engl's
// small-caps verse tag, so the printed label ("9 · Bo'i v'shalom") survives the
// retirement -- which was the reason R-0803-322 gave for not simply calling engn-near.
// DEFINITION ORDER IS LOAD-BEARING HERE. Typst closures capture the scope at their
// definition point, so this alias must be defined AFTER engnl. It formerly sat six lines
// ABOVE it, beside engn-near, and was therefore unreachable: the in-flow redefinition
// shadowed it before any call could resolve, and deleting the shadow on its own made the
// evening volume fail to compile with `unknown variable: engnl`. Measured, not reasoned.
#let engnl-near(label, s, n) = engnl(label, s, n)
// seasonal insertion (recessive, inline) for small frequent swaps (mashiv haruach / morid hatal)
// COMPACTED 2026-07-06 (Daniel): the boxed treatment ate too much vertical
// space in G'vurot. Now a tiny one-line note behind a gold hairline —
// small-caps gold cue · translit · Hebrew on one line, English inlined at
// 7.5pt after an em-dash (wraps if it must). Same signature as before.
// R-0803-458(5) (Daniel, 2026-08-18): `bare` drops the CUE LABEL and keeps the words.
// R-0803-389's redundancy ban, applied to a conditional that has no second branch: on Rosh
// Hashanah *morid hatal* is simply said — the day cannot fall outside Pesach-to-Sukkot — so
// the label announced a choice the reader will never make ("including today" is the tell
// that someone noticed and papered over it rather than removing it). SPOT-batch2 had already
// deleted the impossible IN WINTER branch and left this one standing. The liturgy is not
// touched: the same transliteration, the same Hebrew, the same English, the same hairline,
// in the same place. Only the announcement goes.
#let seasonal(cue, tr, he, en, bare: false)={
  feed-mark((type:"seasonal", cue:cue, tr:tr, he:he, en:en))
  block(breakable:false, width:100%, inset:(left:7pt, y:1.5pt), stroke:(left:0.7pt+GOLD), {
    set par(leading:0.45em, justify:false)
    if not bare {
    text(size:7pt, tracking:1pt, fill:GOLDD, weight:"bold")[#upper(cue)]
    h(8pt)
    }
    text(size:8pt, style:"italic", fill:MUT)[#tr]
    h(8pt)
    hb(he, size:11pt)
    if en != "" { h(8pt); text(size:7.5pt, fill:MUT)[— #en] }
  }); v(4pt)
}
// marker pointing to the back-of-book Seasonal Insertions section
// FONT-1 / R-0803-160,-171. The seasonal mark is DRAWN, not typed. U+2726 BLACK FOUR
// POINTED STAR is in none of the ten faces in build/fonts, so Typst resolved it from
// whatever the compiling machine happened to have — DejaVu Sans Bold in the shipped
// dist/, GNU FreeSans in the Cowork sandbox, NewCM Math with system fonts off. Three
// builds of one commit, three different stars, three different line widths. Drawing it
// removes the dependency instead of chasing it: nothing here can fall back.
// Geometry is Daniel's, taken on a rendered proof against the DejaVu glyph the book
// prints today (R-0803-171): 6.2pt across, inner radius half the outer.
#let _starmark(sz, col) = {
  let R = sz/2
  let ri = R*0.50
  let pts = ()
  for k in range(8) {
    let a = 90deg*(k/2)
    let rad = if calc.rem(k,2)==0 { R } else { ri }
    pts.push((R + rad*calc.cos(a), R - rad*calc.sin(a)))
  }
  box(baseline: 0.5*sz - 0.30*sz, polygon(fill: col, stroke: none, ..pts))
}
// The mark as a standalone glyph, for prose that POINTS AT it rather than carries it.
// Content files call this, never _starmark.
#let seasonstar() = _starmark(6.2pt, GOLDD)
#let seasonmark(s)=text(size:7.5pt, fill:GOLDD, weight:"bold")[#seasonstar()#h(0.16em)#s]

// ---------------- alternate track (MM-3a, 2026-07-26) -------------------------
// A labelled fork in the service: two FULL liturgical tracks printed inline, each
// inside its own boundary. Ruled by MM-3a for the machzor's Yotzer Or — Rosh
// Hashanah morning is Shabbat at most one year in four, and the Shabbat track
// carries El Adon, which is SUNG, so it cannot sit behind a "turn to page NN"
// pointer. Neither existing device fits: #seasonal is a one-line gold hairline
// (sized for mashiv haruach), #seasonmark is a back-matter pointer. Reusable
// wherever a Shabbat/weekday fork recurs, which in a machzor is often.
//
// Grammar: the label rides ON a DOTTED dark-gold rule that opens the track, and a
// mirrored rule closes it carrying "END <label>" at the outer end. Nothing inside is
// re-set or indented — #stanza's Hebrew-right/translit-left column geometry is
// untouched, which is the whole reason the boundary is drawn around the track rather
// than through it. Two adjacent tracks read:
//   [ON A WEEKDAY ·············· ] … [ ·············· END ON A WEEKDAY]
//
// R-0803-248.1 (2026-08-14) — ONE device, Code's layout call inside the ruling, closing
// three findings that all named the same failure from different seats:
//   · P2-LITURGY-MZ-504 (gates_print) and P2-SKEPTIC-MZ-503: the label printed ONCE, at
//     the head. The Shabbat track runs four pages (El Adon's whole acrostic); on the
//     three years in four when Rosh Hashanah is not Shabbat, a room reading the weekday
//     track had no printed instruction to skip and no marker where the common text
//     resumed. Both drafted an end-tag; MZ-504's right-hand placement is taken, because
//     a tag at the outer end reads as a bracket closing rather than a new heading.
//   · P2-TYPO-MZ-505 (HIGH): the OPENING rule was `0.7pt + GOLD` at 100% — byte-identical
//     in weight, colour and width to startprayer's unit rule, so the fork read as a new
//     prayer heading; and the old 12% centred close was near-identical to the footnote
//     separator and to engn-near's rule. Dotted GOLDD at both ends is a rule this book
//     draws nowhere else, which is the whole point: the reader can learn it.
// `short:` exists because R-0803-248.2 lengthens the weekday label to "When Rosh Hashanah
// falls on a weekday" (P2-LEVSHALEM-MZ-510) and "END WHEN ROSH HASHANAH FALLS ON A
// WEEKDAY" is not a tag. It defaults to `label`, so every other call is unchanged.
//
// Feed: emitted as a `rubric` block, which is what it is semantically — an
// instruction about which text this room says today. A dedicated `track` block
// type would need a validate_feed.py schema bump plus a golden re-baseline, and
// the only volume with a golden fixture (the evening book) never forks. The
// closing rule is deliberately print-only.
// R-0803-448(3) (Daniel, 2026-08-17): track() stays, ONLY for multi-block calendar forks,
// and is visually harmonized to the conditional register's family — same eyebrow face
// (bold letterspaced small caps) and same ink (MUT tag over a FAINT rule) as
// conditional(). Its open/close bracket structure is kept: that structure is the whole
// reason it survives, since a fork spanning several blocks needs a close the reader can
// see. Metrics are untouched (7pt tag, 0.7pt rule), so nothing repaginates; only the ink
// moves, which also returns this gold to convergence marks and chatimah.
#let _trackrule() = line(length:100%, stroke:(paint:FAINT, thickness:0.7pt, dash:"dotted"))
#let _tracktag(s) = text(size:7pt, tracking:2pt, fill:MUT, weight:"bold")[#upper(s)]
#let track(label, body, short: none)={
  feed-mark((type:"rubric", text:label))
  v(4pt)
  // R-0803-250.3, found on the render: the opening tag must never be the last thing on a
  // page. Bracketing Psalms 92/93 left "ON SHABBAT" alone at the foot of the previous leaf
  // while the psalm it governs began overleaf. `sticky` is the book's own answer to this —
  // startprayer's heading block already carries it.
  block(width:100%, breakable:false, sticky:true, grid(columns:(auto, 1fr), column-gutter:7pt, align:horizon,
    _tracktag(label), _trackrule()))
  v(4pt)
  body
  v(1pt)
  block(width:100%, breakable:false, grid(columns:(1fr, auto), column-gutter:7pt, align:horizon,
    _trackrule(), _tracktag("end " + if short == none { label } else { short })))
  v(5pt)
}

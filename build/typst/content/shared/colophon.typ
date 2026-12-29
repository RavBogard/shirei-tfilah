#import "../../book.typ": *
// Colophon — promoted to shared/ by R-0803-18. The book's final page in all three
// volumes. Book furniture, not liturgy: no startprayer, no rail unit, no feed mark,
// no AR-3 id, so it adds nothing to required-units, the content floor or check_spread.
// EVERY DEFAULT BELOW IS THE EVENING'S EXACT BYTES — `#colophon()` is a no-op there.
// The creation-credit paragraph must survive forks (LICENSE.md, CC BY-NC-SA) — keep it.
//
// R-0803-242 item 1 (2026-08-14), finding P2-SKEPTIC-EV-501 + 6 independents: the
// healing paragraph used to be a hand-set string at each of the three call sites, so
// a licensed build printed the Friedman/Setel setting while all three colophons said
// it "is not printed here". It is now DERIVED from the same generated selectors that
// choose the healing unit (build/select-mi-shebeirach.sh) — read, never declared, so
// it cannot go stale. Call sites now say only WHICH selector governs their volume's
// healing unit, which is a structural fact about the file graph and not a licensing
// state: "mi-shebeirach" = the evening's own unit selector (shirei-shabbat-FULL.typ
// includes content/shared/mi-shebeirach.typ); "verses" = the verses selector that
// shared/torah-service-body.typ includes, which is how Shacharit and the machzor
// reach the healing text.
#let _lane(path) = if read(path).contains("-local.typ") { "licensed" } else { "public" }
// The evening reaches the licensed text through BOTH selectors: mi-shebeirach.typ
// picks the licensed wrapper, and the wrapper then includes mi-shebeirach-verses.typ.
// A local wrapper over public verses still prints the classical formula.
#let healing-lane(via) = if via == "verses" {
  _lane("mi-shebeirach-verses.typ")
} else if _lane("mi-shebeirach.typ") == "licensed" {
  _lane("mi-shebeirach-verses.typ")
} else {
  "public"
}
// R-0803-268 mechanics: one gap value for the whole page (was six 12pts).
#let CGAP = 9pt
#let colophon(
  title: [#emph[Shirei Shabbat] (#emph[Songs of Shabbat])],
  made: [was created by Rabbi Daniel Bogard of Central
    Reform Congregation, St. Louis: liturgy curated and arranged, translations,
    transliterations, teaching notes, and design.],
  series: none,
  // stands on. none-defaulted, so #colophon() is still a no-op in the evening.
  standing-on: none,
  printing: none,
  gap: CGAP,
  lead: 0.78em,
  care: none,
  thanks: none,
  home: none,
  art-credit: none,
  ragged: false,
  healing-via: "mi-shebeirach",
  licensed-hedge: true,
  // siddurim byte-identical; the machzor passes "machzor" so its sources sentence and
  // its making paragraph both say what the reader is holding.
  self-noun: "siddur",
  making-open: [This is, as far as we can tell, the first siddur that was coded rather
    than merely edited.],
  making-public: [The complete source and the record of every decision are public.],
  making-close: [build a siddur of their own from it],
  // sentence used to be a whole prose string each volume hand-wrote, and in the licensed
  // lane it said "Translations and transliterations are original to this siddur" on the
  // same page as a paragraph crediting the Mi Shebeirach to Debbie Friedman and Drorah
  // Setel — the two sentences disagreed about AUTHORSHIP, not just copyright. The
  // sentence is now COMPOSED, and its healing carve-out is DERIVED from the same
  // healing-lane() the paragraph below uses, so the two can never drift again.
  //   sources-lead   — the volume's own Hebrew-provenance sentence.
  //   sources-except — carve-outs the volume knows about (e.g. the machzor's RJPS
  //                    readings). The healing carve-out is NOT passed: it is derived.
  // sentence is true of both lanes without either lane naming the other's contents.
  sources-lead: [Hebrew texts follow the Masoretic text and standard siddurim, verified against
    Sefaria, with emendations this book names where they occur.],
  sources-except: (),
  sources-both: (),
  grant-except: auto,
  making-trim: false,
  ai-gloss: true,
) = {
  // V4/V5: the last service's rail stops here.
  railoff.update(true)
  pagebreak()
  v(0.3in)
  eyebrow("Colophon"); v(10pt)
  line(length:100%, stroke:1pt+GOLD); v(16pt)
  set par(leading: lead, justify: not ragged)
  text(size:if LPMODE {16pt} else {10.5pt})[
    #title #made Communities are welcome to adapt this
    book for their own use under CC BY-NC-SA 4.0; adaptations must retain this credit.
    #if grant-except != auto [#grant-except] else if sources-except.len() > 0 [The Torah and Haftarah translations are not covered by
      that grant; they remain under their own license (see below) and must be cleared
      separately, or replaced.]
  ]
  if standing-on != none { v(gap); text(size:if LPMODE {16pt} else {10.5pt})[#standing-on] }
  if series != none { v(12pt); text(size:if LPMODE {16pt} else {10.5pt})[#series] }
  v(gap)
  {
    // The healing carve-out is derived, never declared — same rule as the paragraph below.
    let excepts = sources-except
    if healing-lane(healing-via) == "licensed" {
      excepts.push([the words of the Mi Shebeirach for healing, by Debbie Friedman and
        Drorah Setel])
    }
    text(size:if LPMODE {16pt} else {10.5pt})[
      #sources-lead Translations and transliterations are original to this #self-noun#{
        if sources-both.len() > 0 {
          [, except ] + sources-both.join([; ], last: [; and ]) + if excepts.len() > 0 {
            (if licensed-hedge { [; and, in licensed printings, ] } else { [; and ] }) + excepts.join([; ], last: [; and ])
          }
        } else if excepts.len() > 0 {
          [, except ] + excepts.join([; ], last: [; and ]) + [, in licensed printings]
        }
      }.
    ]
  }
  v(gap)
  if healing-lane(healing-via) == "licensed" {
    text(size:if LPMODE {16pt} else {10.5pt})[
      The prayer for healing is sung to the Mi Shebeirach of Debbie Friedman and Drorah
      Setel (written 1987; © 1988), printed here by license. That setting is not covered
      by the CC BY-NC-SA grant above and may not be reproduced under it.
    ]
  } else {
    text(size:if LPMODE {16pt} else {10.5pt})[
      The prayer for healing prints the classical Mi Shebeirach. Many communities sing it
      instead to the setting of Debbie Friedman and Drorah Setel (written 1987; © 1988),
      which is under copyright and is not printed here; it may be licensed from its rights
      holders, or a community may set its own words in its place.
    ]
  }
  v(gap)
  text(size:if LPMODE {16pt} else {10.5pt})[
    Set in David Libre and Ezra SIL (Hebrew) and Libertinus Serif (English), each under
    the SIL Open Font License.
  ]
  if art-credit != none { v(gap); text(size:if LPMODE {16pt} else {10.5pt})[#art-credit] }
  v(gap)
  // (DRAFT-PACKET-ADDENDUM.md §2R). It replaces the old "Typeset in Typst…" block
  // whole; Typst is still credited, inside the sentence that explains what it is.
  // Wrapping and the #emph on the URL are the only Code decisions here.
  if making-trim {
  text(size:if LPMODE {16pt} else {10.5pt})[
    #making-open Every page of it lives as source code in a typesetting language called
    Typst, compiled fresh every time a single word changes. Rabbi Daniel Bogard made every
    decision in these pages (liturgy, translation, Hebrew) and read every page; his
    partner in the coding was Claude#if ai-gloss [, an AI,] else [,] which drafted, checked, measured, typeset, and
    kept the minutes of every ruling. #if home == none [The complete source and the record of every decision
    are public, at #emph[github.com/RavBogard/shirei-shabbat-siddur], where anyone may
    read how this book was made, send corrections, or #making-close.] else [#making-public Begin at #emph[#home], where anyone may read how this
    book was made or #making-close.]
  ]
  } else {
  text(size:if LPMODE {16pt} else {10.5pt})[
    #making-open Every page of it — the Hebrew, the transliteration, the translations,
    the gold lines — lives as source code in a typesetting
    language called Typst, and the whole book is compiled from that source the way
    software is built, fresh every time a single word changes. Rabbi Daniel Bogard made
    every decision in these pages — every question of liturgy, translation, and Hebrew —
    and read every page; his partner in the coding was Claude, an AI (primarily its
    Fable 5 and Opus models), which drafted, checked, measured, typeset, and kept the
    minutes of every ruling. All of it is public: the complete source, and the record of
    every decision and its reasons, live at
    #emph[github.com/RavBogard/shirei-shabbat-siddur], where anyone may read how this
    book was made, send corrections, or #making-close.
  ]
  }
  if thanks != none { v(gap); text(size:if LPMODE {16pt} else {10.5pt})[#thanks] }
  if care != none { v(gap); text(size:if LPMODE {16pt} else {10.5pt})[#care] }
  if printing != none { v(gap + 3pt); text(size:if LPMODE {16pt} else {10.5pt})[#printing] }
  v(1fr)
}

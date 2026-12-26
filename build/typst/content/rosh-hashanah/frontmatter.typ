#import "../../book.typ": *
// R-0803-501(1): the five service labels have ONE definition, in the edition manifest, and this file is
// one of its two consumers (the other is the five title leaves in shirei-tshuvah-FULL.typ).
// ===================== TITLE PAGE =====================
// FIRST-DRAFT copy from planning/rosh-hashanah/FRONTMATTER-DRAFT.md (R2-5).
// RH-NAME-NOTE: "Shirei Tshuvah"/"Shirei Tfilah" are proper names — NOT glossed
#{
  set align(center)
  v(1fr)
  context text(size:9.5pt, tracking:3pt, fill:GOLDD, weight:"bold")[#upper(ss-edition.get().at("footer-series"))]
  v(18pt)
  text(font:"David Libre", lang:"he", dir:rtl, size:44pt, weight:"bold", fill:GOLD)[שִׁירֵי תְּשׁוּבָה]
  v(12pt)
  text(size:34pt, weight:"bold", fill:TWID)[Shirei Tshuvah]
  v(22pt); line(length:28%, stroke:1pt+GOLD); v(20pt)
  text(size:12.5pt, fill:INK)[A machzor for Rosh Hashanah]
  v(4pt)
  text(size:10.5pt, style:"italic", fill:MUT)[both days — evening through Havdalah]
  v(14pt)
  text(size:12.5pt, fill:INK)[Rabbi Daniel Bogard, editor]
  v(4pt)
  text(size:10.5pt, fill:MUT)[Central Reform Congregation · St. Louis]
  v(4pt)
  context text(size:8.5pt, style:"italic", fill:MUT)[#ss-edition.get().printing.full]
  v(1fr)
  text(size:8.5pt, style:"italic", fill:MUT)[One of the #emph[Shirei Tfilah] books. Adapted from #emph[Shirei Shabbat].]

  // translations (licensed lane). Landed HERE because the shared colophon's
  // per-edition params are passed from shirei-tshuvah-FULL.typ — the assembly
  // agent's surface; its `sources:` line ("Translations … are original to this

  // this line prints in BOTH lanes; in the public fallback the readings print
  // house excerpts, so the wording credits the licensed edition explicitly —
  // WAVE-SH.
  v(6pt)
  text(size:8.5pt, style:"italic", fill:MUT)[In licensed printings, Torah and Haftarah translations are from THE JPS TANAKH: Gender-Sensitive Edition (Jewish Publication Society, 2023), via Sefaria, CC BY-NC. The CC BY-NC-SA grant below covers this book’s own text, not material licensed from others.]
  v(0.4in)
}
#pagebreak()

// ===================== CONTENTS =====================
// R-0803-394(1), Wave D, VARIANT C2: the contents list alone moves to directly after the
// title page; the 'What the page is telling you' legend STAYS in the How-to-use block,
// where it belongs editorially and where it goes on absorbing that section's continuation
// leaf. Folios are still #folio-of(id).
#{
// AUTO-GENERATED FOLIOS: every number below is #folio-of(id) — the SAME
// <ss-unit>-mark query book.typ's own folio-of() (used book-wide for printed
// cross-references, e.g. "see p. X") and sectionopener()'s own compact item grid
// (unit-folio) already use. Nothing here is hand-typed; a repagination changes
// these automatically on the next compile. The 17 ids are the book's own
// sectionopener(...) id: values, unchanged, from shirei-tshuvah-FULL.typ.
v(0.2in)
eyebrow("In this book"); v(6pt)
text(size:25pt, weight:"bold", fill:TWID)[Contents]
v(10pt); line(length:100%, stroke:1pt+GOLD); v(16pt)
set par(leading:0.7em)
// R-0803-501(2) (Daniel, 2026-08-21): THE CONTENTS GOES TWO-LEVEL. The five SERVICES
// sit flush-left in a heavier treatment; each service's SECTIONS indent beneath it. The
// row population is UNCHANGED -- 17 rows, same order, same ids -- so this is a change of
// rank, not of content: any proposal to add or drop a row is a future sitting.
//
// WHAT THE NESTING FIXES. "Candle Lighting" is a startprayer sub-unit that had been
// printing at the same rank as a whole movement; indented under Ma'ariv its false rank
// resolves. And the two names that print TWICE -- "Sh'ma & Its Blessings" and
// "Concluding", once in the evening and once in the morning -- are now disambiguated by
// their parent instead of by a qualifier nobody wanted.
//
// The five service labels are read from SERVICE-LABELS in the edition manifest, the ONE
// definition these rows share with the five title leaves (R-0803-501(1)).
for (n, (kind, label, tocid)) in (

  // morning already has, so the post-rename duplicate rows (Sh’ma & Its Blessings,
  // Concluding — one pair evening, one pair morning) each sit under the service that

  // at the same id as the section-0 row below it, which IS the folio the service
  // begins on (the morning’s header row has a divider page of its own to point at;
  // the evening has none, and adding one is not this order).


  ("service", "Ma’ariv · Rosh Hashanah Evening", "erev-maariv@rh1-maariv"),

  // its own — the standalone Erev opener leaf — so the service-header row points at the
  // leaf and the first unit row points at the unit, exactly as the morning pair does.
  ("section", "Candle Lighting", "erev-maariv.in-preparation@rh1-maariv"),
  ("section", "Sh’ma & Its Blessings", "emaariv-shma@rh1-maariv"),
  ("section", "Amidah", "emamidah@rh1-maariv"),
  ("section", "Concluding", "econcluding@rh1-maariv"),
  ("section", "Kiddush", "ekiddush@rh1-maariv"),
  ("service", "Shacharit · Rosh Hashanah Morning", "shacharit-divider@rh-shacharit"),
  ("section", "Morning Blessings", "awakening@rh-shacharit"),
  ("section", "P’sukei D’zimra", "psukei@rh-shacharit"),
  ("section", "Sh’ma & Its Blessings", "shma@rh-shacharit"),
  ("section", "The Amidah", "amidah@rh-shacharit"),
  ("section", "Torah Service", "torah@rh-shacharit"),
  ("section", "The Shofar Service", "shofar@rh-musaf"),
  ("section", "Concluding", "concluding@rh-shacharit"),
  ("service", "Mincha · Rosh Hashanah Afternoon", "mincha@rh1-mincha"),
  ("service", "Havdalah · Rosh Hashanah’s End", "havdalah@rh-havdalah"),
).enumerate() {
  let folio = text(size:10.5pt, fill:GOLDD, weight:"bold")[#folio-of(tocid)]
  if kind == "service" {
    // a little air ABOVE each service, so the groups read as groups -- but not before
    // the first one, which already sits under the gold rule.
    if n > 0 { v(7pt) }
    grid(columns:(1fr, auto), column-gutter: 10pt,
      text(size:10.5pt, fill:TWID, weight:"bold", tracking:0.3pt)[#label], folio)
    v(3.5pt)
  } else {
    grid(columns:(1fr, auto), column-gutter: 10pt,
      pad(left:14pt, text(size:10.5pt, fill:INK)[#label]), folio)
    v(4.5pt)
  }
}
}
#pagebreak()

// ===================== WELCOME (page one of two) =====================
#{
  v(0.08in)
  eyebrow("Welcome"); v(3pt)
  text(size:25pt, weight:"bold", fill:TWID)[Editor's Note]
  v(-10pt); line(length:100%, stroke:1pt+GOLD); v(8pt)
  set par(leading:0.80em, justify:true, first-line-indent:(amount: 14pt, all: true))
  set block(spacing: 2pt)
  set par(spacing: 2pt)
  text(size:11pt)[
    This is a machzor (a High Holy Day prayerbook) for the days the tradition calls the
    birthday of the world, #emph[HaYom Harat Olam].#footnote[#emph[HaYom Harat Olam]: pages
    #folio-of("shofar.hayom-harat-olam@malchuyot"),
    #folio-of("shofar.hayom-harat-olam@zichronot"), and
    #folio-of("shofar.hayom-harat-olam@shofarot").] Everything you need is on the
    page in front of you: Hebrew, transliteration, and a brand-new translation of the
    liturgy. The goal was a book that felt traditionally radical, and accessible to folks
    whether you have done this your whole life or are walking through these Days of Awe for
    the first time.
  ]
  v(10pt)
  text(size:11pt)[
    This machzor is a post-denominational book: it pulls from Ashkenazi and Eidot HaMizrach
    communities just as freely as it pulls from Reform and Conservative practice. A great
    prayerbook is a tool, and the goal here was to build one that would feel like home
    whether you grew up Reform or Orthodox, in another tradition entirely or in no tradition
    at all.
  ]
  v(10pt)
  text(size:11pt)[
    As a general rule, the Hebrew in this book tends toward the traditional, and the English
    toward the literal for pieces taken from the Tanakh and the interpretive for the central
    pieces of the liturgy.
  ]
  v(10pt)
  text(size:11pt)[
    We each walk into the holidays with our own conception of God, or with none at all. For
    some of us, God is just another word for the unknowable Truth of Creation; for others,
    God is more traditional, more personal and approachable; and for many of us (according
    to the surveys, at least), humanistic language feels the most comfortable and authentic.
    So this book varies how it names the Divine, from the Eternal and the Holy One to HaShem
    and simply You, with the goal being that each of us should be able to see ourselves
    within the text.
  ]
  v(10pt)
  text(size:11pt)[
    The High Holy Days ask a lot of us: to look honestly at the year behind and the year
    ahead, at who we've been and who we still might be. This book doesn't try to make that
    easy. It tries to make it shared, giving the hardest questions room and a community to
    hold them with.
  ]
  v(10pt)
  text(size:11pt)[
    #emph[Shana tova] — may this be a good year for us all, and may we all be written into
    the Book of Life for goodness, for blessing, and for peace.
  ]
}
#pagebreak()

// ===================== HOW TO USE THIS MACHZOR (page two of two) =====================
//
//
//
//
#{
  v(0.2in)
  text(size:25pt, weight:"bold", fill:TWID)[How to use this machzor]
  v(10pt); line(length:100%, stroke:1pt+GOLD); v(10pt)
  set par(leading:0.58em, justify:false)
  set block(spacing: 2pt)
  set par(spacing: 2pt)

  // ---------------------------------------------------------------- the band:
  context {
    let ed = ss-edition.get()
    let outer-right = calc.even(here().page())
    let bw = if BLEED { BLEEDW } else { 0pt }
    let LBLW = 1.22in

    // ---- the state the facsimile is pinned to, READ FROM THE MANIFEST ----
    let SEC = 7
    let UNIT = 3
    let sec = ed.units.at(SEC)
    let svcs = ed.at("services", default: none)
    let svcname = if svcs != none and service-of(ed, SEC) != none {
      svcs.at(service-of(ed, SEC)).name } else { "" }
    let sl = rail-seclist(ed, SEC)
    let pos = sl.position(i => i == SEC)
    let above = sl.slice(calc.max(0, pos - 2), pos)
    let below = sl.slice(pos + 1, calc.min(sl.len(), pos + 3))
    let cap = ed.captions.at(sec.units.at(UNIT), default: "")

    // ---- facsimile parts, at rail-render's own metrics ----
    let RINS = (left: if outer-right {7pt} else {RAILPAD},
                right: if outer-right {RAILPAD} else {7pt})
    let ral = if outer-right { left } else { right }
    let fx-service = block(width:RAILW, inset:RINS,
      align(ral, text(size:8.5pt, weight:"bold", fill:GOLDD, tracking:1pt)[#upper(svcname)]))
    let fx-collapsed(s) = block(width:RAILW, inset:RINS,
      align(ral, text(size:6.8pt, fill:MUT, tracking:0.6pt)[#upper(s)]))
    let fx-tab(s) = block(width:RAILW, spacing:0pt,
      move(dx: if outer-right {bw} else {-bw},
        align(if outer-right {right} else {left},
          rect(fill:TWID, width:RAILW + bw, inset:(y:4.5pt,
              left: if outer-right {7pt} else {RAILPAD + bw},
              right: if outer-right {RAILPAD + bw} else {7pt}),
            align(ral,
              text(size:7.2pt, weight:"bold", fill:PARCH, tracking:0.6pt)[#upper(s)])))))
    let fx-unit(u, lit) = block(width:RAILW, inset:RINS,
      align(ral, if lit {
        box(grid(columns:2, column-gutter:4pt, align:horizon,
          if outer-right { rect(fill:GOLD, width:2.2pt, height:0.95em) }
          else { text(size:7pt, weight:"bold", fill:TWID)[#u] },
          if outer-right { text(size:7pt, weight:"bold", fill:TWID)[#u] }
          else { rect(fill:GOLD, width:2.2pt, height:0.95em) }))
      } else { text(size:7.5pt, fill:MUT)[#u] }))
    let fx-cap(s) = block(width:RAILW, inset:RINS,
      align(ral, stack(spacing:5pt,
        line(length:0.45in, stroke:0.6pt+GOLD),
        text(size:7pt, style:"italic", fill:MUT)[#s])))

    // ---- a connector label: tiny italic, with a short gold leader toward the rail ----
    let L(s) = {
      let t = text(size:6.3pt, style:"italic", fill:MUT)[#s]
      let r = line(length:11pt, stroke:0.5pt+GOLD)
      if outer-right { align(right + horizon, box(grid(columns:(auto,auto),
        column-gutter:4pt, align:horizon, t, r))) }
      else { align(left + horizon, box(grid(columns:(auto,auto),
        column-gutter:4pt, align:horizon, r, t))) }
    }
    let sp(h) = box(height:h)          // a spacer row
    let R(lbl, body) = if outer-right { (lbl, body) } else { (body, lbl) }

    let facsimile = grid(
      columns: if outer-right { (LBLW, RAILW) } else { (RAILW, LBLW) },
      column-gutter: 5pt, row-gutter: 4.6pt, align: horizon,
      ..R(L[the service you’re in], fx-service),
      ..R([], sp(2pt)),
      ..R([], fx-collapsed(ed.units.at(above.at(0)).name)),
      ..R(L[the sections of the service], sp(4pt)),
      ..R([], fx-collapsed(ed.units.at(above.at(1)).name)),
      ..R([], sp(2pt)),
      ..R(L[the section you’re in glows], fx-tab(sec.name)),
      ..R([], sp(2pt)),
      ..R(L[everything inside it], fx-unit(sec.units.at(0), false)),
      ..R([], fx-unit(sec.units.at(1), false)),
      ..R([], fx-unit(sec.units.at(2), false)),
      ..R(L[exactly where you are], fx-unit(sec.units.at(3), true)),
      ..R([], fx-unit(sec.units.at(4), false)),
      ..R([], fx-unit(sec.units.at(5), false)),
      ..R([], fx-unit(sec.units.at(6), false)),
      ..R([], sp(3pt)),
      ..R([], fx-collapsed(ed.units.at(below.at(0)).name)),
      ..R([], sp(4pt)),
      ..R([], fx-collapsed(ed.units.at(below.at(1)).name)),
      ..R([], sp(2pt)),
      ..R(L[what’s happening now], fx-cap(cap)),
    )

    // ---- the closed book's fore edge, small ----
    let staircase = box(width:46pt, height:50pt, {
      place(top + (if outer-right {left} else {right}),
        rect(fill:PARCH, stroke:0.5pt+FAINT, width:34pt, height:50pt))
      let tab(dy, cur) = place(top + (if outer-right {right} else {left}), dy:dy,
        rect(fill: if cur {TWID} else {MUT}, width:16pt, height:4pt))
      tab(5pt, false); tab(16pt, false); tab(27pt, true); tab(38pt, false)
    })

    // ---- the prose column ----
    let prose = {
      text(size:9.5pt)[*The rail* runs down the outer edge of every page, and it is the
        map. Read it top to bottom: which service, which section, which prayer — and, at
        the foot, what is happening right now.]
      v(7pt)
      grid(columns:(1fr, auto), column-gutter:10pt, align:(top, top),
        text(size:9.5pt)[*Closed, the book wears a staircase.* Each section’s tab sits a
          little lower than the one before it, so you can find today’s service from the
          fore edge without opening the book.],
        staircase)
      v(7pt)
      text(size:9.5pt)[#eyebrowsm("All") #text(fill:MUT)[·] #eyebrowsm("Leader") — whose
        voice it is. Where nothing is marked, the room decides.]
      v(5pt)
      text(size:9.5pt)[*A small raised ° marks the word where some of us bow.*]
      v(2pt)
      pad(left:9pt, text(size:11pt, style:"italic",
        fill:rgb("#4a4a52"))[Va’anachnu °kor’im umishtachavim…])
      v(5pt)
      text(size:9.5pt)[*A slash offers two wordings* — of gender, or of language. Say the
        one that is yours.]
      v(2pt)
      pad(left:9pt, text(size:11pt, style:"italic",
        fill:rgb("#4a4a52"))[Modah / Modeh / Modet ani l’fanecha…#h(14pt)#box[…hakol/meitim…]])
      v(5pt)
      text(size:9.5pt)[*Day 1* and *Day 2* name the readings; a dotted rule opens and
        closes a passage said only on some days.]
      v(3pt)
      block(width:100%, breakable:false, {
        grid(columns:(auto, 1fr), column-gutter:7pt, align:horizon,
          text(size:7pt, tracking:2pt, fill:MUT, weight:"bold")[#upper("On Shabbat")],
          line(length:100%, stroke:(paint:FAINT, thickness:0.7pt, dash:"dotted")))
        v(3pt)
        align(center, text(size:9pt, style:"italic", fill:MUT)[the words said only then])
        v(3pt)
        grid(columns:(1fr, auto), column-gutter:7pt, align:horizon,
          line(length:100%, stroke:(paint:FAINT, thickness:0.7pt, dash:"dotted")),
          text(size:7pt, tracking:2pt, fill:MUT, weight:"bold")[#upper("end on Shabbat")])
      })
      v(6pt)
      text(size:9.5pt)[*A small gold numeral*#footnote[Like this. A note carries what the
        line above it could not hold — history, a word, where a custom began. None of them
        is required; they wait until you look down.] sends you down to a note at the foot
        of the page: the book’s teaching voice, never an instruction.]
    }

    move(dx: if outer-right {0pt} else {-MARGIN-OUT},
      block(width: 100% + MARGIN-OUT, breakable:false,
        grid(columns: if outer-right { (1fr, LBLW + RAILW + 5pt) }
                      else { (LBLW + RAILW + 5pt, 1fr) },
          column-gutter:12pt, align:(top, top),
          ..(if outer-right { (prose, facsimile) } else { (facsimile, prose) }))))
  }

  v(5pt)
  // ---------------------------------------------------------------- full width
  text(size:9.5pt)[*A line in gold is a prayer’s seal* — the #emph[chatimah]. Wherever
    you have got to on the page, come back in at the gold; we turn the page together.]
  v(4pt)
  grid(columns:(1fr,1.05fr), column-gutter:18pt, align:(left+top, right+top),
    [#set par(leading:0.8em)
     #text(size:11pt, style:"italic", weight:"semibold",
       fill:GOLDD)[Baruch ata Adonai, oseh hashalom.]],
    [#hb("בָּרוּךְ אַתָּה יְיָ, עֹשֶׂה הַשָּׁלוֹם.", fill:GOLDD, weight:"medium")])
  v(7pt)
  text(size:9.5pt)[*Here are a few notes on transliteration.* Three
    things: #emph[ch] is a breath at the back of the throat, the sound in #emph[Bach] —
    #emph[Baruch]. #emph[tz] is the #emph[ts] at the end of #emph[cats], said all at once —
    #emph[tzedaka]. The small raised mark is a half-vowel, barely a beat — #emph[b’racha].
    Hebrew leans on the last syllable. Nobody is listening for mistakes.]
  v(6pt)
  text(size:9.5pt)[*The Torah and Haftarah are set in a second Hebrew face* — it carries
    the cantillation marks, the small signs that tell the reader how to chant.
    #h(4pt)#hb("שְׁמַע", size:12pt)#h(3pt)#text(size:8pt, style:"italic",
    fill:MUT)[plain]#h(7pt)#hbt("שְׁמַ֖ע", size:12pt)#h(3pt)#text(size:8pt, style:"italic",
    fill:MUT)[chanted]]
  v(6pt)
  text(size:9.5pt)[*The book holds more than we do in one sitting* — follow the leader.
    Four things need a minyan of ten: Bar’chu, the K’dushah, the Kaddishim, the Torah
    service.]
}
#pagebreak()

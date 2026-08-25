#import "../../book.typ": *
// ============================================================================
// BACK MATTER · "The Full P'sukei D'zimra" — the compressed 19-unit reserve
// (R-0803-21 §4 · R-0803-22 §3 · R-0803-53 · R-0803-61 · R-0803-111).
// Rail-only section (beyond opener-count), after Hallel & Kiddush. Every unit is
// a REFERENCE into shared/psukei-reserve.typ with compact: true (no English
// blocks, no footnotes) plus the ruled one-sentence lifeline (R-0803-53,
// verbatim). ids take the reserve. prefix (R-0803-61); order is the canonical
// Ashkenaz Shabbat spine (R-0803-111), NOT the file's practice-encoded order.
// COMPRESSION, pinned in ABSOLUTE pt (R-0803-22 §5): Hebrew stays 14.5pt (hb()
// hard-codes it) and transliteration stays 10pt (stanza() hard-codes it); what
// tightens is paragraph leading (5.5pt) and inter-block spacing (6.5pt), set on
// the section block below — stated honestly: the em-recipe the sitting sampled
// could not reach the absolute sizes either.
// ============================================================================
#import "../shared/psukei-reserve.typ": nm, baruch-sheamar, hodu-davids-song, mizmor-shir, ashrei, psalm-146, psalm-147, psalm-148, psalm-149, psalm-150, yehi-chevod, az-yashir, nishmat-kol-chai, shochein-ad, yishtabach, psalm-100, psalm-91, psalm-92, psalm-93, psalm-84

#pagebreak(weak: true)
#v(0.2in)
#xref-anchor("full-psukei")
#feed-mark((type:"section-head", en:"The Full P’sukei D’zimra"))
#text(size:22pt, weight:"bold", fill:TWID)[The Full P’sukei D’zimra]
#v(6pt); #line(length:100%, stroke:1pt+GOLD); #v(10pt)
// R-0803-53 §C intro, verbatim (its bold head names the section in English).
#text(size:10.5pt, style:"italic", fill:MUT)[#text(weight:"bold", fill:TWID)[The Full Verses of Song] — Everything the tradition sets between Baruch She’amar and Yishtabach. The morning service prints the short form; this is the whole of it, for the mornings that want more. Printed here in Hebrew and transliteration for singing; where a piece is also used in the morning service, its English is at the page given.]
#v(10pt)
// The occasion-indexed mini-TOC (R-0803-53 §C, verbatim; occasion-indexed by
// design — NOT the print order). Every p. NN is a folio-of() call (never a
// hand-typed number), through the xref gate.
#let _toc(name, gloss, target) = block(spacing: 5.5pt, width: 100%,
  grid(columns: (1fr, auto), column-gutter: 10pt, align: (left+top, right+top),
    text(size:9.5pt)[#text(weight:"bold", fill:TWID)[#name] — #text(fill:MUT)[#gloss]],
    text(size:9.5pt, fill:GOLDD)[p. #folio-of(target)]))
#_toc("Az Yashir", [the song at the sea, sung standing on Shabbat Shirah], "reserve.az-yashir@shabbat-shacharit")
#_toc("Psalm 92", [the song for the day of Shabbat], "reserve.psalm-92@shabbat-shacharit")
#_toc("Psalm 93", [the psalm of Friday itself], "reserve.psalm-93@shabbat-shacharit")
#_toc("Psalm 30 · Mizmor Shir", [a song of healing], "reserve.mizmor-shir@shabbat-shacharit")
#_toc("Psalms 146–150", [the closing Halleluyah psalms, said every morning], "reserve.psalm-146@shabbat-shacharit")
#_toc("Psalm 100 · Mizmor l’Todah", [the thanksgiving psalm; omitted on Shabbat and festivals], "reserve.psalm-100@shabbat-shacharit")
#_toc("Psalm 91", [a psalm of shelter; classically at bedtime and in a house of mourning], "reserve.psalm-91@shabbat-shacharit")
#_toc("Psalm 84", [how lovely is Your dwelling], "reserve.psalm-84@shabbat-shacharit")
#_toc("Hodu · Yehi Chevod", [David’s song, and the mosaic of verses], "reserve.hodu-davids-song@shabbat-shacharit")

// ---- the nineteen units, canonical order (R-0803-111), compressed ----------
#{
  set par(leading: 5.5pt, spacing: 6.5pt)
  let S = "The Full P’sukei D’zimra"
  baruch-sheamar(sec: S, id: "reserve.baruch-sheamar@shabbat-shacharit", compact: true,
    lifeline: [#emph[Blessed is the One who spoke, and the world came to be.] Translated on p. #folio-of("psukei.baruch-sheamar@shabbat-shacharit").])
  hodu-davids-song(sec: S, id: "reserve.hodu-davids-song@shabbat-shacharit", compact: true,
    lifeline: [David’s song for the day the ark came home: give thanks, call the Name, tell what God has done — and let the sea roar and the trees sing along.])
  psalm-100(sec: S, id: "reserve.psalm-100@shabbat-shacharit", compact: true,
    lifeline: [The psalm of the thanksgiving offering.])
  mizmor-shir(sec: S, id: "reserve.mizmor-shir@shabbat-shacharit", compact: true,
    lifeline: [A song for surviving something: You lifted me out of the pit, You turned my mourning into dancing.])
  psalm-91(sec: S, id: "reserve.psalm-91@shabbat-shacharit", compact: true,
    lifeline: [#emph[You who sit in the shelter of the Most High.] The core sets the closing oracle, vv. 14–16; translated on p. #folio-of("psukei.psalm-91@shabbat-shacharit").])
  psalm-92(sec: S, id: "reserve.psalm-92@shabbat-shacharit", compact: true,
    lifeline: [#emph[A song for the day of Shabbat.] Translated on p. #folio-of("psukei.psalm-92@shabbat-shacharit").])
  psalm-93(sec: S, id: "reserve.psalm-93@shabbat-shacharit", compact: true,
    lifeline: [The Eternal reigns, robed in majesty. The floods lift their voice; the One on high is mightier than the breakers of the sea.])
  psalm-84(sec: S, id: "reserve.psalm-84@shabbat-shacharit", compact: true,
    lifeline: [A pilgrim’s psalm written from far away — one day there is worth a thousand anywhere else.])
  yehi-chevod(sec: S, id: "reserve.yehi-chevod@shabbat-shacharit", compact: true,
    lifeline: [Verses lifted from across Psalms, Proverbs and Chronicles and set end to end — a prayer assembled rather than written.])
  ashrei(sec: S, id: "reserve.ashrei@shabbat-shacharit", compact: true,
    lifeline: [#emph[Happy are those who dwell in Your house.] Translated on p. #folio-of("psukei.ashrei@shabbat-shacharit").])
  // R-0803-261 / Book §7-108 (P2-SHATZ-MO-523): the reserve’s translation-pointer system
  // had five holes and they were its biggest units — Psalms 146–149 and Az Yashir carried no
  // English and no pointer, because they print nowhere else in this volume. There was never a
  // translation to point AT. The house English for all five already existed in the canonical
  // source and already printed in the machzor; Daniel read it line by line and approved it
  // unchanged (R-0803-261, incl. Az Yashir’s "The One is a warrior" and "Source of freedom").
  // In these five units `compact` gates nothing but the English, so print-English mode is
  // simply compact:false — and the two volumes keep ONE translation rather than two at war.
  psalm-146(sec: S, id: "reserve.psalm-146@shabbat-shacharit", compact: false,
    lifeline: [Praise for as long as I have breath — the psalm sets its own time limit, then spends it.])
  psalm-147(sec: S, id: "reserve.psalm-147@shabbat-shacharit", compact: false,
    lifeline: [Jerusalem rebuilt, the scattered gathered, the wounded bound up — and rain, and grass, and food for the ravens.])
  psalm-148(sec: S, id: "reserve.psalm-148@shabbat-shacharit", compact: false,
    lifeline: [Praise called down from the heights and up from the earth, until the two halves meet.])
  psalm-149(sec: S, id: "reserve.psalm-149@shabbat-shacharit", compact: false,
    lifeline: [Praise from the bed at night, and a two-edged sword by morning.])
  psalm-150(sec: S, id: "reserve.psalm-150@shabbat-shacharit", compact: true,
    lifeline: [#emph[Let everything that breathes praise.] Translated on p. #folio-of("psukei.psalm-150@shabbat-shacharit").])
  az-yashir(sec: S, id: "reserve.az-yashir@shabbat-shacharit", compact: false,
    lifeline: [The song at the sea — the waters stood up like a wall, and Israel sang on the far shore: #emph[Who is like You?]])
  nishmat-kol-chai(sec: S, id: "reserve.nishmat-kol-chai@shabbat-shacharit", compact: true,
    lifeline: [#emph[The breath of all life blesses Your #context nm().] The core sets the short Nishmat; translated on p. #folio-of("psukei.nishmat-kol-chai@shabbat-shacharit").])
  shochein-ad(sec: S, id: "reserve.shochein-ad@shabbat-shacharit", compact: true,
    lifeline: [#emph[You who dwell forever, exalted and holy is that #context nm().] Translated on p. #folio-of("psukei.shochein-ad@shabbat-shacharit").])
  yishtabach(sec: S, id: "reserve.yishtabach@shabbat-shacharit", compact: true,
    lifeline: [#emph[May Your #context nm() be praised forever, our Sovereign.] Translated on p. #folio-of("psukei.yishtabach@shabbat-shacharit").])
}

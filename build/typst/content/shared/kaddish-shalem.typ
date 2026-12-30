#import "../../book.typ": *
// RH-1B-14 (Daniel, Wave 1B): the machzor capitalizes the divine Name in all
// positions; the shipped volumes keep their bytes. Call sites wrap in #context.
// Default false → the evening and Shacharit are byte-identical.
#let nm() = if ss-edition.get().at("divine-caps", default: false) { "Name" } else { "name" }
// New unit (panel v1.1, Wave 5): closes the Amidah section, after Me'ein Sheva,
// before the Concluding opener — Daniel's ruling, 2026-07-08 (Traditionalist
// Dissent). Shared paragraphs copied verbatim from the book's own verified
// Kaddish text (maariv-after.typ's Chatzi Kaddish; concluding-body.typ's
// Mourner's Kaddish) — not retyped from memory. Titkabel verified against
// Sefaria / Siddur Ashkenaz, Kaddish Shalem, before commit.
// Parameterized (approach A, 2026-07-21): exposed as a function so services
// beyond Shabbat-evening (the RH machzor Ma'ariv/Mincha) can #include the SAME
// text under their own section + AR-3 id (RH-BOOK-SCOPE: one text, no drift).
// Defaults reproduce the Shabbat-evening call byte-for-byte.
// RH-1B-11 (#45/#32): the closing footnote named Friday night, which is false at
// the machzor's three placements. Derived 2026-08-20: those three are RH Ma'ariv ×1
// (concluding-maariv-rh), RH Shacharit ×1 (the FULL file's own call), RH Mincha ×1 — the
// count is still three, but the old "RH Ma'ariv ×2" predates R-0803-207 cutting Day 2.
// Exposed as a note:
// parameter on the file's own documented pattern — the DEFAULT is the evening's
// exact bytes, so shabbat-maariv output is unchanged; machzor callers pass their own.
#let kaddish-shalem(
  leila-foot: false,
  sec: "Amidah",
  id: "amidah.kaddish-shalem@shabbat-maariv",
  note: [#emph[Kaddish Shalem], the Full Kaddish, closes a whole service of prayer, and the Half Kaddish a part of one. On Friday night the Full Kaddish follows Me’ein Sheva.],
  // FOLIO-33 BIND. This unit's own startprayer hardcoded `newpage: true`, which is right
  // everywhere it follows running text and wrong where it follows a SECTION OPENER: the
  // break lands immediately after the opener's lockup and leaves that leaf carrying the
  // opener and nothing else (machzor folio 33 / phys 39, the Concluding opener; measured
  // 11.72% ink at the pre-Mishkan tree, and no unit block at all on the page here).
  // "statically, per site" — not by a state flag read in flow, which made the evening
  // volume non-convergent. So this is the measured param pattern: a parameter defaulted
  // TRUE, so every existing call site stays byte-identical, and exactly one passes false.
  newpage: true,
  titkabel-page: false,
  leila-note: none,
  eng-facing: false,
  eng-fit: none,   // (k, gap) for the facing English, as adon-olam takes it
  leader-labels: false,
  tail-over: false,
  gold-answers: false,
) = [
#let _ll = if leader-labels { "Shaliach tzibur" } else { none }
#startprayer("Kaddish Shalem", "קַדִּישׁ שָׁלֵם", sec: sec, newpage: newpage, id: id)

#if gold-answers { answers-cue(); v(if LPMODE {2pt} else {8pt}) }
#answers(on: gold-answers)[#stanza(label: _ll, answers-say("Yitgadal v’yitkadash sh’meh raba. (Amen.) B’alma di v’ra chir’uteh, v’yamlich malchuteh b’chayeichon uvyomeichon uvchayei d’chol beit Yisra’el, ba’agala uvizman kariv, v’imru: Amen.", on: gold-answers),
  answers-say("יִתְגַּדַּל וְיִתְקַדַּשׁ שְׁמֵהּ רַבָּא. (אָמֵן.) בְּעָלְמָא דִּי־בְרָא כִרְעוּתֵהּ וְיַמְלִיךְ מַלְכוּתֵהּ בְּחַיֵּיכוֹן וּבְיוֹמֵיכוֹן וּבְחַיֵּי דְכָל־בֵּית יִשְׂרָאֵל בַּעֲגָלָא וּבִזְמַן קָרִיב וְאִמְרוּ אָמֵן.", on: gold-answers), rows: if gold-answers { ((4, 1, 4, 2, 2, 4, 3, 2), (4, 1, 3, 2, 2, 3, 3, 2)) } else { none })]
#if gold-answers and not LPMODE { v(9pt) }
#answers(on: gold-answers, all: true)[#stanza("Y’he sh’meh raba m’varach l’alam ul’almei almaya.",
  "יְהֵא שְׁמֵהּ רַבָּא מְבָרַךְ לְעָלַם וּלְעָלְמֵי עָלְמַיָּא.", label: "All", rows: if gold-answers { ((4, 3), (4, 3)) } else { none })]
#if gold-answers and not LPMODE { v(9pt) }
#context {
  if ss-edition.get().at("kaddish-doubled", default: false) [
  #stanza("Yitbarach v’yishtabach v’yitpa’ar v’yitromam v’yitnase v’yit’hadar v’yit’aleh v’yit’halal sh’meh d’kudsha b’rich hu, l’eila ul’eila mikol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma, v’imru: Amen.",
    "יִתְבָּרַךְ וְיִשְׁתַּבַּח וְיִתְפָּאַר וְיִתְרוֹמַם וְיִתְנַשֵּׂא וְיִתְהַדָּר וְיִתְעַלֶּה וְיִתְהַלָּל שְׁמֵהּ דְקוּדְשָׁא בְּרִיךְ הוּא, לְעֵלָּא וּלְעֵלָּא מִכָּל בִּרְכָתָא וְשִׁירָתָא, תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא, וְאִמְרוּ אָמֵן.")
  ] else [
  #if leila-foot [
  #answers(on: gold-answers)[#stanza(label: _ll, "Yitbarach v’yishtabach v’yitpa’ar v’yitromam v’yitnase v’yit’hadar v’yit’aleh v’yit’halal sh’meh d’kudsha b’rich hu, l’eila min kol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma, v’imru: Amen.",
    "יִתְבָּרַךְ וְיִשְׁתַּבַּח וְיִתְפָּאַר וְיִתְרוֹמַם וְיִתְנַשֵּׂא וְיִתְהַדָּר וְיִתְעַלֶּה וְיִתְהַלָּל שְׁמֵהּ דְקוּדְשָׁא בְּרִיךְ הוּא לְעֵלָּא מִן־כָּל־בִּרְכָתָא וְשִׁירָתָא תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא וְאִמְרוּ אָמֵן.",
    note: tendays-leila-note("לְעֵלָּא וּלְעֵלָּא מִכָּל", oseh: (if gold-answers and tail-over { none } else { "עוֹשֶׂה הַשָּׁלוֹם" })), note-at: ("l’eila", "לְעֵלָּא", "tendays-leila-shalem"),
    rows: if gold-answers { ((2, 3, 3, 4, 5, 2, 2, 2), (2, 3, 3, 4, 3, 2, 2, 2)) } else { none })]
  ] else [
  #seasonmark[Ten Days: l’eila ul’eila, see p. #folio-of("ten-days-leila")]
  #stanza("Yitbarach v’yishtabach v’yitpa’ar v’yitromam v’yitnase v’yit’hadar v’yit’aleh v’yit’halal sh’meh d’kudsha b’rich hu, l’eila min kol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma, v’imru: Amen.",
    "יִתְבָּרַךְ וְיִשְׁתַּבַּח וְיִתְפָּאַר וְיִתְרוֹמַם וְיִתְנַשֵּׂא וְיִתְהַדָּר וְיִתְעַלֶּה וְיִתְהַלָּל שְׁמֵהּ דְקוּדְשָׁא בְּרִיךְ הוּא לְעֵלָּא מִן־כָּל־בִּרְכָתָא וְשִׁירָתָא תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא וְאִמְרוּ אָמֵן.")
  ]
  ]
}
#let _E1 = context eng(translates: 1, "May the great " + nm() + " be made great and holy in the world that was created by divine will. May a world made whole take hold in your lifetime and in your days and in the life of all the house of Israel, swiftly and soon, and say: Amen.")
// RH-1B-12: where the Hebrew doubles (l'eila ul'eila), the English doubles too.
#let _E2 = context {
  let s = "May the great " + nm() + " be blessed forever and to all eternity. Blessed and praised, glorified and exalted, raised and honored, uplifted and celebrated be the " + nm() + " of the Holy One of blessing, far" + (if ss-edition.get().at("kaddish-doubled", default: false) { ", far" } else { "" }) + " beyond any blessing or song, any praise or consolation that can be spoken in the world, and say: Amen."
  if leila-note == none { eng(translates: (2, 3), s) } else { engn(translates: (2, 3), s, leila-note) }
}
#if not eng-facing [
#_E1
#_E2
]
#if gold-answers and tail-over {
  if not LPMODE { v(12pt); text(size: 10.5pt, style: "italic", fill: MUT)[← Continues on the facing page] }
  engbreak()
} else if titkabel-page or tail-over { pagebreak(weak: true) }
#answers(on: gold-answers)[#stanza(label: if gold-answers and tail-over { _ll } else { none }, "Titkabel tz’lot’hon uva’ut’hon d’chol beit Yisra’el kodam avuhon di vishmaya, v’imru: Amen.",
  "תִּתְקַבֵּל צְלוֹתְהוֹן וּבָעוּתְהוֹן דְּכָל בֵּית יִשְׂרָאֵל קֳדָם אֲבוּהוֹן דִּי בִשְׁמַיָּא, וְאִמְרוּ אָמֵן.", rows: if gold-answers { ((3, 3, 4, 2), (3, 3, 4, 2)) } else { none })]
#let _E3 = eng(translates: 4, "May the prayers and pleas of all the house of Israel be accepted before the One in heaven, and say: Amen.")
#if not eng-facing [
#_E3
]
#answers(on: gold-answers)[#stanza("Y’he sh’lama raba min sh’maya, v’chayim aleinu v’al kol Yisra’el, v’imru: Amen.",
  "יְהֵא שְׁלָמָא רַבָּא מִן שְׁמַיָּא, וְחַיִּים עָלֵינוּ וְעַל כָּל יִשְׂרָאֵל, וְאִמְרוּ אָמֵן.", rows: if gold-answers { ((5, 5, 2), (5, 5, 2)) } else { none })]
// RH-1A-4 (Daniel, 2026-07-26): "it should reflect liturgically proper behavior...
// machzor is ONLY used during the 10 days" — so in the machzor the Ten-Days seal
// prints INLINE with no year-round alternative, off the same edition flag MAAR-4
// used for the doubled l'eila. Hebrew byte-copied from the machzor's own correct
// copy (concluding-rh.typ). The default branch is the shipped evening bytes.
#context {
  if ss-edition.get().at("kaddish-doubled", default: false) [
  #chatimah("Oseh hashalom bimromav, hu ya’aseh shalom aleinu, v’al kol Yisra’el, v’al kol yosh’vei tevel, v’imru: Amen.",
    "עֹשֶׂה הַשָּׁלוֹם בִּמְרוֹמָיו, הוּא יַעֲשֶׂה שָׁלוֹם עָלֵינוּ, וְעַל כָּל יִשְׂרָאֵל, וְעַל כָּל יוֹשְׁבֵי תֵבֵל, וְאִמְרוּ אָמֵן.")
  ] else [
  #answers(on: gold-answers)[#goldline(bow-oseh() + "Oseh shalom bimromav, hu ya’aseh shalom aleinu, v’al kol Yisra’el, v’al kol yosh’vei tevel, v’imru: Amen.",
    "עוֹשֶׂה שָׁלוֹם בִּמְרוֹמָיו, הוּא יַעֲשֶׂה שָׁלוֹם עָלֵינוּ, וְעַל כָּל יִשְׂרָאֵל, וְעַל כָּל יוֹשְׁבֵי תֵבֵל, וְאִמְרוּ אָמֵן.", rows: ((3, 4, 3, 4, 2), (3, 4, 3, 4, 2)),
    note: if gold-answers and tail-over { tendays-oseh-note() } else { none },
    note-at: ("Oseh shalom", "עוֹשֶׂה שָׁלוֹם", "tendays-oseh-shalem"))]
  ]
}
#let _E4 = context engn-near(translates: (5, 6), "May great peace from heaven, and life, be upon us and upon all Israel, and say: Amen. " + bow-oseh() + "May the One who makes " + (if ss-edition.get().at("kaddish-doubled", default: false) { "the " } else { "" }) + "peace in the high places make peace for us, for all Israel, and for all who dwell on earth, and say: Amen.",
  note)
#if eng-facing [
#(if tail-over and gold-answers and not LPMODE { v(1fr); align(center, line(length: 60pt, stroke: 0.7pt + GOLD)); v(1fr) } else if tail-over { v(1fr) } else { engbreak() })
#(if eng-fit != none { fit(eng-fit.at(0), gap: eng-fit.at(1), [#_E1#_E2#_E3#_E4]) } else [#_E1#_E2#_E3#_E4])
] else [
#_E4
]
]

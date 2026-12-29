#import "../../book.typ": *

// ============================================================================
// PSALM 27 · L'DAVID (RH-CMP-COV-001, ruled IN by RH-CMP-COV-1).
// The psalm of the season: added to prayer morning and evening from the start of
// Elul through the end of Sukkot. Absent from the machzor until now.
//
// PLACEMENT (Daniel, 2026-07-26): SET ONCE, here in the Day-1 evening Concluding,
// and cross-referenced from the morning Concluding and the Day-2 evening — three
// full settings of a 14-verse psalm is ~6 pages of a book already at 258.
//
// HEBREW: MAM (Sefaria, "Miqra according to the Masorah"), Psalms 27, transformed
// to the house's liturgical-psalm form by research/rh-cov-additions-sources/
// mam_to_house.py — whose rule set is VALIDATED by reproducing the shipped
// Psalm 100 in psukei-reserve.typ byte-exactly, 5/5 verses. Ta'amim and meteg
// stripped, maqaf -> space, qamats-qatan -> qamats, Name -> the house form,
// sof-pasuk -> ".", and v13's puncta extraordinaria (the scribal dots over lulei)
// dropped, since the house sets no other supralinear marks.
//
// THE COMMAS ARE EDITORIAL. Letters and vowels are exact; the house inserts commas
// at several disjunctive accents and that rule is not fully derivable (the
// transform reproduces most, not all, of Psalm 100's). Comma placement here is a
// proposal for Daniel's eye, as is every English line below.
// ============================================================================

// R-0803-487(1) / MK-07: TWO NEW PARAMETERS, both defaulting to shipped behaviour, so
// the Erev Concluding printing (concluding-maariv-rh's psalm27: "full" call, which passes
// neither) is untouched.
//
//   verses:  `none` prints the whole psalm. A list of verse numbers prints only those.
//            The psalm is set in SEVEN verse-GROUP stanzas (vv. 1-3 · 4-5 · 6 · 7-9 ·
//            10-12 · 13 · 14, R-0803-197), each with one matching English block -- so
//            `verses: ("1", "4")` is TWO MID-STANZA CUTS, in all three columns, which a
//            positional `only:` could not express. The affected literals are bound once
//            and SPLIT (K3), so the default arm reconcatenates the shipped string.
//            The abridged arm carries NO FOOTNOTE: the v14 season note stays with v14 at
//            its Erev seat rather than printing twice in one volume, and the rail caption
//            already carries the season idea (R-0803-489(2)).
//   newpage: the startprayer's forced break. Default true keeps the Erev printing; the
//            P'sukei call passes false, because a two-verse unit forcing a fresh page is
//            exactly the near-empty page R-0803-485(1) forbids.
//
// Gating is by conditional BINDING, not by wrapping markup in #if blocks:
// psukei-reserve.typ's header records that markup guards introduce content-block
// whitespace and move the page, and the Erev printing must not move.
#let psalm-27(sec: "Concluding", id: "econcluding.psalm-27@rh1-maariv",
  verses: none, newpage: true,
  verse-ten: "Though my ancestors abandon me, the Eternal will gather me in.",
  nodash: false) = [
#let v(x) = verses == none or x in verses
#let D(s) = if not nodash { s } else {
  s.replace(" — whom should I fear?", ": whom should I fear?")
   .replace(" — whom should I dread?", ": whom should I dread?")
   .replace("When evildoers close in on me to devour my flesh — my foes, my enemies — it is they",
     "When evildoers, my foes and my enemies, close in on me to devour my flesh, it is they")
   .replace(" — even then, I trust.", ", even then I trust.")
   .replace(" — only this do I seek:", ", only this do I seek:")
   .replace("shouts of joy — I will sing", "shouts of joy; I will sing")
   .replace("my help — do not cast", "my help; do not cast")
   .replace("my foes — false witnesses", "my foes, for false witnesses")
   .replace("land of the living —", "land of the living…")
   .replace("take courage — and hope", "take courage, and hope")
}
// MK-07 (K3): the two affected stanzas and their two English blocks, SPLIT at the verse
// seam. A + " " + B is the shipped literal in every column (asserted when cut).
#let P27-V1-TR = "L’David. Adonai ori v’yish’i, mimi ira? Adonai ma’oz chayai, mimi efchad?"
#let P27-V1-HE = "לְדָוִד יְיָ אוֹרִי וְיִשְׁעִי מִמִּי אִירָא, יְיָ מָעוֹז־חַיַּי מִמִּי אֶפְחָד."
#let P27-V23-TR = "Bikrov alai m’re’im le’echol et b’sari, tzarai v’oy’vai li, hema chashlu v’nafalu. Im tachaneh alai machaneh, lo yira libi; im takum alai milchama, b’zot ani voteach."
#let P27-V23-HE = "בִּקְרֹב עָלַי מְרֵעִים לֶאֱכֹל אֶת־בְּשָׂרִי, צָרַי וְאֹיְבַי לִי, הֵמָּה כָשְׁלוּ וְנָפָלוּ. אִם־תַּחֲנֶה עָלַי מַחֲנֶה לֹא־יִירָא לִבִּי, אִם־תָּקוּם עָלַי מִלְחָמָה, בְּזֹאת אֲנִי בוֹטֵחַ."
#let P27-V4-TR = "Achat sha’alti me’et Adonai, otah avakesh: shivti b’veit Adonai kol y’mei chayai, lachazot b’no’am Adonai ulvaker b’heichalo."
#let P27-V4-HE = "אַחַת שָׁאַלְתִּי מֵאֵת־יְיָ אוֹתָהּ אֲבַקֵּשׁ, שִׁבְתִּי בְּבֵית־יְיָ כָּל־יְמֵי חַיַּי, לַחֲזוֹת בְּנֹעַם־יְיָ וּלְבַקֵּר בְּהֵיכָלוֹ."
#let P27-V5-TR = "Ki yitzp’neni b’suko b’yom ra’a, yastireni b’seter oholo, b’tzur y’rom’meni."
#let P27-V5-HE = "כִּי יִצְפְּנֵנִי בְּסֻכֹּה בְּיוֹם רָעָה, יַסְתִּרֵנִי בְּסֵתֶר אָהֳלוֹ, בְּצוּר יְרוֹמְמֵנִי."
#let P27-EN1-KEEP = "Of David. The Eternal is my light and my rescue — whom should I fear? The Eternal is the stronghold of my life — whom should I dread?"
#let P27-EN1-DROP = "When evildoers close in on me to devour my flesh — my foes, my enemies — it is they who stumble and fall. Though an army encamp against me, my heart will not fear; though war rise up against me — even then, I trust."
#let P27-EN4-KEEP = "One thing I ask of the Eternal — only this do I seek: to live in the house of the Eternal all the days of my life, to gaze on the sweetness of the Eternal, and to linger in that sanctuary."
#let P27-EN4-DROP = "For on the day of trouble the Eternal will hide me in a sukkah, conceal me in the shelter of that tent, set me high upon a rock."
#startprayer("Psalm 27 · Adonai Ori", "לְדָוִד יְיָ אוֹרִי", sec: sec, unit: "Psalm 27", newpage: newpage, id: id)
// R-0803-471(6): DELETED. Every use of this book falls inside Elul-through-Sukkot, so the
// condition has no other branch and the line stated nothing a reader could act on.
#let S1 = if v("1") { stanza(P27-V1-TR + (if v("2") { " " + P27-V23-TR } else { "" }),
  P27-V1-HE + (if v("2") { " " + P27-V23-HE } else { "" }),
  rows: ((6, 5) + (if v("2") { (6, 6, 4, 3, 4, 3) } else { () }), (6, 4) + (if v("2") { (5, 6, 3, 2, 3, 3) } else { () }))) }
#S1
// R-0803-197 (2026-08-11): M-14 — the translation interspersed with the Hebrew, each
// English block moved verbatim under the verses it translates (vv. 1–3 · 4–5 · 6 ·
// 7–9 · 10–12 · 13 · 14) — WAVE-M1.
#let E1 = if v("1") { eng(translates: 1, D(P27-EN1-KEEP + (if v("2") { " " + P27-EN1-DROP } else { "" }))) }
#E1
#let S2 = if v("4") { stanza(P27-V4-TR + (if v("5") { " " + P27-V5-TR } else { "" }),
  P27-V4-HE + (if v("5") { " " + P27-V5-HE } else { "" }),
  rows: ((4, 2, 6, 3, 2) + (if v("5") { (5, 3, 2) } else { () }), (3, 2, 4, 2, 2) + (if v("5") { (5, 3, 2) } else { () }))) }
#S2
#let E2 = if v("4") { eng(translates: 2, D(P27-EN4-KEEP + (if v("5") { " " + P27-EN4-DROP } else { "" }))) }
#E2
#let B6 = if v("6") { [
#stanza("V’ata yarum roshi al oy’vai s’vivotai, v’ezb’cha v’oholo zivchei t’ru’a, ashira va’azam’ra la’Adonai.",
  "וְעַתָּה יָרוּם רֹאשִׁי עַל אֹיְבַי סְבִיבוֹתַי, וְאֶזְבְּחָה בְאָהֳלוֹ זִבְחֵי תְרוּעָה, אָשִׁירָה וַאֲזַמְּרָה לַיְיָ.", rows: ((3, 3, 4, 3), (3, 3, 4, 3)))
] }
#B6
#let B6en = if v("6") { [
#eng(translates: 3, D("And now my head is lifted high, above the enemies around me. In that tent I will bring offerings with shouts of joy — I will sing, I will make music to the Eternal."))
] }
#B6en
#let B7 = if v("7") { [
#stanza("Sh’ma Adonai koli ekra, v’choneni va’aneni. L’cha amar libi bak’shu fanai, et panecha Adonai avakesh. Al taster panecha mimeni, al tat b’af avdecha; ezrati hayita, al tit’sheni v’al ta’azveni, Elohei yish’i.",
  "שְׁמַע־יְיָ קוֹלִי אֶקְרָא, וְחָנֵּנִי וַעֲנֵנִי. לְךָ אָמַר לִבִּי בַּקְּשׁוּ פָנָי, אֶת־פָּנֶיךָ יְיָ אֲבַקֵּשׁ. אַל־תַּסְתֵּר פָּנֶיךָ מִמֶּנִּי, אַל תַּט־בְּאַף עַבְדֶּךָ, עֶזְרָתִי הָיִיתָ, אַל־תִּטְּשֵׁנִי וְאַל־תַּעַזְבֵנִי, אֱלֹהֵי יִשְׁעִי.", rows: ((4, 2, 5, 4, 4, 4, 2, 4, 2), (3, 2, 5, 3, 3, 3, 2, 2, 2)))
] }
#B7
#let B7en = if v("7") { [
#eng(translates: 4, D("Hear my voice, Eternal One, when I call; be gracious to me, and answer me. My heart hears You say: “Seek My face.” Your face, Eternal One, is what I seek. Do not hide Your face from me; do not turn Your servant away in anger. You have been my help — do not cast me off, do not abandon me, God of my rescue."))
] }
#B7en
#let B10 = if v("10") { [
#stanza("Ki avi v’imi azavuni, va’Adonai ya’asfeni. Horeni Adonai darkecha, uncheni b’orach mishor, l’ma’an shor’rai. Al tit’neni b’nefesh tzarai, ki kamu vi edei sheker, vifeach chamas.",
  "כִּי־אָבִי וְאִמִּי עֲזָבוּנִי, וַיְיָ יַאַסְפֵנִי. הוֹרֵנִי יְיָ דַּרְכֶּךָ, וּנְחֵנִי בְּאֹרַח מִישׁוֹר, לְמַעַן שׁוֹרְרָי. אַל־תִּתְּנֵנִי בְּנֶפֶשׁ צָרָי, כִּי קָמוּ־בִי עֵדֵי־שֶׁקֶר, וִיפֵחַ חָמָס.", rows: ((4, 2, 3, 3, 2, 4, 7), (3, 2, 3, 3, 2, 3, 5)))
] }
#B10
#let B10en = if v("10") { [
#eng(translates: 5, D(verse-ten + " Teach me Your way, Eternal One; lead me on a level path, because of those who lie in wait for me. Do not hand me over to the will of my foes — false witnesses have risen against me, breathing out violence."))
] }
#B10en
#let B13 = if v("13") { [
#stanza("Lulei he’emanti lir’ot b’tuv Adonai b’eretz chayim.",
  "לוּלֵא הֶאֱמַנְתִּי לִרְאוֹת בְּטוּב־יְיָ בְּאֶרֶץ חַיִּים.", rows: ((2, 5), (2, 4)))
] }
#B13
#let B13en = if v("13") { [
#eng(translates: 6, D("If I had not trusted that I would see the goodness of the Eternal in the land of the living —"))
] }
#B13en
#let B14 = if v("14") { [
#stanza("Kaveh el Adonai, chazak v’ya’ametz libecha, v’kaveh el Adonai.",
  "קַוֵּה אֶל־יְיָ, חֲזַק וְיַאֲמֵץ לִבֶּךָ, וְקַוֵּה אֶל־יְיָ.", rows: ((3, 3, 3), (2, 3, 2)))
] }
#B14
// R-0803-364 PROBED HERE AND REJECTED: engn-near silences the tail gate at this locus and
// leaves folio 46 carrying the note and nothing else, in-flow instead of as a footnote.
// Same laundering as the evening Aleinu; the note goes back for shortening.
#let B14en = if v("14") { [
#engn(translates: 7, D("Hope in the Eternal. Be strong, and let your heart take courage — and hope in the Eternal."),
  // completion set its tail stranded folio 42 the same way, and HaMelech's spread:"rise" turned
  // that +1 into +2 (RUNWAY-4 return §4.1).
  // breaks off mid-sentence; every manuscript crowns lulei, 'if not,' with scribal dots (not set
  // here).") with the full drop PRE-APPROVED as fallback if the compression did not recover both
  // pages. Measured in an isolated worktree: the compression leaves 259pp / 10 furniture leaves —
  // it only moves the stranded tail from phys 47 to phys 48 — and the full drop returns the book
  // to 257pp / 9 leaves. So the fallback landed. The dropped supralinear marks are still
  // disclosed in this file's header above; the reader-facing disclosure is what went.
  [The psalm of the season: from Elul through the end of Sukkot, tradition adds this psalm morning and evening. The midrash heard the Days of Awe in its first line: “my light” is Rosh Hashanah, “my rescue” is Yom Kippur (Vayikra Rabbah 21:4).])
] }
#B14en

]

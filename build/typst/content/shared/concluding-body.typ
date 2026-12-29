#import "../../book.typ": *

// This file is a MODULE of per-unit functions (parameterized approach A,
// 2026-07-21): each concluding unit is exposed as a function so services beyond
// Shabbat-evening (the RH machzor Ma'ariv/Mincha) can #include the SAME text
// under their own section + AR-3 id (RH-BOOK-SCOPE: one text, no drift). The
// defaults reproduce the Shabbat-evening calls byte-for-byte. Mi Shebeirach is
// NOT here — it is a swappable #include the CALLER places (FORK-YOUR-OWN.md §6).

// RH-1B-14 (Daniel, Wave 1B): the machzor capitalizes the divine Name in all
// positions; the shipped volumes keep their bytes. Call sites wrap in #context.
// Default false → the evening and Shacharit are byte-identical.
#let nm() = if ss-edition.get().at("divine-caps", default: false) { "Name" } else { "name" }

// ===================== ALEINU =====================
// R-0803-197 (2026-08-11): two machzor-ruled options, both OFF by default so every
// existing caller (the print-locked evening volume) renders byte-identically — the
// maariv-shma.typ parameterization precedent. `bow-mark: true` marks the translit line
// immediately before "kor’im" — RITUAL-MARKS.md M11's anchor,
// "Va'anachnu kor'im umishtachavim umodim" (Rema, SA OC 132:2). It once seated the drawn
// `ritual-glyph` there; that helper WAS deleted with the whole margin channel
// (R-0803-458(2) retired the channel, R-0803-480 removed the code), and the mark is now
// the plain U+00B0 character spliced into the string — the REISSUE note at the call site
// below is where the mechanism actually lives. There is no longer an "existing margin
// note" for it to be in ADDITION to. `interleave: true` renders each English block under its
// Hebrew paragraph (evening Aleinu ruling: "let's move the translations under the
// various paragraphs"). Mechanics: the stanza-1 translit is split at "kor’im" and
// re-concatenated verbatim when bow-mark is false; the five English blocks are bound
// once below and emitted in either order — no sacred text retyped — WAVE-M1.
// R-0803-345 as amended by R-0803-350 governed a `rise` parameter this function no longer
// has: the rise line and its parameter WERE DELETED together, with D14a's wording, by
// R-0803-480 (2026-08-19). No call site passes it. The evening printed no rise line before
// the deletion -- its one open spread won, as it did at R-321 -- and the machzor, whose
// three call sites passed rise: true, prints none after it.
// R-0803-364 PROBED HERE AND REJECTED (2026-08-16). engn-near on E5's note makes the
// footnote_tail_gate report the evening clean -- and leaves folio 52 carrying the note and
// nothing else, exactly as before, now as an in-flow block instead of a footnote. The tail
// gate stops seeing it; check 5/pagination still calls the folio unclaimed. R-351 found the
// same thing at the Psalm 96 locus. R-364's law is about a page's CONTENT, not the mechanism
// that put it there, so this is laundering, not a fix. The note goes back for shortening.
#let aleinu-plain(sec: "Concluding", id: "concluding.aleinu@shabbat-maariv", bow-mark: false, interleave: false,
                  none-else: true, censors-note: true,
                  seam-break: false,
                  seam-teach: none,
                  open-note: none,
                  written-label: true,
                  air: false,
                  bow-mark-english: false,
                  nearer-english: false,
                  peaks: false,
                  ) = [

#startprayer("Aleinu", "עָלֵינוּ", sec: sec, newpage: true, id: id)
// R-0803-454 (Daniel, 2026-08-18): FIX-A is granted as THE named exception to R-0803-390(1).
// This one call site keeps its words in the gutter; every other ritual mark in all three
// volumes moves them to the foot of the page. Measured reason: this unit is spread-flagged,
// and paying the footnote area for these five words costs the evening volume two pages, its
// open spread, and its folio bookkeeping. Cite R-0803-454 before adding a second gutter: true.
#let ALEINU1-TR-A = "Aleinu l’shabeach la’adon hakol, latet g’dula l’yotzer b’reshit, shelo asanu k’goyei ha’aratzot, v’lo samanu k’mishp’chot ha’adama; shelo sam chelkeinu kahem, v’goraleinu k’chol hamonam. Va’anachnu "
#let ALEINU1-TR-B = "kor’im umishtachavim umodim, lifnei melech malchei ham’lachim, haKadosh baruch hu."
#let ALEINU-E1 = (if open-note == none { eng } else { (s, translates: none) => engn(s, open-note, translates: translates, placed: LPMODE) })(translates: if peaks { (1, 2) } else { 1 }, (if nearer-english { "It is upon us to praise the Source of all, and to declare the greatness of the One who formed creation: " } else { "It is upon us to acknowledge the Oneness of Creation, and to celebrate the majesty of it all: " }) + "we who were not made like the nations of the lands, nor set like the families of the earth; whose portion is not theirs, whose lot is our own. And so we " + (if bow-mark-english { "°" } else { "" }) + "bend, and bow, and give thanks before what is beyond every power, the Holy One of blessing.")
#let ALEINU-E2 = eng(translates: if peaks { 3 } else { 2 }, "The heavens stretched wide, the earth set on its foundations, glory and strength filling the highest heights: this is our God; there is no other" + (if none-else { ", none else at all" } else { "" }) + ". As it is written in the Torah: Know this day and take it to heart, that the Eternal is God in the heavens above and on the earth below; there is no other.")
#let ALEINU-E3 = []
#let ALEINU-E4 = []
#let ALEINU-E5 = context {
  let _E5 = "And so we hope in You, Eternal our God: soon to see the splendor of Your strength, when every idol and false god is swept from the earth, and the world is " + (if nearer-english { "repaired under the reign of Shaddai" } else { "mended whole in the oneness of Shaddai" }) + ". All who live will call on Your " + nm() + ", and earth’s wrongdoers will turn back to You. Let the world come to know that every knee bends and every tongue swears true before You. Before You, Eternal our God, may all bow low, honor Your " + nm() + ", and take on together " + (if nearer-english { "the obligations of Your covenant" } else { "the obligation of Oneness" }) + ", soon and always. All is Yours, and forever You endure in glory, as it is written in Your Torah: The Eternal will reign forever and ever. And it is said: the Eternal shall be sovereign over all the earth; on that day the Eternal shall be One, and the " + nm() + " One."
  // altogether; put the collision with the colophon's emendation promise (R-352(2)), he kept
  // one line. So the teaching content goes -- coronation history, shelo asanu, l'takken olam
  // -- and what remains is the sentence the colophon's promise depends on.
  //   Why it had to come this far: this note was the sole content of evening folio 52. Of the
  // ~66-word tier-2 text's 407 characters, only 200 fit on the page above; 207 spilled. Two
  // non-text levers were re-measured on the 76-page tree and BOTH fail C/spread -- keeptail on
  // E2..E5, and moving the note off the unit tail onto E1. See the R-243.3 note below.
  if censors-note { engn(translates: if peaks { (4, 7) } else { (3, 5) }, _E5,
    [The line the censors struck, #emph[shehem mishtachavim l’hevel varik], “for they bow to emptiness and void,” is not printed here.]) } else { eng(translates: if peaks { (4, 7) } else { (3, 5) }, _E5) }
}
// R-0803-197 REISSUE (2026-08-11): the drawn ritual-glyph inside a feed-bearing translit
// broke extract_feed.py's loud contract (Code hand-back §9.3, unmapped box(stack)+h). The
// mark is now a plain text character — U+00B0 — attached to "kor'im": a STRING either way,
// so the extractor sees text. Daniel's ruling was "some sort of character over where the
// actual word happens"; a character it is. Default path byte-identical as before.
// R-0803-458(2): mark re-seated onto the line it governs (was a standalone gutter call).
// R-0803-458(2): FIX-A / R-0803-454's gutter exception retires with the channel itself.
#if LPMODE and open-note != none { lp-direction(open-note) }   // large print: a page-turning direction is read before the prayer, not in the back
#let ALEINU1-HE = "עָלֵינוּ לְשַׁבֵּחַ לַאֲדוֹן הַכֹּל לָתֵת גְּדֻלָּה לְיוֹצֵר בְּרֵאשִׁית שֶׁלֹּא עָשָׂנוּ כְּגוֹיֵי הָאֲרָצוֹת וְלֹא שָׂמָנוּ כְּמִשְׁפְּחוֹת הָאֲדָמָה שֶׁלֹּא שָׂם חֶלְקֵנוּ כָּהֶם וְגוֹרָלֵנוּ כְּכָל הֲמוֹנָם. וַאֲנַחְנוּ כּוֹרְעִים וּמִשְׁתַּחֲוִים וּמוֹדִים לִפְנֵי מֶלֶךְ מַלְכֵי הַמְּלָכִים הַקָּדוֹשׁ בָּרוּךְ הוּא."
#if peaks {
  let k = ALEINU1-HE.position("וַאֲנַחְנוּ")
  stanza(ALEINU1-TR-A.replace(" Va’anachnu ", ""), ALEINU1-HE.slice(0, k).trim(), rows: ((4, 4, 4, 4, 4, 3), (4, 4, 4, 4, 4, 3)))
  if not LPMODE { v(9pt) }
  fit(if LPMODE {1} else {1.17}, gap: if LPMODE {none} else {5pt}, stanza("Va’anachnu " + (if bow-mark { "°" } else { "" }) + ALEINU1-TR-B, ALEINU1-HE.slice(k), rows: ((2, 2, 4, 3), (2, 2, 4, 3))))
  if not LPMODE { v(5pt) }
} else {
  stanza(if bow-mark { ALEINU1-TR-A + "°" + ALEINU1-TR-B } else { ALEINU1-TR-A + ALEINU1-TR-B },
  ALEINU1-HE, rows: ((4, 4, 4, 4, 4, 3, 2, 2, 4, 3), (4, 4, 4, 4, 4, 3, 2, 2, 4, 3)))
}
#if interleave { ALEINU-E1 }
#if seam-break { seam-teach; pagebreak(weak: true) }
#stanza("Shehu noteh shamayim v’yosed aretz, umoshav y’karo bashamayim mima’al, ushchinat uzo b’govhei m’romim. Hu Eloheinu ein od, emet malkeinu efes zulato, kakatuv b’torato: v’yada’ta hayom vahashevota el l’vavecha, ki Adonai hu ha’Elohim bashamayim mima’al v’al ha’aretz mitachat, ein od.",
  "שֶׁהוּא נוֹטֶה שָׁמַיִם וְיוֹסֵד אָרֶץ, וּמוֹשַׁב יְקָרוֹ בַּשָּׁמַיִם מִמַּעַל, וּשְׁכִינַת עֻזּוֹ בְּגָבְהֵי מְרוֹמִים. הוּא אֱלֹהֵינוּ אֵין עוֹד, אֱמֶת מַלְכֵּנוּ אֶפֶס זוּלָתוֹ, כַּכָּתוּב בְּתוֹרָתוֹ: וְיָדַעְתָּ הַיּוֹם וַהֲשֵׁבֹתָ אֶל לְבָבֶךָ, כִּי יְיָ הוּא הָאֱלֹהִים בַּשָּׁמַיִם מִמַּעַל וְעַל הָאָרֶץ מִתָּחַת, אֵין עוֹד.", rows: ((5, 4, 4, 4, 4, 4, 3, 4, 2, 5), (5, 4, 4, 4, 4, 4, 3, 4, 2, 5)), label: if written-label { "As it is written in the Torah" } else { none })
#if interleave { ALEINU-E2 }
#stanza("Al ken n’kaveh l’cha Adonai Eloheinu, lir’ot m’hera b’tif’eret uzecha, l’ha’avir gilulim min ha’aretz, v’ha’elilim karot yikaretun, l’taken olam b’malchut Shaddai. V’chol b’nei vasar yikr’u vishmecha, l’hafnot eilecha kol rish’ei aretz.",
  "עַל כֵּן נְקַוֶּה לְךָ יְיָ אֱלֹהֵינוּ, לִרְאוֹת מְהֵרָה בְּתִפְאֶרֶת עֻזֶּךָ, לְהַעֲבִיר גִּלּוּלִים מִן הָאָרֶץ, וְהָאֱלִילִים כָּרוֹת יִכָּרֵתוּן, לְתַקֵּן עוֹלָם בְּמַלְכוּת שַׁדַּי. וְכָל בְּנֵי בָשָׂר יִקְרְאוּ בִשְׁמֶךָ, לְהַפְנוֹת אֵלֶיךָ כָּל רִשְׁעֵי אָרֶץ.", rows: ((6, 4, 4, 3, 4, 5, 5), (6, 4, 4, 3, 4, 5, 5)))
#if interleave { ALEINU-E3 }
#stanza("Yakiru v’yed’u kol yosh’vei tevel, ki l’cha tichra kol berech, tishava kol lashon. L’fanecha Adonai Eloheinu yichr’u v’yipolu, v’lichvod shimcha y’kar yitenu, vikab’lu chulam et ol malchutecha, v’timloch aleihem m’hera l’olam va’ed. Ki hamalchut shel’cha hi, ul’olmei ad timloch b’chavod, kakatuv b’toratecha: Adonai yimloch l’olam va’ed.",
  "יַכִּירוּ וְיֵדְעוּ כָּל יוֹשְׁבֵי תֵבֵל, כִּי לְךָ תִכְרַע כָּל בֶּרֶךְ, תִּשָּׁבַע כָּל לָשׁוֹן. לְפָנֶיךָ יְיָ אֱלֹהֵינוּ יִכְרְעוּ וְיִפֹּלוּ, וְלִכְבוֹד שִׁמְךָ יְקָר יִתֵּנוּ, וִיקַבְּלוּ כֻלָּם אֶת עֹל מַלְכוּתֶךָ, וְתִמְלֹךְ עֲלֵיהֶם מְהֵרָה לְעוֹלָם וָעֶד. כִּי הַמַּלְכוּת שֶׁלְּךָ הִיא, וּלְעוֹלְמֵי עַד תִּמְלוֹךְ בְּכָבוֹד, כַּכָּתוּב בְּתוֹרָתֶךָ: יְיָ יִמְלֹךְ לְעֹלָם וָעֶד.", rows: ((5, 5, 3, 3, 2, 4, 5, 3, 2, 4, 4, 2, 4), (5, 5, 3, 3, 2, 4, 5, 3, 2, 4, 4, 2, 4)))
#if interleave { ALEINU-E4 }
#let ALEINU5 = ("V’ne’emar: v’haya Adonai l’melech al kol ha’aretz, bayom hahu yihyeh Adonai echad ushmo echad.",
  "וְנֶאֱמַר: וְהָיָה יְיָ לְמֶלֶךְ עַל כָּל הָאָרֶץ, בַּיּוֹם הַהוּא יִהְיֶה יְיָ אֶחָד וּשְׁמוֹ אֶחָד.")
#if peaks {
  let (a, b) = (ALEINU5.at(0).position("bayom"), ALEINU5.at(1).position("בַּיּוֹם"))
  chatimah(ALEINU5.at(0).slice(0, a).trim(), ALEINU5.at(1).slice(0, b).trim(), rows: ((3, 4), (3, 4)))
  if not LPMODE { v(5pt) }
  if LPMODE { chatimah(ALEINU5.at(0).slice(a), ALEINU5.at(1).slice(b)) } else { dline(seal: true, size: 20pt, trsize: 13pt, ALEINU5.at(0).slice(a), ALEINU5.at(1).slice(b)) }
} else {
  chatimah(..ALEINU5, rows: ((3, 4, 5, 2), (3, 4, 5, 2)))
}
#if interleave { if air { v(if peaks { 4pt } else { 10pt }); v(0.4fr); fit(if peaks and not LPMODE { 0.95 } else { 0.975 }, ALEINU-E5) } else { ALEINU-E5 };
  if air { v(1fr) } }
// R-0803-369 (2026-08-16) RE-MEASURED THIS COLLISION on the 76-page tree, since the numbers
// below were taken at 78 pages. It still holds, and the locus is now evening phys 58 (folio 52).
// Three levers measured, all three fail:
//   (1) tier-1 note (~82 words) — 207 of its 407 characters still spill to phys 58.
//   (2) tier-2 note (~66 words, LANDED) — still spills. Only ~200 characters fit on phys 57,
//       so the note must come down to roughly 200 characters / ~32 words to hold the page.
//   (3) keeptail on E2..E5, and separately moving the note off the tail onto E1 — BOTH still
//       push the evening Aleinu onto three physical pages and fail C/spread. The collision
//       recorded below is not an artifact of the old pagination; it is structural.
// R-0803-243.3 (tail half) — NOT APPLIED HERE, and the reason is a collision worth keeping.
// E5 carries the long Aleinu note and is the unit's last element, so at a page foot the note
// spills across the leaf (measured at 78pp: evening phys 60, a content-free leaf that then
// pushes phys 61; at 76pp the same defect sits at phys 58/59).
// Binding E2..E5 into a keeptail group fixes that tail exactly — and pushes the evening
// Aleinu to three physical pages [58,59,60], which fails C/spread: Aleinu is flagged
// spread:true and must hold ONE open spread. Two ruled properties want opposite things at
// this one locus, so neither is Code's to prefer. Left as it was; filed for the sitting.
#if not interleave { ALEINU-E1; ALEINU-E2; ALEINU-E3; ALEINU-E4; ALEINU-E5 }

]

// ===================== MOURNER’S KADDISH =====================
// R-0803-206 (2026-08-11): interleave param — Mincha's ruling ("translations under; fix
// layout"); default false keeps the Shabbat evening + machzor Ma'ariv placements byte-identical
// (the evening Mourner's Kaddish was ruled "looks good"). Same binding idiom as aleinu-plain — WAVE-MIN.
#let mourners-kaddish(sec: "Concluding", id: "concluding.mourners-kaddish@shabbat-maariv", interleave: false,
                      mourner-label: false,
                      leila-foot: false,
                      oseh-note: false,
                      eng-lead: none,
                      eng-tail: none,
                      bind-english: false, rise-note: true,
                      note-mid: none,
                      hide-notes: false,
                      p4-newleaf: false,
                      eng-break: false,
                      spread: false,
                      ) = [
// R-0803-206 (2026-08-11): English blocks bound once; emitted grouped (default) or under
// their Aramaic (interleave: true) — no wording changes — WAVE-MIN.
#let MK-E1 = context eng(translates: 1, "May the great " + nm() + " be made great and holy in the world that was created by divine will. May a world made whole take hold in your lifetime and in your days and in the life of all the house of Israel, swiftly and soon, and say: Amen.")
#let MK-E2 = context eng(translates: (2, 3), "May the great " + nm() + " be blessed forever and to all eternity. Blessed and praised, glorified and exalted, raised and honored, uplifted and celebrated be the " + nm() + " of the Holy One of blessing, far" + (if ss-edition.get().at("kaddish-doubled", default: false) { ", far" } else { "" }) + " beyond any blessing or song, any praise or consolation that can be spoken in the world, and say: Amen.")
#let MK-NOTE = [The Kaddish does not mention death. It is a prayer of praise, in Aramaic, the everyday language of those who first said it (Tosafot on Berakhot 3a). This book adds #emph[v’al kol yosh’vei tevel], “and upon all who dwell on earth,” to its closing prayer for peace.]
#let MK-E3 = context {
  let s1 = "May great peace from heaven, and life, be upon us and upon all Israel, and say: Amen."
  let s2 = bow-oseh() + "May the One who makes " + (if ss-edition.get().at("kaddish-doubled", default: false) { "the " } else { "" }) + "peace in the high places make peace for us, for all Israel, and for all who dwell on earth, and say: Amen."
  if note-mid == none { engn-near(translates: (4, 5), s1 + " " + s2, MK-NOTE, nomark: hide-notes) } else { engn2(translates: (4, 5), s1, note-mid, s2, MK-NOTE, nomark: hide-notes) }
}

#startprayer("Mourner’s Kaddish", "קַדִּישׁ יָתוֹם", sec: sec, newpage: true, id: id)

// R-0803-471(3): individual practice -> footnote, never an instruction on the page.
#if spread { answers-cue(); v(if LPMODE {2pt} else {8pt}) }
#answers(on: spread)[#stanza(label: (if mourner-label { "Mourners" } else { none }), condnote: (if rise-note { [Mourners rise, in body or in spirit; all who wish may stand with them.] } else { none }), answers-say("Yitgadal v’yitkadash sh’meh raba. (Amen.) B’alma di v’ra chir’uteh, v’yamlich malchuteh b’chayeichon uvyomeichon uvchayei d’chol beit Yisra’el, ba’agala uvizman kariv, v’imru: Amen.", on: spread),
  answers-say("יִתְגַּדַּל וְיִתְקַדַּשׁ שְׁמֵהּ רַבָּא. (אָמֵן.) בְּעָלְמָא דִּי־בְרָא כִרְעוּתֵהּ וְיַמְלִיךְ מַלְכוּתֵהּ בְּחַיֵּיכוֹן וּבְיוֹמֵיכוֹן וּבְחַיֵּי דְכָל־בֵּית יִשְׂרָאֵל בַּעֲגָלָא וּבִזְמַן קָרִיב וְאִמְרוּ אָמֵן.", on: spread), rows: ((4, 1, 4, 2, 2, 4, 3, 2), (4, 1, 3, 2, 2, 3, 3, 2)))]
#if spread and not LPMODE { v(9pt) }
#if interleave [#MK-E1]
#answers(on: spread, all: true)[#stanza("Y’he sh’meh raba m’varach l’alam ul’almei almaya.",
  "יְהֵא שְׁמֵהּ רַבָּא מְבָרַךְ לְעָלַם וּלְעָלְמֵי עָלְמַיָּא.", label: "All", rows: ((4, 3), (4, 3)))]
#if spread and not LPMODE { v(9pt) }
#context {
  if ss-edition.get().at("kaddish-doubled", default: false) [
  #stanza("Yitbarach v’yishtabach v’yitpa’ar v’yitromam v’yitnase v’yit’hadar v’yit’aleh v’yit’halal sh’meh d’kudsha b’rich hu, l’eila ul’eila mikol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma, v’imru: Amen.",
    "יִתְבָּרַךְ וְיִשְׁתַּבַּח וְיִתְפָּאַר וְיִתְרוֹמַם וְיִתְנַשֵּׂא וְיִתְהַדָּר וְיִתְעַלֶּה וְיִתְהַלָּל שְׁמֵהּ דְקוּדְשָׁא בְּרִיךְ הוּא, לְעֵלָּא וּלְעֵלָּא מִכָּל בִּרְכָתָא וְשִׁירָתָא, תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא, וְאִמְרוּ אָמֵן.")
  ] else [
  #if leila-foot [
  #answers(on: spread)[#stanza(label: (if mourner-label { "Mourners" } else { none }), "Yitbarach v’yishtabach v’yitpa’ar v’yitromam v’yitnase v’yit’hadar v’yit’aleh v’yit’halal sh’meh d’kudsha b’rich hu, l’eila min kol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma, v’imru: Amen.",
    "יִתְבָּרַךְ וְיִשְׁתַּבַּח וְיִתְפָּאַר וְיִתְרוֹמַם וְיִתְנַשֵּׂא וְיִתְהַדָּר וְיִתְעַלֶּה וְיִתְהַלָּל שְׁמֵהּ דְקוּדְשָׁא בְּרִיךְ הוּא לְעֵלָּא מִן־כָּל־בִּרְכָתָא וְשִׁירָתָא תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא וְאִמְרוּ אָמֵן.",
    note: tendays-leila-note("לְעֵלָּא וּלְעֵלָּא מִכָּל", oseh: (if oseh-note and not spread { "עוֹשֶׂה הַשָּׁלוֹם" } else { none })), note-at: ("l’eila", "לְעֵלָּא", "tendays-leila-mourners"),
    rows: ((2, 3, 3, 4, 5, 2, 2, 2), (2, 3, 3, 4, 3, 2, 2, 2)))]
  ] else [
  #seasonmark[Ten Days: l’eila ul’eila, see p. #folio-of("ten-days-leila")]
  #stanza("Yitbarach v’yishtabach v’yitpa’ar v’yitromam v’yitnase v’yit’hadar v’yit’aleh v’yit’halal sh’meh d’kudsha b’rich hu, l’eila min kol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma, v’imru: Amen.",
    "יִתְבָּרַךְ וְיִשְׁתַּבַּח וְיִתְפָּאַר וְיִתְרוֹמַם וְיִתְנַשֵּׂא וְיִתְהַדָּר וְיִתְעַלֶּה וְיִתְהַלָּל שְׁמֵהּ דְקוּדְשָׁא בְּרִיךְ הוּא לְעֵלָּא מִן־כָּל־בִּרְכָתָא וְשִׁירָתָא תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא וְאִמְרוּ אָמֵן.")
  ]
  ]
}
#if interleave [#MK-E2]
#if p4-newleaf { pagebreak() }
#if spread {
  if not LPMODE { v(12pt); text(size: 10.5pt, style: "italic", fill: MUT)[← Continues on the facing page] }
  engbreak()   // the rule stands level with the title's rule across the opening
}
#answers(on: spread)[#stanza(label: if spread { "Mourners" } else { none }, "Y’he sh’lama raba min sh’maya, v’chayim aleinu v’al kol Yisra’el, v’imru: Amen.",
  "יְהֵא שְׁלָמָא רַבָּא מִן שְׁמַיָּא, וְחַיִּים עָלֵינוּ וְעַל כָּל יִשְׂרָאֵל, וְאִמְרוּ אָמֵן.", rows: ((5, 5, 2), (5, 5, 2)))]
#if spread { v(6pt) }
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
  #let _os = ("Oseh shalom bimromav, hu ya’aseh shalom aleinu, v’al kol Yisra’el, v’al kol yosh’vei tevel, v’imru: Amen.",
    "עוֹשֶׂה שָׁלוֹם בִּמְרוֹמָיו, הוּא יַעֲשֶׂה שָׁלוֹם עָלֵינוּ, וְעַל כָּל יִשְׂרָאֵל, וְעַל כָּל יוֹשְׁבֵי תֵבֵל, וְאִמְרוּ אָמֵן.")
  #if spread { answers(stanza(bow-oseh() + _os.at(0), _os.at(1), rows: ((3, 4, 3, 4, 2), (3, 4, 3, 4, 2)),
    note: if oseh-note [From Rosh Hashanah through Yom Kippur, say #emph[Oseh haShalom], #hb("עוֹשֶׂה הַשָּׁלוֹם", size: 10.5pt), #box[“who makes the peace.”]] else { none },
    note-at: ("Oseh shalom", "עוֹשֶׂה שָׁלוֹם", "tendays-oseh-mourners"))) } else {
    goldline(bow-oseh() + _os.at(0), _os.at(1), rows: ((3, 4, 3, 6), (3, 4, 3, 6))) }
  ]
}
#if not interleave and bind-english [
  #keeptail[#MK-E1#MK-E2#MK-E3]
]
#if spread {
  if not LPMODE { v(1fr); align(center, line(length: 60pt, stroke: 0.7pt + GOLD)); v(1fr) }
  fit(0.95)[#MK-E1#MK-E2#MK-E3]
}
#if not (not interleave and bind-english) and not spread [
#if eng-break { engbreak() }
#if eng-lead != none { eng-lead }
#if not interleave [#MK-E1]
// RH-1B-12: where the Hebrew doubles (l'eila ul'eila), the English doubles too.
#if not interleave [#MK-E2]
#MK-E3
#if eng-tail != none { eng-tail }
]

]

// ===================== PRIESTLY BLESSING =====================
#let priestly-blessing(sec: "Concluding", id: "concluding.priestly-blessing@shabbat-maariv") = [
#startprayer("Birkat Kohanim", "בִּרְכַּת כֹּהֲנִים", sec: sec, newpage: true, id: id)
// R-0803-258 3e(ii): the evening’s existing closing unit takes the new rubric and the
// CRC footnote; its verses-only body is unchanged by ruling.

#ts("Y’varech’cha Adonai v’yishm’recha.",
  "יְבָרֶכְךָ֥ יְיָ֖ וְיִשְׁמְרֶֽךָ׃")
#ts("Ya’er Adonai panav eilecha vichuneka.",
  "יָאֵ֨ר יְיָ֧ ׀ פָּנָ֛יו אֵלֶ֖יךָ וִֽיחֻנֶּֽךָּ׃")
#ts([#text(fill:GOLDD)[Yisa Adonai panav eilecha v’yasem l’cha shalom.]],
  [#text(fill:GOLDD)[יִשָּׂ֨א יְיָ֤ ׀ פָּנָיו֙ אֵלֶ֔יךָ וְיָשֵׂ֥ם לְךָ֖ שָׁלֽוֹם׃]], gold:true)
#engn-near(translates: (1, 3), "May the Eternal bless you and keep you. May the Holy One’s face shine upon you and be gracious to you. May HaShem’s face turn toward you and grant you peace.",
  [These words are Numbers 6:24–26. For most of Jewish history the kohanim, the priests, said them over the people, as Aaron and his sons were commanded (Numbers 6:23). In many traditional communities they still do.])

]

// ===================== BIRKAT KOHANIM · AT THE CLOSE =====================
// R-0803-251.1 / R-0803-258 (Daniel): CRC ends t'filot with the threefold blessing, given
// by the whole room to the whole room. Text 3c FRAMED — the frame stanza, the three
// verses, both Englishes, the CRC footnote. Every sacred byte here is sliced from the live
// files, never retyped: the frame from the morning Amidah's own printing (SH-13 imahot),
// the verses from this file's `priestly-blessing`, which is the copy R-0803-255 §1-5
// reconciled the family toward.
//
// The display treatment is Daniel's "ala the Shofar Call pages", and Code's design within
// it: the frame sets normally, then the three verses stand centered and large — Hebrew
// above, transliteration below — weighted between two 1fr springs so the page reads as
// deliberate mass rather than leftover space, exactly as the calls pages do. The verses'
// own Hebrew is cantillated, so it sets in Ezra SIL like every other trope line in the
// book; the third verse keeps the gold the evening volume already gives it (the room
// finishes together on "and grant you peace").
#let birkat-kohanim-close(sec: "Concluding", id: "concluding.birkat-kohanim@shabbat-shacharit",
                          gold-all-verses: false, three-names: false, trim-crc: false,
                          verse-lines: false,
                          gold-third: true,
                          children-frame: none,
                          children-blessing: none, children-turn: none,
                          intro: true,
                          eng-facing: false,
                          hands: false) = [
#let _hsegs = (
  (62, 96, 62, 124, 58),    // palm
  (62, 124, 62, 175, 46),   // wrist, running off the foot of the box
  (36, 94, 21, 52, 13),     // little finger
  (48, 88, 34, 32, 14),     // ring finger
  (72, 86, 82, 20, 14),     // middle finger
  (85, 90, 96, 34, 14),     // index finger
  (90, 114, 120, 88, 16),   // thumb
)
#let _hand(flip: false, t: 1.5pt) = box(width: 130pt, height: 170pt, clip: true, {
  let X(x) = if flip { (130 - x) * 1pt } else { x * 1pt }
  for (col, shrink) in ((GOLD, 0pt), (PARCH, 2 * t)) {
    for (x1, y1, x2, y2, w) in _hsegs {
      place(top + left, curve(stroke: (paint: col, thickness: w * 1pt - shrink, cap: "round"),
        curve.move((X(x1), y1 * 1pt)), curve.line((X(x2), y2 * 1pt))))
    }
  }
})
#let _hands = scale(34%, reflow: true, box(width: 254pt, height: 170pt, {
  place(top + left, _hand())
  place(top + left, dx: 124pt, _hand(flip: true))
}))
#startprayer("Birkat Kohanim", "בִּרְכַּת כֹּהֲנִים", sec: sec, newpage: true, id: id)
#if children-frame != none {
  let frame = if verse-lines { children-frame.text.replace(" rest their hands", "\nrest their hands") }
  rubric(children-frame, display: frame)
}
#if children-blessing != none {
  let (tr, he, en) = children-blessing
  let names(s, i) = if children-turn == none { s.replace(regex(", "), ",\n", count: 1) } else {
    assert(s.contains(" " + children-turn.at(i)))
    s.replace(" " + children-turn.at(i), "\n" + children-turn.at(i), count: 1)
  }
  v(3pt)
  dline(size: if verse-lines { 15pt } else { 14pt }, trsize: if verse-lines { 11.5pt } else { 10.3pt },
    tr, he, display: if verse-lines { (names(tr, 0), names(he, 1)) })
  dcenter(eng(translates: 1, en, display: if verse-lines { names(en, 2) }))
  v(6pt)
}
#let _cb = (if children-blessing != none { 1 } else { 0 }) - (if intro { 0 } else { 1 })
#if hands { v(0.7fr); align(center, _hands); v(0.7fr) }

#if intro [
#stanza("Eloheinu ve’lohei imoteinu va’avoteinu, barcheinu bab’racha ham’shuleshet baTorah, hak’tuva al y’dei Moshe avdecha, ha’amura mipi Aharon uvanav kohanim am k’doshecha, ka’amur:",
  "אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, בָּרְכֵנוּ בַּבְּרָכָה הַמְשֻׁלֶּשֶׁת בַּתּוֹרָה, הַכְּתוּבָה עַל יְדֵי מֹשֶׁה עַבְדֶּךָ, הָאֲמוּרָה מִפִּי אַהֲרֹן וּבָנָיו כֹּהֲנִים עַם קְדוֹשֶׁךָ, כָּאָמוּר:")
#eng(translates: 1 + _cb, "Our God and God of our ancestors, bless us with the threefold blessing of the Torah, written by the hand of Moses Your servant, spoken by Aaron and his sons, the priests, Your holy people, as it is said:")
]
#let _verses = (
  "May the Eternal bless you and keep you.",
  if three-names { "May the Holy One’s face shine upon you and be gracious to you." }
  else { "May the Eternal’s face shine upon you and be gracious to you." },
  if three-names { "May HaShem’s face turn toward you and grant you peace." }
  else { "May the Eternal’s face turn toward you and grant you peace." },
)
#let _note = if trim-crc {
    [These words are Numbers 6:24–26. For most of Jewish history the kohanim, the priests, said them over the people, as Aaron and his sons were commanded (Numbers 6:23). In many traditional communities they still do.]
  } else {
    [These words are Numbers 6:24–26. For most of Jewish history the kohanim, the priests, said them over the people, as Aaron and his sons were commanded (Numbers 6:23). In many communities they still do. At CRC the whole congregation says the blessing over the whole congregation.]
  }
#let _english = _verses.join(if verse-lines { "\n" } else { " " })
#let _range = (2 + _cb, 4 + _cb)
#v(if verse-lines { 11pt } else { 7pt })
#block(breakable: false, width: 100%, {
  let verse(i, he, tr, gold-he: false, gold-tr: false) = {
    if i > 0 { v(if verse-lines { 15pt } else { 11pt }) } else if LPMODE { v(10pt) }
    let sizes = if verse-lines { (size: 17pt, trsize: 12pt) } else { (:) }
    bk-row(he, tr, gold-he: gold-he, gold-tr: gold-tr, ..sizes)
    feed-mark((type: "trope", tr: tr, he: he, label: none, gold: gold-he), brk: false)
    if verse-lines {
      v(1pt)
      align(center, text(size: ENGSIZE, fill: ENGINK)[#_verses.at(i)#if i == 2 { footnote(_note) }])
    }
  }
  verse(0, "יְבָרֶכְךָ֥ יְיָ֖ וְיִשְׁמְרֶֽךָ׃", "Y’varech’cha Adonai v’yishm’recha.", gold-he: gold-all-verses, gold-tr: false)
  verse(1, "יָאֵ֨ר יְיָ֧ ׀ פָּנָ֛יו אֵלֶ֖יךָ וִֽיחֻנֶּֽךָּ׃", "Ya’er Adonai panav eilecha vichuneka.", gold-he: gold-all-verses, gold-tr: false)
  verse(2, "יִשָּׂ֨א יְיָ֤ ׀ פָּנָיו֙ אֵלֶ֔יךָ וְיָשֵׂ֥ם לְךָ֖ שָׁלֽוֹם׃", "Yisa Adonai panav eilecha v’yasem l’cha shalom.", gold-he: gold-third, gold-tr: gold-third and not gold-all-verses)
})
#if verse-lines {
  feed-mark((type: "english", en: _english, footnote: _note, translates: _range))
} else {
  if eng-facing { pagebreak(weak: true) } else if hands { v(4pt); v(1fr) } else { v(7pt) }
  let en = engn(translates: _range, _english, _note)
  if hands { dcenter(en); v(0.6fr) } else { en }
}
]

// ===================== ADON OLAM =====================
// RH-1B-11 (#45/#33): the closing footnote said "each Shabbat", which lands on a
// Yom-Tov night in the machzor. note: parameter, DEFAULT = the evening's exact
// bytes (shabbat-maariv unchanged); machzor callers pass a day-true variant.
#let adon-olam(sec: "Concluding", id: "concluding.adon-olam@shabbat-maariv", gathered: false,
  four-line: false, drop-note: false,
  verse-gap: none,
  eng-break: true,
  eng-fit: none,
  note: [Often credited to Solomon ibn Gabirol of eleventh-century Spain; its author is unknown. Its closing lines, "into Your hand I entrust my spirit… I will not fear," are also said at bedtime and at the end of life.]) = [
#startprayer("Adon Olam", "אֲדוֹן עוֹלָם", sec: sec, newpage: true, id: id)
#stanza("Adon olam asher malach, b’terem kol y’tzir nivra. L’et na’asa v’cheftzo kol, azai melech sh’mo nikra.",
  "אֲדוֹן עוֹלָם אֲשֶׁר מָלַךְ, בְּטֶרֶם כָּל יְצִיר נִבְרָא. לְעֵת נַעֲשָׂה בְחֶפְצוֹ כֹּל, אֲזַי מֶלֶךְ שְׁמוֹ נִקְרָא.", four-line: four-line, rows: ((4, 4, 4, 4), (4, 4, 4, 4)))
#if verse-gap != none { v(verse-gap) }
#stanza("V’acharei kichlot hakol, l’vado yimloch nora. V’hu haya v’hu hoveh, v’hu yihyeh b’tif’ara.",
  "וְאַחֲרֵי כִּכְלוֹת הַכֹּל, לְבַדּוֹ יִמְלֹךְ נוֹרָא. וְהוּא הָיָה וְהוּא הֹוֶה, וְהוּא יִהְיֶה בְּתִפְאָרָה.", four-line: four-line, rows: ((3, 3, 4, 3), (3, 3, 4, 3)))
#let AO-E1 = context eng(translates: (1, 2), "Eternal One of all, who was before any form was created; when all was made by Your will, then was Your " + nm() + " made known. And after all has ceased to be, You alone endure, beyond all awe. You were, You are, You will be in glory.")
#if not gathered { AO-E1 }
#if verse-gap != none { v(verse-gap) }
#stanza("V’hu echad v’ein sheni, l’hamshil lo l’hachbira. B’li reshit b’li tachlit, v’lo ha’oz v’hamisra.",
  "וְהוּא אֶחָד וְאֵין שֵׁנִי, לְהַמְשִׁיל לוֹ לְהַחְבִּירָה. בְּלִי רֵאשִׁית בְּלִי תַכְלִית, וְלוֹ הָעֹז וְהַמִּשְׂרָה.", four-line: four-line, rows: ((4, 3, 4, 3), (4, 3, 4, 3)))
#if verse-gap != none { v(verse-gap) }
#stanza("V’hu Eli v’chai go’ali, v’tzur chevli b’et tzara. V’hu nisi umanos li, m’nat kosi b’yom ekra.",
  "וְהוּא אֵלִי וְחַי גּוֹאֲלִי, וְצוּר חֶבְלִי בְּעֵת צָרָה. וְהוּא נִסִּי וּמָנוֹס לִי, מְנָת כּוֹסִי בְּיוֹם אֶקְרָא.", four-line: four-line, rows: ((4, 4, 4, 4), (4, 4, 4, 4)))
#let AO-E2 = eng(translates: (3, 4), "You are One; there is no second to compare or set beside You. Without beginning, without end: Yours is the strength, and Yours all that is. You are my God, my living Redeemer, my Rock in time of trouble; my banner, my refuge, the portion of my cup on the day I call.")
#if not gathered { AO-E2 }
// R-0803-471(10) (Daniel, 2026-08-18): the closing stanza leaves the gold. Gold means a
// convergence the room arrives at together; Adon Olam is sung whole, so the last stanza is
// not a convergence — it is the end of the song. sealn() is chatimah's ink-only sibling, so
// the seal keeps its shape, its weight and its feed type and loses only the colour.
#if verse-gap != none { v(verse-gap) }
#sealn("B’yado afkid ruchi, b’et ishan v’a’ira. V’im ruchi g’viyati, Adonai li v’lo ira.",
  "בְּיָדוֹ אַפְקִיד רוּחִי, בְּעֵת אִישַׁן וְאָעִירָה. וְעִם רוּחִי גְּוִיָּתִי, יְיָ לִי וְלֹא אִירָא.",
  four-line: four-line, plain: four-line, rows: ((3, 3, 3, 4), (3, 3, 3, 4)))
#let AO-E3S = "Into Your hand I entrust my spirit, when I sleep and when I wake; and with my spirit, my body too. The Eternal is with me; I will not fear."
#let AO-E3 = if drop-note { eng(translates: 5, AO-E3S) } else { engn(translates: 5, AO-E3S, note) }
#if gathered [#(if eng-break { engbreak() })#(if eng-fit != none { fit(eng-fit.at(0), gap: eng-fit.at(1), [#AO-E1#AO-E2#AO-E3]) } else [#AO-E1#AO-E2#AO-E3])] else [#AO-E3]
// R-0803-243.3 (tail half): Adon Olam's three closing translations are bound into one
// keeptail group. The last one is two lines long and its note is six, so at a page foot the
// note used to spill across the leaf — in all three volumes, since all three call this
// function. Bound, the group moves whole and the note travels with it.
// R-0803-471(11) (Daniel, 2026-08-18): "can't we get the translation of Adon Olam on the same
// page?" The three closing translations were bound into one keeptail group at the END of the
// unit (R-0803-243.3, to stop the last note spilling), which put the whole English a leaf away
// from the Hebrew it renders. Each block now sits under the stanzas it translates, the way Mi
// Chamocha does since R-0803-458(3), so Hebrew and English share a page by construction and no
// group has to be held together to make it true.
]

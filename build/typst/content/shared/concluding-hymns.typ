#import "../../book.typ": *

// Ein Keloheinu and Yigdal, PROMOTED here 2026-07-29 (W7-a-i) from
// shacharit/concluding.typ so a second volume can reuse them by REFERENCE rather
// than by transplant. RH-CMP-COV-2-1 rules both into the machzor's Concluding and
// says to "byte-reuse the shipped units" -- which only a shared definition can
// actually guarantee. This repo has paid for the alternative twice: RH-1B2-5 found
// a whole Adon Olam stanza missing from a transplanted copy, and `hoveh` had to be
// fixed at three separate sources. Same promotion pattern as book.typ's `ts`.
//
// The bytes are unchanged from the shipped Shacharit file; only `sec:` and `id:`
// are parameters, because those are the only things that differ per volume.
// Governing rulings, already made -- do not re-decide here:
//   SH-37 keeps Ein Keloheinu's Kaveh lead-in and ketoret coda, and cuts Al Tira.
//   SH-38 prints Yigdal's three hard-doctrine lines plainly, with the footnote.
//   RH-1CD-18c dropped the vowel-separating apostrophe in kadoneinu/chadoneinu/
//     ladoneinu; TOFU-1 removed Yigdal's two stray ta'amim (they printed as boxes).
//   The spelling is Keloheinu, NOT Keiloheinu -- the latter exists only in campaign
//     documents, and `unit-lookup` folds apostrophes and case, not spellings.

// R-0803-205 (2026-08-11): two machzor-ruled params, both defaulted to today's
// behavior so the shipped Shacharit call site renders byte-identically (the
// WAVE-M1 parameterization pattern, concluding-body.typ). `intro: false` cuts
// the two preceding verse-paragraphs — the Kaveh el Adonai lead-in and the Ein
// kadosh couplet, which SH-37 KEEPS for Shabbat — together with their English.
// `interleave: true` sets each English under the paragraph it translates. The
// English blocks are bound once below and emitted in either order — no text
// retyped. — WAVE-SH.
// R-0803-228 (Daniel's revoked-exemption ruling, 2026-08-12): `split: false` —
// defaulted to today's behavior, so every existing call site (both Shabbat
// volumes) renders byte-identically. `split: true` (wired ONLY at the machzor's
// RH call site, concluding-rh.typ) inserts one weak pagebreak before the last
// two lines — "Ata hu Eloheinu..." and the ketoret coda ("Ata hu shehiktiru
// avoteinu...", already its own named unit per SH-37) — text UNCHANGED, byte-
// identical; only the page they land on moves. Needed because Aleinu (the very
// next unit) is spread:"rise" (forced verso): if this unit's own span comes out
// an ODD page-count from its own verso start, the forced verso lands clean with
// no gap; an EVEN count strands a genuinely blank leaf between them. Splitting
// before BOTH remaining lines (not just the coda) keeps the second page's ink
// comfortably clear of the near-blank band, not just barely off it. Same
// principle as R-0803-226/227 (the merged Shofar section opener) — parity
// arithmetic, not new content.
#let ein-keloheinu(sec: "Concluding",
    id: "concluding.ein-keloheinu@shabbat-shacharit",
    intro: true, interleave: false, split: false) = [
#startprayer("Ein Keloheinu", "אֵין כֵּאלֹהֵינוּ", sec: sec, newpage: true, id: id)
#let EK-E1 = eng("Hope in the Eternal; be strong, and let your heart take courage — hope in the Eternal.")  // KEPT per SH-37 — Kaveh lead-in English (Ps 27:14)
#let EK-E2 = eng("There is none holy like the Eternal, none besides You; no rock like our God. For who is God but the Eternal? Who is a rock but our God?")  // Ein kadosh couplet — KEPT (SH-37 resolved the Kaveh lead-in + ketoret coda; the couplet itself was never a cut-candidate, so no open gate applies — tag cleared)
#let EK-E3 = eng("There is none like our God, none like our Source, none like our Shelter, none like the One who saves us. Who is like our God, like our Source, like our Shelter, like the One who saves us?")
// EK-E4A + " " + EK-E4B reconstructs the shipped engn string exactly (WAVE-M1 idiom).
#let EK-E4A = "We give thanks to our God, to our Source, to our Shelter, to the One who saves us. Blessed is our God, our Source, our Shelter, the One who saves us."
#let EK-E4B = "You are our God, our Source, our Shelter, the One who saves us."
#let EK-NOTE = [The first letters of the three acrostic lines — #emph[Ein], #emph[Mi], #emph[Nodeh] — spell #emph[Amen]: the song teaches itself, so that even a child singing it says "amen" without knowing. Four names climb the same rung four times, and the tune carries what the words only point at.]
#let EK-E5 = eng("You are the One before whom our ancestors burned the incense of spices.")  // KEPT per SH-37 — ketoret coda English (pairs with the ketoret Hebrew above); prints last and takes the Temple-incense footnote below
#if intro [
#rubric([Psalm 27:14.])  // KEPT per SH-37
#stanza("Kaveh el Adonai, chazak v’ya’ametz libecha, v’kaveh el Adonai.",
  "קַוֵּה אֶל יְיָ. חֲזַק וְיַאֲמֵץ לִבֶּךָ. וְקַוֵּה אֶל יְיָ.")
#if interleave { EK-E1 }
#stanza("Ein kadosh k’Adonai, ki ein biltecha, v’ein tzur keloheinu. Ki mi eloah mibal’adei Adonai, umi tzur zulati Eloheinu.",
  "אֵין קָדוֹשׁ כַּיְיָ. כִּי אֵין בִּלְתֶּךָ. וְאֵין צוּר כֵּאלֹהֵינוּ. כִּי מִי אֱלוֹהַּ מִבַּלְעֲדֵי יְיָ. וּמִי צוּר זוּלָתִי אֱלֹהֵינוּ.")
#if interleave { EK-E2 }
]
#stanza("Ein keloheinu, ein kadoneinu, ein k’malkeinu, ein k’moshi’einu. Mi cheloheinu, mi chadoneinu, mi ch’malkeinu, mi ch’moshi’einu.",
  "אֵין כֵּאלֹהֵינוּ. אֵין כַּאדוֹנֵינוּ. אֵין כְּמַלְכֵּנוּ. אֵין כְּמוֹשִׁיעֵנוּ. מִי כֵּאלֹהֵינוּ. מִי כַאדוֹנֵינוּ. מִי כְמַלְכֵּנוּ. מִי כְמוֹשִׁיעֵנוּ.")
#if interleave { EK-E3 }
#stanza("Nodeh leloheinu, nodeh ladoneinu, nodeh l’malkeinu, nodeh l’moshi’einu. Baruch Eloheinu, baruch Adoneinu, baruch Malkeinu, baruch Moshi’einu.",
  "נוֹדֶה לֵאלֹהֵינוּ. נוֹדֶה לַאדוֹנֵינוּ. נוֹדֶה לְמַלְכֵּנוּ. נוֹדֶה לְמוֹשִׁיעֵנוּ. בָּרוּךְ אֱלֹהֵינוּ. בָּרוּךְ אֲדוֹנֵינוּ. בָּרוּךְ מַלְכֵּנוּ. בָּרוּךְ מוֹשִׁיעֵנוּ.")
#if interleave { engn(EK-E4A, EK-NOTE) }
#if split { pagebreak(weak:true) }
#stanza("Ata hu Eloheinu, ata hu Adoneinu, ata hu Malkeinu, ata hu Moshi’einu.",
  "אַתָּה הוּא אֱלֹהֵינוּ. אַתָּה הוּא אֲדוֹנֵינוּ. אַתָּה הוּא מַלְכֵּנוּ. אַתָּה הוּא מוֹשִׁיעֵנוּ.")
#if interleave { eng(EK-E4B) }
#stanza("Ata hu shehiktiru avoteinu l’fanecha et k’toret hasamim.",  // KEPT per SH-37 (ketoret coda)
  "אַתָּה הוּא. שֶׁהִקְטִירוּ אֲבוֹתֵינוּ לְפָנֶיךָ. אֶת קְטֹרֶת הַסַּמִּים.")
#if interleave { EK-E5 }
#if not interleave {
  if intro { EK-E1; EK-E2 }
  EK-E3
  engn(EK-E4A + " " + EK-E4B, EK-NOTE)
  EK-E5
}
]

// R-0803-205 (2026-08-11): `compact: false` — the default is the shipped
// Shacharit setting, byte-identical. `compact: true` is the machzor's
// "compressed hard" ruling: inter-stanza and inter-paragraph vertical space is
// tightened (set block/par spacing only — existing primitives, nothing in
// book.typ touched) and each English run is set directly under the verse group
// it translates. The thirteen lines and eight English runs are bound ONCE below
// and emitted in either arrangement — no words change. — WAVE-SH.
#let yigdal(sec: "Concluding",
    id: "concluding.yigdal@shabbat-shacharit",
    compact: false) = [
#startprayer("Yigdal", "יִגְדַּל", sec: sec, newpage: true, id: id)
#let YG-S = (
stanza("Yigdal Elohim chai v’yishtabach, nimtza v’ein et el m’tzi’uto.",
  "יִגְדַּל אֱלֹהִים חַי וְיִשְׁתַּבַּח, נִמְצָא וְאֵין עֵת אֶל מְצִיאוּתוֹ.", label: "1"),
stanza("Echad v’ein yachid k’yichudo, ne’elam v’gam ein sof l’achduto.",
  "אֶחָד וְאֵין יָחִיד כְּיִחוּדוֹ, נֶעְלָם וְגַם אֵין סוֹף לְאַחְדוּתוֹ.", label: "2"),
stanza("Ein lo d’mut haguf v’eino guf, lo na’aroch elav k’dushato.",
  "אֵין לוֹ דְמוּת הַגּוּף וְאֵינוֹ גוּף, לֹא נַעֲרֹךְ אֵלָיו קְדֻשָּׁתוֹ.", label: "3"),
stanza("Kadmon l’chol davar asher nivra, rishon v’ein reishit l’reishito.",
  "קַדְמוֹן לְכָל דָּבָר אֲשֶׁר נִבְרָא, רִאשׁוֹן וְאֵין רֵאשִׁית לְרֵאשִׁיתוֹ.", label: "4"),
stanza("Hino adon olam l’chol notzar, yoreh g’dulato umalchuto.",
  "הִנּוֹ אֲדוֹן עוֹלָם לְכָל נוֹצָר, יוֹרֶה גְדֻלָּתוֹ וּמַלְכוּתוֹ.", label: "5"),
stanza("Shefa n’vu’ato n’tano, el anshei s’gulato v’tif’arto.",
  "שֶׁפַע נְבוּאָתוֹ נְתָנוֹ, אֶל אַנְשֵׁי סְגֻלָּתוֹ וְתִפְאַרְתּוֹ.", label: "6"),
stanza("Lo kam b’Yisra’el k’Moshe od, navi umabit et t’munato.",
  "לֹא קָם בְּיִשְׂרָאֵל כְּמֹשֶׁה עוֹד, נָבִיא וּמַבִּיט אֶת תְּמוּנָתוֹ.", label: "7"),
stanza("Torat emet natan l’amo El, al yad n’vio ne’eman beito.",
  "תּוֹרַת אֱמֶת נָתַן לְעַמּוֹ אֵל, עַל יַד נְבִיאוֹ נֶאֱמַן בֵּיתוֹ.", label: "8"),
stanza("Lo yachalif ha’El v’lo yamir dato, l’olamim l’zulato.",
  "לֹא יַחֲלִיף הָאֵל וְלֹא יָמִיר דָּתוֹ, לְעוֹלָמִים לְזוּלָתוֹ.", label: "9"),
stanza("Tzofeh v’yodea s’tareinu, mabit l’sof davar b’kadmuto.",
  "צוֹפֶה וְיוֹדֵעַ סְתָרֵינוּ, מַבִּיט לְסוֹף דָּבָר בְּקַדְמוּתוֹ.", label: "10"),
stanza("Gomel l’ish chesed k’mif’alo, noten l’rasha ra k’rish’ato.",  // SH-38 (RULED): reward/punishment — English rendered plainly below; tag cleared
  "גּוֹמֵל לְאִישׁ חֶסֶד כְּמִפְעָלוֹ, נוֹתֵן לְרָשָׁע רַע כְּרִשְׁעָתוֹ.", label: "11"),
stanza("Yishlach l’ketz hayamin m’shicheinu, lifdot m’chakei ketz y’shu’ato.",  // SH-38 (RULED): personal messiah — English rendered plainly below; tag cleared
  "יִשְׁלַח לְקֵץ הַיָּמִין מְשִׁיחֵנוּ, לִפְדּוֹת מְחַכֵּי קֵץ יְשׁוּעָתוֹ.", label: "12"),
)
#let YG-SEAL = sealn("Meitim y’chayeh El b’rov chasdo, baruch adei ad shem t’hilato.",  // SH-38 (RULED): bodily resurrection — English rendered plainly below; tag cleared
  "מֵתִים יְחַיֶּה אֵל בְּרֹב חַסְדּוֹ, בָּרוּךְ עֲדֵי עַד שֵׁם תְּהִלָּתוֹ.")
#let YG-E = (
eng("Great is the living God, and praised: existing, beyond any moment we could bound. One, and there is no oneness like that oneness — hidden, and endless in Your unity."),
eng("You have no bodily form and are not a body; nothing can measure Your holiness. Before all that was created, first — with no beginning to Your beginning."),
eng("Behold, the Eternal of the world, to every creature teaching Your greatness and Your endless reach. You poured out the gift of prophecy upon the people of Your treasure and Your splendor."),
eng("None arose in Israel like Moses again — a prophet who beheld Your very likeness. A Torah of truth You gave Your people, through Your prophet, the trusted one of Your house."),
eng("God will not exchange nor alter that teaching — never, for any other. You watch and know our secrets, seeing the end of a thing in its beginning."),
eng("You reward the good according to their deeds, and repay the wicked their evil according to their wickedness."),  // SH-38: rendered plainly, as the Hebrew has it
eng("At the end of days You will send our messiah, to redeem those who wait for the end of Your deliverance."),  // SH-38: rendered plainly, as the Hebrew has it
)
#let YG-EN = engn("God will revive the dead, in the fullness of divine love — blessed forever is the Name of that praise.",  // SH-38 as amended by R-0803-250 / P2-SHATZ-MO-517: the object no longer fronts, so "the dead God" cannot be misread as a phrase
  [Yigdal versifies Maimonides' "Thirteen Principles of Faith" into one singable poem. Its last three lines carry the tradition's hardest claims, printed plainly, as the Hebrew has them.])
#if compact [
// English runs group the verses 1–2 · 3–4 · 5–6 · 7–8 · 9–10 · 11 · 12 · 13 (seal);
// each run sets directly under its group.
#set block(spacing: 2pt)
#set par(spacing: 2pt)
#YG-S.at(0)#YG-S.at(1)#YG-E.at(0)
#YG-S.at(2)#YG-S.at(3)#YG-E.at(1)
#YG-S.at(4)#YG-S.at(5)#YG-E.at(2)
#YG-S.at(6)#YG-S.at(7)#YG-E.at(3)
#YG-S.at(8)#YG-S.at(9)#YG-E.at(4)
#YG-S.at(10)#YG-E.at(5)
#YG-S.at(11)#YG-E.at(6)
#YG-SEAL#YG-EN
] else [
#YG-S.join()
#YG-SEAL
#YG-E.join()
#YG-EN
]
]

// ============================================================================
// R-0803-514(2) (Daniel, RN-19, 2026-08-24) — THE COMPACT LITANY DEVICE.
//
// WHY IT EXISTS. A call-and-response litany is a column of very short lines, and
// the full stanza() grid is built for paragraphs: each acclamation took a stanza
// row PLUS a full-width English paragraph beneath it, so nine four-word lines
// spread over two pages. Daniel, reading folios 146-147: "cannot have a layout
// that looks like that -- hard to use, way too much space, now on two pages."
//
// WHAT IT IS. One unbreakable row per acclamation, on the book's own left/right
// axis: transliteration and its English STACKED in the left cell, tight, with the
// Hebrew opposite them in the right cell -- the call-row idiom class (shofar.typ's
// call-row is the same thought for the shofar blasts). The type sizes are the
// book's: 10.5pt italic transliteration, 10.5pt English, David Libre Hebrew.
// The feed marks are the SAME TWO MARKS stanza() + eng() emit, in the same order,
// so the litany still reads to the web feed, the content floor and the Hebrew
// census exactly as it did.
//
// ADDITIVE: no existing call site uses it, so every volume that does not call it
// is byte-identical by construction. `note:` carries a teaching footnote on the
// English, the way engn() does, for the line that closes the litany.
// ============================================================================
#let litany-row(tr, he, en, note: none) = {
  feed-mark((type:"stanza", tr:tr, he:he, label:none, gold:false, sung:false))
  feed-mark(if note == none { (type:"english", en:en, gold:false) }
            else { (type:"english", en:en, footnote:note) })
  block(breakable:false, width:100%, {
    grid(columns:(1fr,1.05fr), column-gutter:18pt, align:(left+top,right+top),
      [#set par(leading:0.72em)
       #text(size:10.5pt, style:"italic", fill:rgb("#4a4a52"))[#tr]\
       #text(size:10.5pt, fill:rgb("#2e2c26"))[#en#if note != none { footnote(note) }]],
      [#text(font:"David Libre", lang:"he", dir:rtl, fill:TWID, size:13.5pt)[#he]])
    v(5pt)
  })
}

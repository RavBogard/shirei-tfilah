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
#let _tp(id, sh, rh) = if id == none { none } else if id.ends-with("@shabbat-shacharit") { sh } else if id.ends-with("@rh-shacharit") { rh } else { none }

#let ein-keloheinu(sec: "Concluding",
    id: "concluding.ein-keloheinu@shabbat-shacharit",
    intro: true, interleave: false, split: false,
    mi-break: false, heb-stops: true) = [
#startprayer("Ein Keloheinu", "אֵין כֵּאלֹהֵינוּ", sec: sec, newpage: true, id: id)
#let EK-E1 = eng(translates: _tp(id, 1, none), "Hope in the Eternal; be strong, and let your heart take courage — hope in the Eternal.")  // KEPT per SH-37 — Kaveh lead-in English (Ps 27:14)
#let EK-E2 = eng(translates: _tp(id, 2, none), "There is none holy like the Eternal, none besides You; no rock like our God. For who is God but the Eternal? Who is a rock but our God?")  // Ein kadosh couplet — KEPT (SH-37 resolved the Kaveh lead-in + ketoret coda; the couplet itself was never a cut-candidate, so no open gate applies — tag cleared)
#let EK-E3 = eng(translates: _tp(id, 3, 1), "There is none like our God, none like our Source, none like our Shelter, none like the One who saves us. Who is like our God, like our Source, like our Shelter, like the One who saves us?")
// EK-E4A + " " + EK-E4B reconstructs the shipped engn string exactly (WAVE-M1 idiom).
#let EK-E4A = "We give thanks to our God, to our Source, to our Shelter, to the One who saves us. Blessed is our God, our Source, our Shelter, the One who saves us."
#let EK-E4B = "You are our God, our Source, our Shelter, the One who saves us."
#let EK-NOTE = [The first letters of the three acrostic lines — #emph[Ein], #emph[Mi], #emph[Nodeh] — spell #emph[Amen]: the song teaches itself, so that even a child singing it says "amen" without knowing. Four names climb the same rung four times, and the tune carries what the words only point at.]
#let EK-E5 = eng(translates: _tp(id, 6, 4), "You are the One before whom our ancestors burned the incense of spices.")  // KEPT per SH-37 — ketoret coda English (pairs with the ketoret Hebrew above); prints last and takes the Temple-incense footnote below
#if intro [
#rubric([Psalm 27:14.])  // KEPT per SH-37
#stanza("Kaveh el Adonai, chazak v’ya’ametz libecha, v’kaveh el Adonai.",
  "קַוֵּה אֶל יְיָ. חֲזַק וְיַאֲמֵץ לִבֶּךָ. וְקַוֵּה אֶל יְיָ.")
#if interleave { EK-E1 }
#stanza("Ein kadosh k’Adonai, ki ein biltecha, v’ein tzur keloheinu. Ki mi eloah mibal’adei Adonai, umi tzur zulati Eloheinu.",
  "אֵין קָדוֹשׁ כַּיְיָ. כִּי אֵין בִּלְתֶּךָ. וְאֵין צוּר כֵּאלֹהֵינוּ. כִּי מִי אֱלוֹהַּ מִבַּלְעֲדֵי יְיָ. וּמִי צוּר זוּלָתִי אֱלֹהֵינוּ.")
#if interleave { EK-E2 }
]
#if mi-break {
  stanza([Ein keloheinu, ein kadoneinu, ein k’malkeinu, ein k’moshi’einu. \ Mi cheloheinu, mi chadoneinu, mi ch’malkeinu, mi ch’moshi’einu.],
    [אֵין כֵּאלֹהֵינוּ. אֵין כַּאדוֹנֵינוּ. אֵין כְּמַלְכֵּנוּ. אֵין כְּמוֹשִׁיעֵנוּ. \ מִי כֵּאלֹהֵינוּ. מִי כַאדוֹנֵינוּ. מִי כְמַלְכֵּנוּ. מִי כְמוֹשִׁיעֵנוּ.])
} else {
  stanza("Ein keloheinu, ein kadoneinu, ein k’malkeinu, ein k’moshi’einu. Mi cheloheinu, mi chadoneinu, mi ch’malkeinu, mi ch’moshi’einu.",
    "אֵין כֵּאלֹהֵינוּ. אֵין כַּאדוֹנֵינוּ. אֵין כְּמַלְכֵּנוּ. אֵין כְּמוֹשִׁיעֵנוּ. מִי כֵּאלֹהֵינוּ. מִי כַאדוֹנֵינוּ. מִי כְמַלְכֵּנוּ. מִי כְמוֹשִׁיעֵנוּ.")
}
#if interleave { EK-E3 }
#stanza("Nodeh leloheinu, nodeh ladoneinu, nodeh l’malkeinu, nodeh l’moshi’einu. Baruch Eloheinu, baruch Adoneinu, baruch Malkeinu, baruch Moshi’einu.",
  "נוֹדֶה לֵאלֹהֵינוּ. נוֹדֶה לַאדוֹנֵינוּ. נוֹדֶה לְמַלְכֵּנוּ. נוֹדֶה לְמוֹשִׁיעֵנוּ. בָּרוּךְ אֱלֹהֵינוּ. בָּרוּךְ אֲדוֹנֵינוּ. בָּרוּךְ מַלְכֵּנוּ. בָּרוּךְ מוֹשִׁיעֵנוּ.")
#if interleave { engn(translates: _tp(id, 4, 2), EK-E4A, EK-NOTE) }
#if split { pagebreak(weak:true) }
#stanza("Ata hu Eloheinu, ata hu Adoneinu, ata hu Malkeinu, ata hu Moshi’einu.",
  "אַתָּה הוּא אֱלֹהֵינוּ. אַתָּה הוּא אֲדוֹנֵינוּ. אַתָּה הוּא מַלְכֵּנוּ. אַתָּה הוּא מוֹשִׁיעֵנוּ.")
#if interleave { eng(translates: _tp(id, 5, 3), EK-E4B) }
#stanza("Ata hu shehiktiru imoteinu va’avoteinu l’fanecha et k’toret hasamim.",  // KEPT per SH-37 (ketoret coda)
  if heb-stops { "אַתָּה הוּא. שֶׁהִקְטִירוּ אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ לְפָנֶיךָ. אֶת קְטֹרֶת הַסַּמִּים." } else { "אַתָּה הוּא שֶׁהִקְטִירוּ אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ לְפָנֶיךָ אֶת קְטֹרֶת הַסַּמִּים." })
#if interleave { EK-E5 }
#if not interleave {
  if intro { EK-E1; EK-E2 }
  EK-E3
  engn(translates: _tp(id, (4, 5), (2, 3)), EK-E4A + " " + EK-E4B, EK-NOTE)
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
    opening: "Great is the living God, and praised: existing, beyond any moment we could bound.",
    id: "concluding.yigdal@shabbat-shacharit",
    compact: false,
    note-a: none,
    note-b: none,
    eng-break: false,
    eng-fit: none,
    numbers: true,
    loose-close: false,
    you-throughout: false) = [
#startprayer("Yigdal", "יִגְדַּל", sec: sec, newpage: true, id: id)
#let YG-S = (
stanza("Yigdal Elohim chai v’yishtabach, nimtza v’ein et el m’tzi’uto.",
  "יִגְדַּל אֱלֹהִים חַי וְיִשְׁתַּבַּח, נִמְצָא וְאֵין עֵת אֶל מְצִיאוּתוֹ.", rows: ((4, 5), (4, 5)), label: if numbers { "1" } else { none }),
stanza("Echad v’ein yachid k’yichudo, ne’elam v’gam ein sof l’achduto.",
  "אֶחָד וְאֵין יָחִיד כְּיִחוּדוֹ, נֶעְלָם וְגַם אֵין סוֹף לְאַחְדוּתוֹ.", rows: ((4, 5), (4, 5)), label: if numbers { "2" } else { none }),
stanza("Ein lo d’mut haguf v’eino guf, lo na’aroch elav k’dushato.",
  "אֵין לוֹ דְמוּת הַגּוּף וְאֵינוֹ גוּף, לֹא נַעֲרֹךְ אֵלָיו קְדֻשָּׁתוֹ.", rows: ((6, 4), (6, 4)), label: if numbers { "3" } else { none }),
stanza("Kadmon l’chol davar asher nivra, rishon v’ein reshit l’reshito.",
  "קַדְמוֹן לְכָל דָּבָר אֲשֶׁר נִבְרָא, רִאשׁוֹן וְאֵין רֵאשִׁית לְרֵאשִׁיתוֹ.", rows: ((5, 4), (5, 4)), label: if numbers { "4" } else { none }),
stanza("Hino adon olam l’chol notzar, yoreh g’dulato umalchuto.",
  "הִנּוֹ אֲדוֹן עוֹלָם לְכָל נוֹצָר, יוֹרֶה גְדֻלָּתוֹ וּמַלְכוּתוֹ.", rows: ((5, 3), (5, 3)), label: if numbers { "5" } else { none }),
stanza("Shefa n’vu’ato n’tano, el anshei s’gulato v’tif’arto.",
  "שֶׁפַע נְבוּאָתוֹ נְתָנוֹ, אֶל אַנְשֵׁי סְגֻלָּתוֹ וְתִפְאַרְתּוֹ.", rows: ((3, 4), (3, 4)), label: if numbers { "6" } else { none }),
stanza("Lo kam b’Yisra’el k’Moshe od, navi umabit et t’munato.",
  "לֹא קָם בְּיִשְׂרָאֵל כְּמֹשֶׁה עוֹד, נָבִיא וּמַבִּיט אֶת תְּמוּנָתוֹ.", rows: ((5, 4), (5, 4)), label: if numbers { "7" } else { none }),
stanza("Torat emet natan l’amo El, al yad n’vi’o ne’eman beito.",
  "תּוֹרַת אֱמֶת נָתַן לְעַמּוֹ אֵל, עַל יַד נְבִיאוֹ נֶאֱמַן בֵּיתוֹ.", rows: ((5, 5), (5, 5)), label: if numbers { "8" } else { none }),
stanza("Lo yachalif ha’El v’lo yamir dato, l’olamim l’zulato.",
  "לֹא יַחֲלִיף הָאֵל וְלֹא יָמִיר דָּתוֹ, לְעוֹלָמִים לְזוּלָתוֹ.", rows: ((6, 2), (6, 2)), label: if numbers { "9" } else { none }),
stanza("Tzofeh v’yode’a s’tareinu, mabit l’sof davar b’kadmuto.",
  "צוֹפֶה וְיוֹדֵעַ סְתָרֵינוּ, מַבִּיט לְסוֹף דָּבָר בְּקַדְמוּתוֹ.", rows: ((3, 4), (3, 4)), label: if numbers { "10" } else { none }),
stanza("Gomel l’ish chesed k’mif’alo, noten l’rasha ra k’rish’ato.",  // SH-38 (RULED): reward/punishment — English rendered plainly below; tag cleared
  "גּוֹמֵל לְאִישׁ חֶסֶד כְּמִפְעָלוֹ, נוֹתֵן לְרָשָׁע רַע כְּרִשְׁעָתוֹ.", rows: ((4, 4), (4, 4)), label: if numbers { "11" } else { none }),
stanza("Yishlach l’ketz hayamin m’shicheinu, lifdot m’chakei ketz y’shu’ato.",  // SH-38 (RULED): personal messiah — English rendered plainly below; tag cleared
  "יִשְׁלַח לְקֵץ הַיָּמִין מְשִׁיחֵנוּ, לִפְדּוֹת מְחַכֵּי קֵץ יְשׁוּעָתוֹ.", rows: ((4, 4), (4, 4)), label: if numbers { "12" } else { none }),
)
#let YG-SEAL = sealn("Meitim y’chayeh El b’rov chasdo, baruch adei ad shem t’hilato.",  // SH-38 (RULED): bodily resurrection — English rendered plainly below; tag cleared
  "מֵתִים יְחַיֶּה אֵל בְּרֹב חַסְדּוֹ, בָּרוּךְ עֲדֵי עַד שֵׁם תְּהִלָּתוֹ.")
#let YG-E = (
eng(translates: _tp(id, (1, 2), (1, 2)), opening + " One, and there is no oneness like Yours: hidden, and endless in Your unity."),
eng(translates: _tp(id, (3, 4), (3, 4)), "You have no bodily form and are not a body; nothing can measure Your holiness. Before all that was created, first, with no beginning to Your beginning."),
eng(translates: _tp(id, (5, 6), (5, 6)), "You are Sovereign of the world, showing every creature Your greatness and Your reign. You poured out the gift of prophecy upon the people of Your treasure and Your splendor."),
eng(translates: _tp(id, (7, 8), (7, 8)), "None arose in Israel like Moses again, a prophet who beheld Your very likeness. A Torah of truth You gave Your people, through Your prophet, the trusted one of Your house."),
{ let s = (if you-throughout { "You" } else { "God" }) + " will never exchange or alter that teaching for any other. You watch and know our secrets, seeing the end of a thing in its beginning."
  if note-a == none { eng(translates: _tp(id, (9, 10), (9, 10)), s) } else { engn(translates: _tp(id, (9, 10), (9, 10)), s, note-a) } },
eng(translates: _tp(id, 11, 11), if loose-close { "Kindness answers the one who acts with kindness, and harm returns to the one who does harm." } else { "You reward the good according to their deeds, and repay the wicked their evil according to their wickedness." }),  // SH-38: rendered plainly, as the Hebrew has it
{ let s = if loose-close { "At the end of days a world redeemed will come, for those who wait for Your deliverance." } else { "At the end of days You will send our messiah, to redeem those who wait for the end of Your deliverance." }  // SH-38: rendered plainly, as the Hebrew has it
  if note-b == none { eng(translates: _tp(id, 12, 12), s) } else { engn(translates: _tp(id, 12, 12), s, note-b) } },
)
#let YG-EN = engn(translates: _tp(id, 13, 13), if you-throughout { "You give life to all / revive the dead, in the fullness of Your love; blessed forever is Your praised Name." } else if loose-close { "God gives life to all / revives the dead, in the fullness of divine love; blessed forever is the Name of that praise." } else { "God will revive the dead, in the fullness of divine love; blessed forever is the Name of that praise." },
  [#emph[Yigdal] sets the Rambam’s thirteen principles of faith (Maimonides, Commentary on the Mishnah, Sanhedrin 10:1) as a poem, one line for each. It is attributed to Daniel ben Judah of Rome, in the fourteenth century.])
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
#if eng-break [
#engbreak()
#set block(spacing: 9pt)
#set par(spacing: 9pt)
#(if eng-fit != none { fit(eng-fit.at(0), gap: eng-fit.at(1), [#YG-E.join()#YG-EN]) } else [#YG-E.join()#YG-EN])
] else [
#YG-E.join()
#YG-EN
]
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
#let litany-row(tr, he, en, note: none, translates: none) = {
  feed-mark((type:"stanza", tr:tr, he:he, label:none, gold:false, sung:false))
  feed-mark(_engmark(if note == none { (type:"english", en:en, gold:false) }
            else { (type:"english", en:en, footnote:note) }, translates))
  block(breakable:LPMODE, width:100%, {
    if LPMODE {
      lp-stream(
        [#text(font:"David Libre", lang:"he", dir:rtl, fill:TWID, size:HBSIZE)[#he]],
        [#text(size:TRSIZE, style:TRSTYLE, fill:TRINK)[#tr]\
         #text(size:ENGSIZE, fill:ENGINK)[#en#if note != none { footnote(note) }]])
    } else {
    grid(columns:(1fr,1.05fr), column-gutter:18pt, align:(left+top,right+top),
      [#set par(leading:0.72em)
       #text(size:10.5pt, style:"italic", fill:TRGRAY)[#tr]\
       #text(size:10.5pt, fill:rgb("#2e2c26"))[#en#if note != none { footnote(note) }]],
      [#text(font:"David Libre", lang:"he", dir:rtl, fill:TWID, size:13.5pt)[#he]])
    }
    v(5pt)
  })
}

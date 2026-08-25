// ============================================================================
// Erev Shabbat table card — Central Reform Congregation
// Five Friday-night table blessings on one laminated sheet, two sides,
// in the design language of Shirei Shabbat.
//
// Palette, fonts, and the eyebrow / stanza / eng / chatimah grammar are lifted
// from build/typst/book.typ. Hebrew, transliteration and English for Candle
// Lighting, Shalom Aleichem and Kiddush are carried over VERBATIM from the
// shipped siddur units (content/shabbat/kabbalat-inline.typ,
// content/shabbat/kiddush.typ, content/20-shalom-aleichem.md). Netilat Yadayim
// and Hamotzi are new here, built on the same blessing prefix byte-for-byte.
//
// GOLD DISCIPLINE: gold ink = the convergence line only. On this card that is
// the Kiddush chatimah, exactly as the book sets it. The three short blessings
// have no chatimah and stay indigo.
//
// Build:  typst compile --font-path fonts --input size=half  (5.5 x 8.5)
//         typst compile --font-path fonts --input size=letter (8.5 x 11)
// ============================================================================

#let SIZE = sys.inputs.at("size", default: "half")
#let HALF = SIZE == "half"

// ---------------- palette (indigo + gold on parchment) ----------------------
#let INK = rgb("#1b1b24")
#let TWID = rgb("#222a54")
#let GOLD = rgb("#bd8a2e")
#let GOLDD = rgb("#8a6416")
#let PARCH = rgb("#fbf7ef")
#let MUT = rgb("#6d6a63")
#let TRLIT = rgb("#4a4a52")
#let ENGC = rgb("#2e2c26")

// ---------------- scale ------------------------------------------------------
#let CARDW = if HALF { 5.5in } else { 8.5in }
#let CARDH = if HALF { 8.5in } else { 11in }
#let MARG = if HALF { 0.28in } else { 0.46in }
#let TRSZ = if HALF { 8.1pt } else { 10.2pt }        // transliteration
#let HESZ = if HALF { 10.4pt } else { 13pt }     // Hebrew
#let ENSZ = if HALF { 7.1pt } else { 9.4pt }    // English translation
#let RUSZ = if HALF { 6.5pt } else { 8pt }     // rubric
#let TTSZ = if HALF { 11pt } else { 14.5pt }       // unit title, English
#let TTHE = if HALF { 12.5pt } else { 15.5pt }     // unit title, Hebrew
#let GAP = if HALF { 1.5pt } else { 3.5pt }          // between units

#set page(width: CARDW, height: CARDH, fill: PARCH,
  margin: (top: MARG, bottom: MARG * (if HALF { 0.7 } else { 0.85 }), left: MARG, right: MARG))
#set text(font: "Libertinus Serif", size: TRSZ, fill: INK, lang: "en")
#set par(justify: false, leading: 0.55em)

// ---------------- primitives ------------------------------------------------
#let hb(s, size: HESZ, weight: "regular") = text(
  font: "David Libre", lang: "he", dir: rtl, fill: TWID, size: size, weight: weight)[#s]
#let hbt(s, size: HESZ) = text(
  font: "Ezra SIL", lang: "he", dir: rtl, fill: TWID, size: size)[#s]
#let eyebrow(s) = text(size: if HALF { 6.8pt } else { 7.5pt },
  tracking: if HALF { 1.8pt } else { 2pt }, fill: GOLDD, weight: "bold")[#upper(s)]
#let eyebrowsm(s) = text(size: if HALF { 6.2pt } else { 7pt },
  tracking: 1.4pt, fill: GOLDD, weight: "bold")[#upper(s)]

// unit title lockup: English bold indigo + Hebrew bold, gold rule beneath
#let unit(en, he) = block(breakable: false, sticky: true, {
  grid(columns: (1fr, auto), align: (left + bottom, right + bottom), column-gutter: 10pt,
    text(size: TTSZ, weight: "bold", fill: TWID)[#en],
    hb(text(weight: "bold")[#he], size: TTHE))
  v(2pt); line(length: 100%, stroke: 0.7pt + GOLD)
})

#let rubric(s) = block(width: 100%, above: if HALF { 3.5pt } else { 5pt },
  below: if HALF { 4.5pt } else { 7.5pt },
  align(center, text(size: RUSZ, style: "italic", fill: MUT)[#s]))

#let stanza(tr, he, label: none, lw: 1fr, rw: 1.05fr) = {
  block(breakable: false, {
    if label != none { eyebrowsm(label); v(1.5pt) }
    grid(columns: (lw, rw), column-gutter: if HALF { 12pt } else { 18pt },
      align: (left + top, right + top),
      [#set par(leading: 0.72em); #text(size: TRSZ, fill: TRLIT)[#tr]],
      hb(he))
  })
  v(if HALF { 1.4pt } else { 2pt })
}

// cantillated variant — ta'amim print on the Kiddush Vayechulu (style guide)
#let ts(tr, he, label: none) = {
  block(breakable: false, {
    if label != none { eyebrowsm(label); v(1.5pt) }
    grid(columns: (1fr, 1.05fr), column-gutter: if HALF { 12pt } else { 18pt },
      align: (left + top, right + top),
      [#set par(leading: 0.72em); #text(size: TRSZ, fill: TRLIT)[#tr]],
      hbt(he))
  })
  v(if HALF { 1.4pt } else { 2pt })
}

// cantillated convergence line — gold in both columns (Ezra SIL Hebrew)
#let tsgold(tr, he) = {
  block(breakable: false, {
    grid(columns: (1fr, 1.05fr), column-gutter: if HALF { 12pt } else { 18pt },
      align: (left + top, right + top),
      [#set par(leading: 0.72em); #text(size: TRSZ, fill: GOLDD, weight: "semibold")[#tr]],
      text(font: "Ezra SIL", lang: "he", dir: rtl, fill: GOLDD, size: HESZ)[#he])
  })
  v(if HALF { 1.4pt } else { 2pt })
}

// the convergence line, dark gold in both columns
#let chatimah(tr, he) = {
  block(breakable: false, {
    grid(columns: (1fr, 1.05fr), column-gutter: if HALF { 12pt } else { 18pt },
      align: (left + top, right + top),
      [#set par(leading: 0.72em); #text(size: TRSZ, fill: GOLDD, weight: "semibold")[#tr]],
      text(font: "David Libre", lang: "he", dir: rtl, fill: GOLDD,
        weight: "medium", size: HESZ)[#he])
  })
  v(if HALF { 1.4pt } else { 2pt })
}

#let eng(s, small: false) = { v(0.5pt); text(size: if small and HALF { ENSZ - 0.7pt } else { ENSZ }, style: "italic", fill: ENGC)[#s]; v(if HALF { 1.4pt } else { 2pt }) }

#let rules() = {
  v(if HALF { 2.5pt } else { 5pt })
  line(length: 100%, stroke: 1.1pt + GOLD)
  v(1.4pt)
  line(length: 100%, stroke: 0.4pt + GOLD)
  v(if HALF { 4pt } else { 7pt })
}

#let colophon(s) = block(breakable: false, width: 100%, {
  line(length: 100%, stroke: 0.4pt + GOLD)
  v(2.5pt)
  align(center, text(size: if HALF { 6.2pt } else { 7pt }, tracking: 0.9pt, fill: MUT)[#upper(s)])
})

// ============================================================================
// SIDE ONE
// ============================================================================
#block(breakable: false, {
  align(center, {
    eyebrow("Central Reform Congregation")
    v(if HALF { 3pt } else { 5pt })
    text(size: if HALF { 19pt } else { 26pt }, weight: "bold", fill: TWID)[Erev Shabbat]
    v(0pt)
    hb(text(weight: "bold")[עֶרֶב שַׁבָּת], size: if HALF { 19pt } else { 25pt })
  })
  rules()
  align(center, text(size: RUSZ + 0.6pt, style: "italic", fill: MUT)[
    Blessings for the Friday night table — at home, or wherever we gather.
  ])
})
#v(GAP + 5pt)

// ---------------- Candle Lighting ----------------
#unit[Lighting the Candles][הַדְלָקַת נֵרוֹת]
#rubric[We kindle the lights, and then, covering our eyes, we bless.]
#stanza(
  "Baruch ata Adonai Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’tzivanu l’hadlik ner shel Shabbat.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְצִוָּנוּ לְהַדְלִיק נֵר שֶׁל שַׁבָּת.",
)
#eng[Blessed are You, HaShem our God, Presence of the universe, who makes us holy with mitzvot and calls us to kindle the light of Shabbat.]

#v(GAP + 3pt)

// ---------------- Shalom Aleichem ----------------
#unit[Shalom Aleichem][שָׁלוֹם עֲלֵיכֶם]
#rubric[Each line is sung three times.]
#stanza(
  "Shalom aleichem, malachei hashalom",
  "שָׁלוֹם עֲלֵיכֶם, מַלְאֲכֵי הַשָּׁלוֹם", lw: 1.15fr, rw: 1fr,
)
#stanza(
  "Bo’achem l’shalom, malachei hashalom",
  "בּוֹאֲכֶם לְשָׁלוֹם, מַלְאֲכֵי הַשָּׁלוֹם", lw: 1.15fr, rw: 1fr,
)
#stanza(
  "Barchuni l’shalom, malachei ha’elyon",
  "בָּרְכוּנִי לְשָׁלוֹם, מַלְאֲכֵי הָעֶלְיוֹן", lw: 1.15fr, rw: 1fr,
)
#stanza(
  "B’tzetchem l’shalom, malachei hashalom",
  "בְּצֵאתְכֶם לְשָׁלוֹם, מַלְאֲכֵי הַשָּׁלוֹם", lw: 1.15fr, rw: 1fr,
)
#eng[Peace upon you, angels of peace. Enter in peace, angels of peace. Bless me in peace, angels of the Most High. Go in peace, angels of peace.]

#if not HALF [
#v(GAP + 3pt)

// ---------------- Blessing the Children ----------------
// Birkat Kohanim (Numbers 6:24–26), Hebrew with ta’amim + house English carried
// VERBATIM from content/shared/concluding-body.typ · priestly-blessing().
// Its third line is gold there — the convergence line — so it stays gold here.
// The "k’Efrayim v’chiMnashe / k’Sara Rivka Rachel v’Lea" lines are NOT set:
// they would need a gendering ruling this card has no business making.
#unit[Blessing the Children][בִּרְכַּת הַבָּנִים]
#rubric[Some place their hands on their children’s heads; some turn and bless one another.]
#ts("Y’varech’cha Adonai v’yishm’recha.", "יְבָרֶכְךָ֥ יְיָ֖ וְיִשְׁמְרֶֽךָ׃")
#ts("Ya’er Adonai panav eilecha vichuneka.", "יָאֵ֨ר יְיָ֧ ׀ פָּנָ֛יו אֵלֶ֖יךָ וִֽיחֻנֶּֽךָּ׃")
#tsgold("Yisa Adonai panav eilecha v’yasem l’cha shalom.", "יִשָּׂ֨א יְיָ֤ ׀ פָּנָיו֙ אֵלֶ֔יךָ וְיָשֵׂ֥ם לְךָ֖ שָׁלֽוֹם׃")
#eng[May the Eternal bless you and keep you. May the Eternal’s face shine upon you and be gracious to you. May the Eternal’s face turn toward you and grant you peace.]
]

#v(1fr)
#colophon[Shirei Shabbat · Central Reform Congregation]

// ============================================================================
// SIDE TWO
// ============================================================================
#pagebreak()

// On the compact card side two opens straight into Kiddush: the running head
// and its double rule cost a third of an inch the Hamotzi needs.
#if not HALF {
  block(breakable: false, {
    align(center, eyebrow("Erev Shabbat · At the Table"))
    rules()
  })
}

// ---------------- Kiddush ----------------
#unit[Kiddush][קִדּוּשׁ]
#rubric[We raise the cup of wine and bless.]
#ts(
  "Vay’chulu hashamayim v’ha’aretz v’chol tz’va’am. Vay’chal Elohim bayom hash’vi’i m’lachto asher asah, vayishbot bayom hash’vi’i mikol m’lachto asher asah. Vay’varech Elohim et yom hash’vi’i vay’kadesh oto, ki vo shavat mikol m’lachto asher bara Elohim la’asot.",
  "וַיְכֻלּ֛וּ הַשָּׁמַ֥יִם וְהָאָ֖רֶץ וְכׇל־צְבָאָֽם׃ וַיְכַ֤ל אֱלֹהִים֙ בַּיּ֣וֹם הַשְּׁבִיעִ֔י מְלַאכְתּ֖וֹ אֲשֶׁ֣ר עָשָׂ֑ה וַיִּשְׁבֹּת֙ בַּיּ֣וֹם הַשְּׁבִיעִ֔י מִכׇּל־מְלַאכְתּ֖וֹ אֲשֶׁ֥ר עָשָֽׂה׃ וַיְבָ֤רֶךְ אֱלֹהִים֙ אֶת־י֣וֹם הַשְּׁבִיעִ֔י וַיְקַדֵּ֖שׁ אֹת֑וֹ כִּ֣י ב֤וֹ שָׁבַת֙ מִכׇּל־מְלַאכְתּ֔וֹ אֲשֶׁר־בָּרָ֥א אֱלֹהִ֖ים לַעֲשֽׂוֹת׃",
  label: "Genesis 2:1–3",
)
#eng(small: true)[The heavens and the earth were finished, and all their vast array. On the seventh day God completed the work that had been made, and rested on the seventh day from all the work. And God blessed the seventh day and made it holy, because on it God rested from all the work of creation.]

#stanza(
  "Baruch ata Adonai, Eloheinu melech ha’olam, borei p’ri hagafen.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם בּוֹרֵא פְּרִי הַגָּפֶן.",
  label: "Blessing over the wine",
)
#eng[Blessed are You, HaShem our God, Source of all being, Creator of the fruit of the vine.]

#stanza(
  "Baruch ata Adonai, Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’ratza vanu, v’Shabbat kodsho b’ahava uvratzon hinchilanu, zikaron l’ma’asei v’reishit. Ki hu yom t’chila l’mikra’ei kodesh, zecher litzi’at mitzrayim.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְרָצָה בָנוּ, וְשַׁבַּת קָדְשׁוֹ בְּאַהֲבָה וּבְרָצוֹן הִנְחִילָנוּ, זִכָּרוֹן לְמַעֲשֵׂה בְרֵאשִׁית. כִּי הוּא יוֹם תְּחִלָּה לְמִקְרָאֵי קֹדֶשׁ, זֵכֶר לִיצִיאַת מִצְרָיִם.",
  label: "Sanctifying the day",
)
#chatimah(
  "Ki vanu vacharta v’otanu kidashta mikol ha’amim, v’Shabbat kodsh’cha b’ahava uvratzon hinchaltanu. Baruch ata Adonai, m’kadesh haShabbat.",
  "כִּי בָנוּ בָחַרְתָּ וְאוֹתָנוּ קִדַּשְׁתָּ מִכָּל הָעַמִּים וְשַׁבַּת קָדְשְׁךָ בְּאַהֲבָה וּבְרָצוֹן הִנְחַלְתָּנוּ. בָּרוּךְ אַתָּה יְיָ, מְקַדֵּשׁ הַשַּׁבָּת.",
)
#eng(small: true)[Blessed are You, HaShem our God, Source of all being: You have made us holy with Your mitzvot and taken delight in us. In love and favor You have given us Your holy Shabbat as an inheritance — a remembrance of the work of creation. It is the first of our sacred days, a reminder of our going-out from Egypt. You chose us from among all peoples and made us holy, and in love and favor You have given us Your holy Shabbat. Blessed are You, who makes Shabbat holy.]

#v(GAP)

#if HALF [
  // COMPACT CARD: the two one-line blessings that follow Kiddush share a single
  // unit lockup, each carrying its own small-caps label — the same grammar the
  // book uses for the sub-parts inside Kiddush ("Blessing over the wine",
  // "Sanctifying the day"). Two full lockups plus two rubrics do not fit here,
  // and shrinking the Hebrew further to buy them would cost more than it gains.
  #unit[Before the Meal][לִפְנֵי הַסְּעוּדָה]
  #rubric[We pour water over our hands and bless; then we lift the challah, bless, and break it.]
  #stanza(
    "Baruch ata Adonai Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’tzivanu al n’tilat yadayim.",
    "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְצִוָּנוּ עַל נְטִילַת יָדָיִם.",
    label: "Washing the hands",
  )
  #eng[Blessed are You, HaShem our God, Presence of the universe, who makes us holy with mitzvot and calls us to lift our hands to the water.]
  #stanza(
    "Baruch ata Adonai Eloheinu melech ha’olam, hamotzi lechem min ha’aretz.",
    "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, הַמּוֹצִיא לֶחֶם מִן הָאָרֶץ.",
    label: "Hamotzi",
  )
  #eng[Blessed are You, HaShem our God, Source of all being, who brings forth bread from the earth.]
] else [
  // ---------------- Netilat Yadayim ----------------
  #unit[Washing the Hands][נְטִילַת יָדַיִם]
  #rubric[We pour water over our hands, and bless before drying them.]
  #stanza(
    "Baruch ata Adonai Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’tzivanu al n’tilat yadayim.",
    "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְצִוָּנוּ עַל נְטִילַת יָדָיִם.",
  )
  #eng[Blessed are You, HaShem our God, Presence of the universe, who makes us holy with mitzvot and calls us to lift our hands to the water.]

  #v(GAP)

  // ---------------- Hamotzi ----------------
  #unit[Hamotzi][הַמּוֹצִיא]
  #rubric[We uncover the challah, lift it, and bless — then break it and pass it to every hand.]
  #stanza(
    "Baruch ata Adonai Eloheinu melech ha’olam, hamotzi lechem min ha’aretz.",
    "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, הַמּוֹצִיא לֶחֶם מִן הָאָרֶץ.",
  )
  #eng[Blessed are You, HaShem our God, Source of all being, who brings forth bread from the earth.]
]

#v(1fr)
#if not HALF { colophon[Shabbat Shalom] }

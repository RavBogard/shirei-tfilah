#import "../../book.typ": *

// Parameterized (approach A, 2026-07-19, PROJECT-REVIEW R-1/A): exposes the Sh’ma
// core as a function so the machzor evening can #include the SAME text under its own
// service section (RH-BOOK-SCOPE: one text across the family, no drift). Defaults
// reproduce the Shabbat-evening call byte-for-byte.
// MEMO-1 W3 (2026-07-26): `vahavta-name:` added so a volume whose manifest names the
// unit differently can resolve it (the machzor's morning list says "V'ahavta"). Default
// unchanged, so the evening and Shacharit callers stay byte-identical. No Hebrew touched.
// R-0803-189 (2026-08-11): `interleave:` added so the machzor can set each English
// paragraph directly under its Hebrew paragraph (V'ahavta · V'haya · Vayomer · L'ma'an).
// The English blocks are bound once below and emitted in one of two orders; the default
// (false) reproduces today's grouped layout byte-for-byte for the Shabbat callers — WAVE-M1.
#let maariv-shma(
  sec: "Sh’ma & Its Blessings",
  shma-id: "shma.the-shma@shabbat-maariv",
  vahavta-id: "shma.vahavta-tzitzit@shabbat-maariv",
  vahavta-name: "V’ahavta & Tzitzit",
  interleave: false,
  // R-0803-513(2) (Daniel, RN-2/RN-6, 2026-08-24): the Sh'ma OPENS ITS OWN PAGE. A weak
  // break on the unit's own startprayer, so Sh'ma and V'ahavta share a page and the next
  // page opens on V'haya -- the morning's layout, which Daniel asked the evening to match.
  // DEFAULT false: every other caller of this shared core stays byte-identical.
  newpage: false,
) = [

// ===================== THE SH’MA =====================
#startprayer("The Sh’ma", "קְרִיאַת שְׁמַע", sec: sec, id: shma-id, newpage: newpage)
// R-0803-513(2): the ruled outcome is Sh'ma + V'ahavta on ONE page with the
// next page OPENING on V'haya. The weak break alone left V'ahavta's two English
// paragraphs stranded past the leaf turn -- 312 characters, an UNRULED severance under
// R-0803-492(3), and a next page that opened on English rather than V'haya. R-0803-205's
// compaction primitive holds the pair whole: block/par spacing only, scoped to this
// unit, and CONDITIONAL on `newpage`, so every other caller is byte-identical.
// Bisected at this tree: the pair came whole at 14pt and not at 15pt; 13pt is taken,
// one step of margin below the threshold, the house discipline. 0pp either way.
#set block(spacing: 13pt) if newpage
#set par(spacing: 13pt) if newpage
// Strategy A (reference-move, Task 1 decision): the five raw literals are bound
// once and referenced BOTH in the printed text() renders and in the two
// content-bearing feed marks — no glyph is re-typed, print stays pixel-identical.
#let SHMA_HE = [שְׁמַ֖#text(size:32pt)[ע] יִשְׂרָאֵ֑ל יְיָ֥ אֱלֹהֵ֖ינוּ יְיָ֥ ׀ אֶחָֽ#text(size:32pt)[ד]׃]
#let SHMA_TR = [Sh’ma Yisra’el, Adonai Eloheinu, Adonai echad.]
#let SHMA_EN = [Listen, Israel: HaShem is our God, HaShem is One.]
#let BSKMLV_HE = [בָּרוּךְ שֵׁם כְּבוֹד מַלְכוּתוֹ לְעוֹלָם וָעֶד.]
#let BSKMLV_LINE = [Baruch shem k’vod malchuto l’olam va’ed. · Blessed is the Name of God's glorious reign, forever and ever.]
#feed-mark((type:"display", unit:shma-id, he:SHMA_HE, tr:SHMA_TR, en:SHMA_EN))
#feed-mark((type:"display", unit:shma-id, he:BSKMLV_HE, en:BSKMLV_LINE))
// R-0803-458(2): the covering-the-eyes mark is seated ON the Sh'ma line itself — one
// number on the Hebrew, the same number on the transliteration, the words at the foot.
#let SHMA_RIT = ritmarks([some cover their eyes for this line])
#block(breakable:false, align(center, {
  v(2pt)
  [#text(font:"Ezra SIL", lang:"he", dir:rtl, fill:TWID, size:23pt)[#SHMA_HE]#SHMA_RIT.at(1)]
  v(7pt)
  [#text(size:11pt, style:"italic", fill:rgb("#4a4a52"))[#SHMA_TR]#SHMA_RIT.at(0)]
  v(3pt)
  // R-0803-284 (Daniel, 2026-08-14): the ED note stands alone, at the line it is about
  // — the enlarged ayin and dalet are three inches above this marker, not a page away
  // in the third paragraph’s footnote, where it used to hide.
  text(size:11pt, style:"italic", fill:rgb("#2e2c26"))[#SHMA_EN#footnote[The scribes enlarged the ע of #emph[Sh’ma] and the ד of #emph[echad] so that together the two letters spell עֵד — "witness": to say these words is to testify.]]
  v(8pt)
  text(font:"Ezra SIL", lang:"he", dir:rtl, fill:MUT, size:13pt)[#BSKMLV_HE]
  v(2pt)
  text(size:8pt, style:"italic", fill:MUT)[#BSKMLV_LINE]
}))
#v(10pt)
// R-0803-189 (2026-08-11): translations interleaved under their stanzas — WAVE-M1.
// The four paragraph translations, bound once (strings moved verbatim from the former
// end-of-unit group) and emitted below in grouped or interleaved order per `interleave`.
#let ENG_P1A = eng("And you shall love HaShem your God with all your heart, with all your soul, and with all your might. Let these words that I command you today rest upon your heart. Teach them again and again to your children; speak them when you sit in your home and when you walk on the way, when you lie down and when you rise.")
#let ENG_P1B = eng("Bind them as a sign upon your hand, let them be a symbol before your eyes, and write them on the doorposts of your house and on your gates.")
#let ENG_P2A = engn("If you truly listen — and keep on listening — to the mitzvot I give you this day, loving HaShem your God and serving with all your heart and all your soul, then the rains will fall on your land in their season, the early rain and the late; you will gather your grain and your wine and your oil, and there will be grass in your fields for your animals — you will eat, and be satisfied.",
  [The English of this paragraph renders its consequences rather than its reckoning — rain and harvest, drought and loss, without the causal ledger the Hebrew draws between them. The note at Emet V’yatziv sets out why this book translates it so.])
#let ENG_P2B = engn("But take care, for a heart is easily led astray: when you turn away, serving other gods and bowing down to them, the bond frays — the skies seem to close, the rain holds back, the ground withholds its yield, and you are soon adrift, lost from the good land. So set these words upon your heart and soul; bind them as a sign on your hand and let them rest between your eyes; teach them to your children, speaking them at home and on the way, when you lie down and when you rise; and write them on the doorposts of your house and on your gates — that your days, and your children’s days, may be many on the land, as many as the days of the heavens over the earth.",
  [The Hebrew says #emph[v’charah af-Adonai bachem] — the anger flares, and the heavens are shut
  up. The English here keeps the consequence and lets the anger fall away, hearing the passage as
  a description of what a frayed bond feels like rather than a threat. The Hebrew is printed
  whole; pray it as you hear it.])
#let ENG_P3 = eng("HaShem said to Moses: tell the people of Israel to make themselves fringes on the corners of their garments, in every generation, and to set on each corner a thread of blue. Look at it and remember all the mitzvot of HaShem, and do them — and do not go chasing after the cravings of your own heart and eyes.")
#let ENG_P4 = engn("So that you will remember and do all My mitzvot, and be holy to your God. I am HaShem your God, who brought you out of the land of Egypt to be your God. I am HaShem your God.",
  [The passage is set to close on the Exodus, so the Sh’ma always ends in the memory of freedom (Berakhot 12b).])
#submark(vahavta-name, id: vahavta-id, sec: sec)
#ts("V’ahavta et Adonai Elohecha, b’chol l’vavcha uvchol nafsh’cha uvchol m’odecha. V’hayu had’varim ha’eleh asher anochi m’tzav’cha hayom al l’vavecha. V’shinantam l’vanecha v’dibarta bam, b’shivt’cha b’veitecha uvlecht’cha vaderech, uvshochb’cha uvkumecha.",
  "וְאָ֣הַבְתָּ֔ אֵ֖ת יְיָ֣ אֱלֹהֶ֑יךָ בְּכׇל־לְבָבְךָ֥ וּבְכׇל־נַפְשְׁךָ֖ וּבְכׇל־מְאֹדֶֽךָ׃ וְהָי֞וּ הַדְּבָרִ֣ים הָאֵ֗לֶּה אֲשֶׁ֨ר אָנֹכִ֧י מְצַוְּךָ֛ הַיּ֖וֹם עַל־לְבָבֶֽךָ׃ וְשִׁנַּנְתָּ֣ם לְבָנֶ֔יךָ וְדִבַּרְתָּ֖ בָּ֑ם בְּשִׁבְתְּךָ֤ בְּבֵיתֶ֙ךָ֙ וּבְלֶכְתְּךָ֣ בַדֶּ֔רֶךְ וּֽבְשׇׁכְבְּךָ֖ וּבְקוּמֶֽךָ׃", label: if vahavta-name == "V’ahavta" { none } else { "V’ahavta" })
#ts("Uk’shartam l’ot al yadecha, v’hayu l’totafot bein einecha. Uch’tavtam al m’zuzot beitecha uvish’arecha.",
  "וּקְשַׁרְתָּ֥ם לְא֖וֹת עַל־יָדֶ֑ךָ וְהָי֥וּ לְטֹטָפֹ֖ת בֵּ֥ין עֵינֶֽיךָ׃ וּכְתַבְתָּ֛ם עַל־מְזֻז֥וֹת בֵּיתֶ֖ךָ וּבִשְׁעָרֶֽיךָ׃")
#if interleave [
#ENG_P1A
#ENG_P1B
]
// R-0803-471(3): individual practice -> footnote, never an instruction on the page.
#ts(condnote: [The first paragraph, above, we read aloud together. The tradition continues here; many read it quietly, and we gather again at the gold line.], "V’haya im shamoa tishm’u el mitzvotai asher anochi m’tzaveh etchem hayom, l’ahava et Adonai Eloheichem ul’ovdo b’chol l’vavchem uvchol nafsh’chem. V’natati m’tar artz’chem b’ito, yoreh umalkosh, v’asafta d’ganecha v’tirosh’cha v’yitzharecha. V’natati esev b’sad’cha liv’hemtecha, v’achalta v’sava’ta.",
  "וְהָיָ֗ה אִם־שָׁמֹ֤עַ תִּשְׁמְעוּ֙ אֶל־מִצְוֺתַ֔י אֲשֶׁ֧ר אָנֹכִ֛י מְצַוֶּ֥ה אֶתְכֶ֖ם הַיּ֑וֹם לְאַהֲבָ֞ה אֶת־יְיָ֤ אֱלֹֽהֵיכֶם֙ וּלְעׇבְד֔וֹ בְּכׇל־לְבַבְכֶ֖ם וּבְכׇל־נַפְשְׁכֶֽם׃ וְנָתַתִּ֧י מְטַֽר־אַרְצְכֶ֛ם בְּעִתּ֖וֹ יוֹרֶ֣ה וּמַלְק֑וֹשׁ וְאָסַפְתָּ֣ דְגָנֶ֔ךָ וְתִירֹֽשְׁךָ֖ וְיִצְהָרֶֽךָ׃ וְנָתַתִּ֛י עֵ֥שֶׂב בְּשָׂדְךָ֖ לִבְהֶמְתֶּ֑ךָ וְאָכַלְתָּ֖ וְשָׂבָֽעְתָּ׃", label:"The second paragraph")
#ts("Hisham’ru lachem pen yifteh l’vavchem, v’sartem va’avadtem elohim acherim v’hishtachavitem lahem. V’chara af Adonai bachem, v’atzar et hashamayim v’lo yihyeh matar, v’ha’adama lo titen et y’vulah, va’avadtem m’hera me’al ha’aretz hatova asher Adonai noten lachem.",
  "הִשָּֽׁמְר֣וּ לָכֶ֔ם פֶּ֥ן יִפְתֶּ֖ה לְבַבְכֶ֑ם וְסַרְתֶּ֗ם וַעֲבַדְתֶּם֙ אֱלֹהִ֣ים אֲחֵרִ֔ים וְהִשְׁתַּחֲוִיתֶ֖ם לָהֶֽם׃ וְחָרָ֨ה אַף־יְיָ֜ בָּכֶ֗ם וְעָצַ֤ר אֶת־הַשָּׁמַ֙יִם֙ וְלֹֽא־יִהְיֶ֣ה מָטָ֔ר וְהָ֣אֲדָמָ֔ה לֹ֥א תִתֵּ֖ן אֶת־יְבוּלָ֑הּ וַאֲבַדְתֶּ֣ם מְהֵרָ֗ה מֵעַל֙ הָאָ֣רֶץ הַטֹּבָ֔ה אֲשֶׁ֥ר יְיָ֖ נֹתֵ֥ן לָכֶֽם׃")
#ts("V’samtem et d’varai eleh al l’vavchem v’al nafsh’chem, uk’shartem otam l’ot al yedchem, v’hayu l’totafot bein eineichem. V’limadtem otam et b’neichem l’daber bam, b’shivt’cha b’veitecha uvlecht’cha vaderech, uvshochb’cha uvkumecha. Uch’tavtam al m’zuzot beitecha uvish’arecha. L’ma’an yirbu y’meichem vimei v’neichem al ha’adama asher nishba Adonai la’avoteichem latet lahem, kimei hashamayim al ha’aretz.",
  "וְשַׂמְתֶּם֙ אֶת־דְּבָרַ֣י אֵ֔לֶּה עַל־לְבַבְכֶ֖ם וְעַֽל־נַפְשְׁכֶ֑ם וּקְשַׁרְתֶּ֨ם אֹתָ֤ם לְאוֹת֙ עַל־יֶדְכֶ֔ם וְהָי֥וּ לְטוֹטָפֹ֖ת בֵּ֥ין עֵינֵיכֶֽם׃ וְלִמַּדְתֶּ֥ם אֹתָ֛ם אֶת־בְּנֵיכֶ֖ם לְדַבֵּ֣ר בָּ֑ם בְּשִׁבְתְּךָ֤ בְּבֵיתֶ֙ךָ֙ וּבְלֶכְתְּךָ֣ בַדֶּ֔רֶךְ וּֽבְשׇׁכְבְּךָ֖ וּבְקוּמֶֽךָ׃ וּכְתַבְתָּ֛ם עַל־מְזוּז֥וֹת בֵּיתֶ֖ךָ וּבִשְׁעָרֶֽיךָ׃ לְמַ֨עַן יִרְבּ֤וּ יְמֵיכֶם֙ וִימֵ֣י בְנֵיכֶ֔ם עַ֚ל הָֽאֲדָמָ֔ה אֲשֶׁ֨ר נִשְׁבַּ֧ע יְיָ֛ לַאֲבֹתֵיכֶ֖ם לָתֵ֣ת לָהֶ֑ם כִּימֵ֥י הַשָּׁמַ֖יִם עַל־הָאָֽרֶץ׃")
#if interleave [
#ENG_P2A
#ENG_P2B
]
// R-0803-472(1) (Daniel, 2026-08-19): THE LABEL BELONGS TO THE VERSE IT OPENS. "The third
// paragraph" was carried by the SECOND verse of that paragraph (Daber el b'nei Yisra'el),
// leaving Vayomer — the paragraph's actual first line — unlabelled and therefore free to
// print on the page before, above its own heading. Daniel, on folio 8: "why is the first line
// of vayomer on the previous page, literally above the 'the third paragraph' header? this is a
// bug." Moving the label makes the heading and the line it heads one sticky block.
#ts("Vayomer Adonai el Moshe lemor:", "וַיֹּ֥אמֶר יְיָ֖ אֶל־מֹשֶׁ֥ה לֵּאמֹֽר׃", label:"The third paragraph")
#ts("Daber el b’nei Yisra’el v’amarta alehem, v’asu lahem tzitzit al kanfei vig’deihem l’dorotam, v’natnu al tzitzit hakanaf p’til t’chelet.",
  "דַּבֵּ֞ר אֶל־בְּנֵ֤י יִשְׂרָאֵל֙ וְאָמַרְתָּ֣ אֲלֵהֶ֔ם וְעָשׂ֨וּ לָהֶ֥ם צִיצִ֛ת עַל־כַּנְפֵ֥י בִגְדֵיהֶ֖ם לְדֹרֹתָ֑ם וְנָ֥תְנ֛וּ עַל־צִיצִ֥ת הַכָּנָ֖ף פְּתִ֥יל תְּכֵֽלֶת׃")
#ts("V’haya lachem l’tzitzit, ur’item oto uz’chartem et kol mitzvot Adonai, va’asitem otam, v’lo taturu acharei l’vavchem v’acharei eineichem asher atem zonim achareihem.",
  "וְהָיָ֣ה לָכֶם֮ לְצִיצִת֒ וּרְאִיתֶ֣ם אֹת֗וֹ וּזְכַרְתֶּם֙ אֶת־כׇּל־מִצְוֺ֣ת יְיָ֔ וַעֲשִׂיתֶ֖ם אֹתָ֑ם וְלֹֽא־תָת֜וּרוּ אַחֲרֵ֤י לְבַבְכֶם֙ וְאַחֲרֵ֣י עֵֽינֵיכֶ֔ם אֲשֶׁר־אַתֶּ֥ם זֹנִ֖ים אַחֲרֵיהֶֽם׃")
#if interleave [
#ENG_P3
]
#ts([#text(fill:GOLDD)[L’ma’an tizk’ru va’asitem et kol mitzvotai, vih’yitem k’doshim leloheichem. Ani Adonai Eloheichem, asher hotzeti etchem me’eretz Mitzrayim lihyot lachem lelohim, ani Adonai Eloheichem.]],
  [#text(fill:GOLDD)[לְמַ֣עַן תִּזְכְּר֔וּ וַעֲשִׂיתֶ֖ם אֶת־כׇּל־מִצְוֺתָ֑י וִהְיִיתֶ֥ם קְדֹשִׁ֖ים לֵאלֹֽהֵיכֶֽם׃ אֲנִ֞י יְיָ֣ אֱלֹֽהֵיכֶ֗ם אֲשֶׁ֨ר הוֹצֵ֤אתִי אֶתְכֶם֙ מֵאֶ֣רֶץ מִצְרַ֔יִם לִהְי֥וֹת לָכֶ֖ם לֵאלֹהִ֑ים אֲנִ֖י יְיָ֥ אֱלֹהֵיכֶֽם׃]], gold:true)
#if interleave [
#ENG_P4
] else [
#ENG_P1A
#ENG_P1B
#ENG_P2A
#ENG_P2B
#ENG_P3
#ENG_P4
]
]

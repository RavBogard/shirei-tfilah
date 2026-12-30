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
  third-label: "The third paragraph",
  sec: "Sh’ma & Its Blessings",
  shma-id: "shma.the-shma@shabbat-maariv",
  vahavta-id: "shma.vahavta-tzitzit@shabbat-maariv",
  vahavta-name: "V’ahavta & Tzitzit",
  interleave: false,
  // break on the unit's own startprayer, so Sh'ma and V'ahavta share a page and the next
  // DEFAULT false: every other caller of this shared core stays byte-identical.
  newpage: false,
  head-lift: 0pt,
  pair-spacing: 13pt,
  // byte-identical.
  hide-markers: false,
  // byte-identical.
  second-par-note: true,
  jps: false,
  quiet-note: false,
  gold-close: true,
  shma-size: 23pt,
  split-second: false,
  second-air: false,
  drought-note: none,
  air: false,
  phrases: false,
) = [
#let ph = phrases and not LPMODE
#if ph { rowlead.update(0.83em) }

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
#let _tight = pair-spacing != 13pt
#set block(spacing: pair-spacing) if (newpage or _tight) and not (LPMODE and _tight)
#set par(spacing: pair-spacing) if (newpage or _tight) and not (LPMODE and _tight)
#if head-lift != 0pt and not LPMODE { v(-head-lift) }
// Strategy A (reference-move, Task 1 decision): the five raw literals are bound
// once and referenced BOTH in the printed text() renders and in the two
// content-bearing feed marks — no glyph is re-typed, print stays pixel-identical.
#let _shmaline(gap, big) = [שְׁמַ֖#text(size: big)[ע] יִשְׂרָאֵ֑ל#gap;יְיָ֥ אֱלֹהֵ֖ינוּ יְיָ֥ ׀ אֶחָֽ#text(size: big)[ד]׃]
#let SHMA_HE = _shmaline([ ], if LPMODE {40pt} else {shma-size * 32 / 23})
#let SHMA_TR = [Sh’ma Yisra’el, Adonai Eloheinu, Adonai echad.]
#let SHMA_EN = if jps { [Hear, O Israel! The Eternal is our God, the Eternal alone.] } else { [Listen, Israel: HaShem is our God, HaShem is One.] }
#let BSKMLV_HE = [בָּרוּךְ שֵׁם כְּבוֹד מַלְכוּתוֹ לְעוֹלָם וָעֶד.]
#let BSKMLV_LINE = [Baruch shem k’vod malchuto l’olam va’ed. · Blessed is the Name of God’s glorious reign, forever and ever.]
#feed-mark((type:"display", unit:shma-id, he:SHMA_HE, tr:SHMA_TR, en:SHMA_EN))
#feed-mark((type:"display", unit:shma-id, he:BSKMLV_HE, en:BSKMLV_LINE))
// R-0803-458(2): the covering-the-eyes mark is seated ON the Sh'ma line itself — one
// number on the Hebrew, the same number on the transliteration, the words at the foot.
#let SHMA_RIT = ritmarks([#emph[Sh’ma Yisra’el:] Traditionally many cover their eyes for this line.], nomark: hide-markers)
#let _ED_NOTE = [The scribes enlarged the ע of #emph[Sh’ma] and the ד of #emph[echad]. Together the two letters spell עֵד, #emph[ed], “witness” (Baal HaTurim, a medieval Torah commentary, on Deuteronomy 6:4).#if quiet-note [ Traditionally the next line, #emph[Baruch shem k’vod], is said quietly (Pesachim 56a).]]
#if ph { v(1fr); block(breakable: false, width: 100%, align(center, {
  let rule = line(length: 18%, stroke: 0.8pt + GOLD)
  rule; v(5pt)
  { set par(leading: 0.5em); text(font:"Ezra SIL", lang:"he", dir:rtl, fill:TWID, size: 36pt)[#_shmaline(linebreak(), 46pt)#SHMA_RIT.at(1)] }
  v(14pt)
  [#text(size: 13pt, style: "italic", fill: TRINK)[#SHMA_TR]#SHMA_RIT.at(0)]
  v(1pt)
  text(size: 12pt, fill: ENGINK)[#SHMA_EN#footnote-nomark(_ED_NOTE)]
  v(4pt); rule; v(3pt)
  text(font:"Ezra SIL", lang:"he", dir:rtl, fill:MUT, size: 17pt)[#BSKMLV_HE]
  v(4pt)
  text(size: 12pt, style: "italic", fill: MUT)[Baruch shem k’vod malchuto l’olam va’ed.]
  v(0pt)
  text(size: 12pt, fill: MUT)[Blessed is the Name of God’s glorious reign, forever and ever.]
})) } else { block(breakable:false, align(center, {
  v(2pt)
  [#text(font:"Ezra SIL", lang:"he", dir:rtl, fill:TWID, size:if LPMODE {32pt} else {shma-size})[#SHMA_HE]#SHMA_RIT.at(1)]
  v(7pt)
  [#text(size:if LPMODE {TRSIZE} else {11pt}, style:TRSTYLE, fill:if LPMODE {TRINK} else {TRGRAY})[#SHMA_TR]#SHMA_RIT.at(0)]
  v(3pt)
  // — the enlarged ayin and dalet are three inches above this marker, not a page away
  // in the third paragraph’s footnote, where it used to hide.
  text(size:if LPMODE {ENGSIZE} else {11pt}, style:if LPMODE {"normal"} else {"italic"}, fill:if LPMODE {ENGINK} else {rgb("#2e2c26")})[#SHMA_EN#if hide-markers { footnote-nomark(_ED_NOTE) } else { footnote(_ED_NOTE) }]
  v(8pt)
  text(font:"Ezra SIL", lang:"he", dir:rtl, fill:MUT, size:if LPMODE {24pt} else {13pt})[#BSKMLV_HE]
  v(2pt)
  text(size:if LPMODE {16pt} else {8pt}, style:TRSTYLE, fill:MUT)[#if LPMODE [Baruch shem k’vod malchuto l’olam va’ed. \ Blessed is the Name of God’s glorious reign, forever and ever.] else { BSKMLV_LINE }]
})) }
#if not ph { v(10pt) }
// R-0803-189 (2026-08-11): translations interleaved under their stanzas — WAVE-M1.
// The four paragraph translations, bound once (strings moved verbatim from the former
// end-of-unit group) and emitted below in grouped or interleaved order per `interleave`.
#let ENG_P1A = eng(translates: 1, if jps { "You shall love the Eternal your God with all your heart and with all your soul and with all your might. Take to heart these instructions with which I charge you this day. Impress them upon your children. Recite them when you stay at home and when you are away, when you lie down and when you get up." } else { "And you shall love HaShem your God with all your heart, with all your soul, and with all your might. Let these words that I command you today rest upon your heart. Teach them again and again to your children; speak them when you sit in your home and when you walk on the way, when you lie down and when you rise." })
#let ENG_P1B = eng(translates: 2, if jps { "Bind them as a sign on your hand and let them serve as a symbol on your forehead; inscribe them on the doorposts of your house and on your gates." } else { "Bind them as a sign upon your hand, let them be a symbol before your eyes, and write them on the doorposts of your house and on your gates." })
#let ENG_P2A = if jps { eng(translates: 3, "If, then, you obey the commandments that I enjoin upon you this day, loving the Eternal your God and rendering service with all your heart and soul, I will grant the rain for your land in season, the early rain and the late. You shall gather in your new grain and wine and oil—I will also provide grass in the fields for your cattle—and thus you shall eat your fill.") } else { engn(translates: 3, "If you truly listen — and keep on listening — to the mitzvot I give you this day, loving HaShem your God and serving with all your heart and all your soul, then the rains will fall on your land in their season, the early rain and the late; you will gather your grain and your wine and your oil, and there will be grass in your fields for your animals — you will eat, and be satisfied.",
  [The English of this paragraph renders its consequences rather than its reckoning — rain and harvest, drought and loss, without the causal ledger the Hebrew draws between them. The note at Emet V’yatziv sets out why this book translates it so.]) }
#let ENG_P2C = eng(translates: 5, "Therefore impress these My words upon your very heart: bind them as a sign on your hand and let them serve as a symbol on your forehead, and teach them to your children—reciting them when you stay at home and when you are away, when you lie down and when you get up; and inscribe them on the doorposts of your house and on your gates—to the end that you and your children may endure, in the land that the Eternal swore to your ancestors to assign to them, as long as there is a heaven over the earth.")   // Friday night (jps + second-air) only
#let ENG_P2B = if jps and second-air { [#(if drought-note == none { eng } else { (s, translates: none) => engn(s, drought-note, translates: translates) })(translates: 4, "Take care not to be lured away to serve other gods and bow to them. For the anger of the Eternal will flare up against you, shutting up the skies so that there will be no rain and the ground will not yield its produce; and you will soon perish from the good land that the Eternal is assigning to you.")#(if not phrases { ENG_P2C })] } else if jps { eng(translates: (4, 5), "Take care not to be lured away to serve other gods and bow to them. For the anger of the Eternal will flare up against you, shutting up the skies so that there will be no rain and the ground will not yield its produce; and you will soon perish from the good land that the Eternal is assigning to you. Therefore impress these My words upon your very heart: bind them as a sign on your hand and let them serve as a symbol on your forehead, and teach them to your children—reciting them when you stay at home and when you are away, when you lie down and when you get up; and inscribe them on the doorposts of your house and on your gates—to the end that you and your children may endure, in the land that the Eternal swore to your fathers to assign to them, as long as there is a heaven over the earth.") } else { engn(translates: (4, 5), "But take care, for a heart is easily led astray: when you turn away, serving other gods and bowing down to them, the bond frays — the skies seem to close, the rain holds back, the ground withholds its yield, and you are soon adrift, lost from the good land. So set these words upon your heart and soul; bind them as a sign on your hand and let them rest between your eyes; teach them to your children, speaking them at home and on the way, when you lie down and when you rise; and write them on the doorposts of your house and on your gates — that your days, and your children’s days, may be many on the land, as many as the days of the heavens over the earth.",
  [The Hebrew says #emph[v’chara af Adonai bachem] — the anger flares, and the heavens are shut
  up. The English here keeps the consequence and lets the anger fall away, hearing the passage as
  a description of what a frayed bond feels like rather than a threat. The Hebrew is printed
  whole; pray it as you hear it.]) }
#let ENG_P3 = eng(translates: (6, 8), if jps { "The Eternal said to Moses as follows: Speak to the Israelite people and instruct them to make for themselves fringes on the corners of their garments throughout the ages; let them attach a cord of blue to the fringe at each corner. That shall be your fringe; look at it and recall all the commandments of the Eternal and observe them, so that you do not follow your heart and eyes in your urge to stray." } else { "HaShem said to Moses: tell the people of Israel to make themselves fringes on the corners of their garments, in every generation, and to set on each corner a thread of blue. Look at it and remember all the mitzvot of HaShem, and do them — and do not go chasing after the cravings of your own heart and eyes." })
#let ENG_P4 = engn(translates: 9, if jps { "Thus you shall be reminded to observe all My commandments and to be holy to your God. I am the Eternal your God, who brought you out of the land of Egypt to be your God: I, your Eternal God." } else { "So that you will remember and do all My mitzvot, and be holy to your God. I am HaShem your God, who brought you out of the land of Egypt to be your God. I am HaShem your God." },
  [This paragraph is said at night as well as by day because it mentions the Exodus (Berakhot 12b).])
#if ph { v(1.6fr); pagebreak(weak: true) } else if air { v(1fr) }
#show: b => if ph { fit(0.87, gap: 5pt, b) } else { b }
#submark(vahavta-name, id: vahavta-id, sec: sec)
#ts("V’ahavta et Adonai Elohecha, b’chol l’vavcha uvchol nafsh’cha uvchol m’odecha. V’hayu had’varim ha’eleh asher anochi m’tzav’cha hayom al l’vavecha. V’shinantam l’vanecha v’dibarta bam, b’shivt’cha b’veitecha uvlecht’cha vaderech, uvshochb’cha uvkumecha.",
  "וְאָ֣הַבְתָּ֔ אֵ֖ת יְיָ֣ אֱלֹהֶ֑יךָ בְּכׇל־לְבָבְךָ֥ וּבְכׇל־נַפְשְׁךָ֖ וּבְכׇל־מְאֹדֶֽךָ׃ וְהָי֞וּ הַדְּבָרִ֣ים הָאֵ֗לֶּה אֲשֶׁ֨ר אָנֹכִ֧י מְצַוְּךָ֛ הַיּ֖וֹם עַל־לְבָבֶֽךָ׃ וְשִׁנַּנְתָּ֣ם לְבָנֶ֔יךָ וְדִבַּרְתָּ֖ בָּ֑ם בְּשִׁבְתְּךָ֤ בְּבֵיתֶ֙ךָ֙ וּבְלֶכְתְּךָ֣ בַדֶּ֔רֶךְ וּֽבְשׇׁכְבְּךָ֖ וּבְקוּמֶֽךָ׃", rows: if ph { ((4,4,2,3,4,2,4,2,2,2),(4,2,1,3,4,1,4,2,2,2)) }, label: if vahavta-name == "V’ahavta" { none } else { "V’ahavta" })
#(if air { v(4pt) })
#ts("Uk’shartam l’ot al yadecha, v’hayu l’totafot bein einecha. Uch’tavtam al m’zuzot beitecha uvish’arecha.",
  "וּקְשַׁרְתָּ֥ם לְא֖וֹת עַל־יָדֶ֑ךָ וְהָי֥וּ לְטֹטָפֹ֖ת בֵּ֥ין עֵינֶֽיךָ׃ וּכְתַבְתָּ֛ם עַל־מְזֻז֥וֹת בֵּיתֶ֖ךָ וּבִשְׁעָרֶֽיךָ׃", rows: if ph { ((4,4,4,1),(3,4,3,1)) })
#if interleave [
#(if air and not ph { v(0.5fr) })
#ENG_P1A
#ENG_P1B
#if ph { v(8pt) } else if air { v(1.5fr) }
]
// R-0803-471(3): individual practice -> footnote, never an instruction on the page.
#ts(condnote: if second-par-note { [The first paragraph, above, we read aloud together. The tradition continues here; many read it quietly, and we gather again at the gold line.] } else { none }, "V’haya im shamo’a tishm’u el mitzvotai asher anochi m’tzaveh etchem hayom, l’ahava et Adonai Eloheichem ul’ovdo b’chol l’vavchem uvchol nafsh’chem. V’natati m’tar artz’chem b’ito, yoreh umalkosh, v’asafta d’ganecha v’tirosh’cha v’yitzharecha. V’natati esev b’sad’cha liv’hemtecha, v’achalta v’sava’ta.",
  "וְהָיָ֗ה אִם־שָׁמֹ֤עַ תִּשְׁמְעוּ֙ אֶל־מִצְוֺתַ֔י אֲשֶׁ֧ר אָנֹכִ֛י מְצַוֶּ֥ה אֶתְכֶ֖ם הַיּ֑וֹם לְאַהֲבָ֞ה אֶת־יְיָ֤ אֱלֹֽהֵיכֶם֙ וּלְעׇבְד֔וֹ בְּכׇל־לְבַבְכֶ֖ם וּבְכׇל־נַפְשְׁכֶֽם׃ וְנָתַתִּ֧י מְטַֽר־אַרְצְכֶ֛ם בְּעִתּ֖וֹ יוֹרֶ֣ה וּמַלְק֑וֹשׁ וְאָסַפְתָּ֣ דְגָנֶ֔ךָ וְתִירֹֽשְׁךָ֖ וְיִצְהָרֶֽךָ׃ וְנָתַתִּ֛י עֵ֥שֶׂב בְּשָׂדְךָ֖ לִבְהֶמְתֶּ֑ךָ וְאָכַלְתָּ֖ וְשָׂבָֽעְתָּ׃", rows: if ph { ((6,5,4,3,2,4,2,4,4,2),(4,5,3,2,1,3,2,4,4,2)) }, label:"The second paragraph")
#if interleave and split-second [
#(if air and not ph { v(1fr) })
#ENG_P2A
#(if air { v(1fr) })
#if ph { pagebreak(weak: true) }
]
#ts("Hisham’ru lachem pen yifteh l’vavchem, v’sartem va’avadtem elohim acherim v’hishtachavitem lahem. V’chara af Adonai bachem, v’atzar et hashamayim v’lo yihyeh matar, v’ha’adama lo titen et y’vulah, va’avadtem m’hera me’al ha’aretz hatova asher Adonai noten lachem.",
  "הִשָּֽׁמְר֣וּ לָכֶ֔ם פֶּ֥ן יִפְתֶּ֖ה לְבַבְכֶ֑ם וְסַרְתֶּ֗ם וַעֲבַדְתֶּם֙ אֱלֹהִ֣ים אֲחֵרִ֔ים וְהִשְׁתַּחֲוִיתֶ֖ם לָהֶֽם׃ וְחָרָ֨ה אַף־יְיָ֜ בָּכֶ֗ם וְעָצַ֤ר אֶת־הַשָּׁמַ֙יִם֙ וְלֹֽא־יִהְיֶ֣ה מָטָ֔ר וְהָ֣אֲדָמָ֔ה לֹ֥א תִתֵּ֖ן אֶת־יְבוּלָ֑הּ וַאֲבַדְתֶּ֣ם מְהֵרָ֗ה מֵעַל֙ הָאָ֣רֶץ הַטֹּבָ֔ה אֲשֶׁ֥ר יְיָ֖ נֹתֵ֥ן לָכֶֽם׃", rows: if ph { ((5,4,2,4,6,5,5,4),(5,4,2,3,4,4,5,4)) })
#if phrases { ENG_P2B }
#(if air { v(1fr) })
#ts("V’samtem et d’varai eleh al l’vavchem v’al nafsh’chem, uk’shartem otam l’ot al yedchem, v’hayu l’totafot bein eineichem. V’limadtem otam et b’neichem l’daber bam, b’shivt’cha b’veitecha uvlecht’cha vaderech, uvshochb’cha uvkumecha. Uch’tavtam al m’zuzot beitecha uvish’arecha. L’ma’an yirbu y’meichem vimei v’neichem al ha’adama asher nishba Adonai la’avoteichem latet lahem, kimei hashamayim al ha’aretz.",
  "וְשַׂמְתֶּם֙ אֶת־דְּבָרַ֣י אֵ֔לֶּה עַל־לְבַבְכֶ֖ם וְעַֽל־נַפְשְׁכֶ֑ם וּקְשַׁרְתֶּ֨ם אֹתָ֤ם לְאוֹת֙ עַל־יֶדְכֶ֔ם וְהָי֥וּ לְטוֹטָפֹ֖ת בֵּ֥ין עֵינֵיכֶֽם׃ וְלִמַּדְתֶּ֥ם אֹתָ֛ם אֶת־בְּנֵיכֶ֖ם לְדַבֵּ֣ר בָּ֑ם בְּשִׁבְתְּךָ֤ בְּבֵיתֶ֙ךָ֙ וּבְלֶכְתְּךָ֣ בַדֶּ֔רֶךְ וּֽבְשׇׁכְבְּךָ֖ וּבְקוּמֶֽךָ׃ וּכְתַבְתָּ֛ם עַל־מְזוּז֥וֹת בֵּיתֶ֖ךָ וּבִשְׁעָרֶֽיךָ׃ לְמַ֨עַן יִרְבּ֤וּ יְמֵיכֶם֙ וִימֵ֣י בְנֵיכֶ֔ם עַ֚ל הָֽאֲדָמָ֔ה אֲשֶׁ֨ר נִשְׁבַּ֧ע יְיָ֛ לַאֲבֹתֵיכֶ֖ם לָתֵ֣ת לָהֶ֑ם כִּימֵ֥י הַשָּׁמַ֖יִם עַל־הָאָֽרֶץ׃", rows: if ph { ((4,4,5,4,4,2,2,2,2,4,1,5,5,3,4),(3,2,4,4,3,2,2,2,2,3,1,5,5,3,3)) })
#if interleave [
#(if not split-second { ENG_P2A })
#(if second-air and not ph { v(0.5fr) })
#if phrases { ENG_P2C } else { ENG_P2B }
#(if second-air { v(1fr); pagebreak(weak: true) })   // the third paragraph opens its own page, whole
]
// R-0803-472(1) (Daniel, 2026-08-19): THE LABEL BELONGS TO THE VERSE IT OPENS. "The third
// paragraph" was carried by the SECOND verse of that paragraph (Daber el b'nei Yisra'el),
// leaving Vayomer — the paragraph's actual first line — unlabelled and therefore free to
// print on the page before, above its own heading. Daniel, on folio 8: "why is the first line
// of vayomer on the previous page, literally above the 'the third paragraph' header? this is a
// bug." Moving the label makes the heading and the line it heads one sticky block.
#ts("Vayomer Adonai el Moshe lemor:", "וַיֹּ֥אמֶר יְיָ֖ אֶל־מֹשֶׁ֥ה לֵּאמֹֽר׃", rows: if ph { ((5,),(4,)) }, label: third-label)
#ts("Daber el b’nei Yisra’el v’amarta alehem, v’asu lahem tzitzit al kanfei vig’deihem l’dorotam, v’natnu al tzitzit hakanaf p’til t’chelet.",
  "דַּבֵּ֞ר אֶל־בְּנֵ֤י יִשְׂרָאֵל֙ וְאָמַרְתָּ֣ אֲלֵהֶ֔ם וְעָשׂ֨וּ לָהֶ֥ם צִיצִ֛ת עַל־כַּנְפֵ֥י בִגְדֵיהֶ֖ם לְדֹרֹתָ֑ם וְנָ֥תְנ֛וּ עַל־צִיצִ֥ת הַכָּנָ֖ף פְּתִ֥יל תְּכֵֽלֶת׃", rows: if ph { ((4,2,3,4,4,2),(3,2,3,3,3,2)) })
#(if air { v(4pt) })
#ts("V’haya lachem l’tzitzit, ur’item oto uz’chartem et kol mitzvot Adonai, va’asitem otam, v’lo taturu acharei l’vavchem v’acharei eineichem asher atem zonim achareihem.",
  "וְהָיָ֣ה לָכֶם֮ לְצִיצִת֒ וּרְאִיתֶ֣ם אֹת֗וֹ וּזְכַרְתֶּם֙ אֶת־כׇּל־מִצְוֺ֣ת יְיָ֔ וַעֲשִׂיתֶ֖ם אֹתָ֑ם וְלֹֽא־תָת֜וּרוּ אַחֲרֵ֤י לְבַבְכֶם֙ וְאַחֲרֵ֣י עֵֽינֵיכֶ֔ם אֲשֶׁר־אַתֶּ֥ם זֹנִ֖ים אַחֲרֵיהֶֽם׃", rows: if ph { ((3,2,5,2,2,4,4),(3,2,3,2,1,4,3)) })
#if interleave [
#if ph { v(2pt) } else if air { v(0.5fr) }
#ENG_P3
#if ph { v(12pt) } else if air { v(1fr) }
]
#let _gc(c) = if gold-close { text(fill:GOLDD)[#c] } else { c }
#let LTR = "L’ma’an tizk’ru va’asitem et kol mitzvotai, vih’yitem k’doshim leloheichem. Ani Adonai Eloheichem, asher hotzeti etchem me’eretz Mitzrayim lihyot lachem lelohim, ani Adonai Eloheichem."
#let LHE = "לְמַ֣עַן תִּזְכְּר֔וּ וַעֲשִׂיתֶ֖ם אֶת־כׇּל־מִצְוֺתָ֑י וִהְיִיתֶ֥ם קְדֹשִׁ֖ים לֵאלֹֽהֵיכֶֽם׃ אֲנִ֞י יְיָ֣ אֱלֹֽהֵיכֶ֗ם אֲשֶׁ֨ר הוֹצֵ֤אתִי אֶתְכֶם֙ מֵאֶ֣רֶץ מִצְרַ֔יִם לִהְי֥וֹת לָכֶ֖ם לֵאלֹהִ֑ים אֲנִ֖י יְיָ֥ אֱלֹהֵיכֶֽם׃"
#if ph {
  show text: set text(fill: if gold-close { GOLDD } else { TWID })
  ts(LTR, LHE, gold: gold-close, rows: ((2,4,3,3,3,2,3,3),(2,2,3,3,3,2,3,3)))
} else if phrases { ts(LTR, LHE, gold: gold-close) } else { ts([#_gc[#LTR]], [#_gc[#LHE]], gold: gold-close) }
#if interleave [
#if ph { v(2pt) } else if air { v(0.5fr) }
#ENG_P4
#(if air { v(1fr) })
] else [
#ENG_P1A
#ENG_P1B
#ENG_P2A
#ENG_P2B
#ENG_P3
#ENG_P4
]
#if ph { rowlead.update(none) }
]

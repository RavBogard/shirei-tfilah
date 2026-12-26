#import "../../book.typ": *
#import "../shared/torah-service-body.typ": ein-kamocha, vayhi-binsoa, shma-procession-call, lcha-adonai-hagedulah, blessing-before-torah, blessing-after-torah, mi-shebeirach-healing, vzot-hatorah, blessing-before-haftarah, blessings-after-haftarah, yhalelu, eitz-chayim
// R-0803-194 (2026-08-11): the four reading translations come through a GENERATED
// selector on the mi-shebeirach.typ lane — full RJPS text (licensed, gitignored)
// when reading-translations-local.typ is present, else the committed public
// excerpts. See select-reading-translations.sh — WAVE-SH.
#import "reading-translations.typ": gen21-en, gen22-en, sam1-en, jer31-en, gen21-en-rows, gen22-en-rows, sam1-en-rows, sam1-song-en-rows, jer31-en-rows

// ============================================================================
// THE TORAH SERVICE (spec-torah-service.md + spec-akedah.md). The parts this
// service shares with every Torah service — the aliyah blessings, hagbahah,
// the haftarah blessings, and the return — are set in full from the shared
// module imported above (MEMO-1 W2, 2026-07-25): ONE text, two volumes, no
// drift, with the fourth haftarah blessing sealed in its Rosh Hashanah form
// (seal: "rh" — melech al kol ha'aretz, m'kadesh Yisrael v'Yom haZikaron).
// The RH-specific work is rendered in full here: the HHD ark-opening (Thirteen
// Attributes) and the day-fork (RQ10, @rh1/@rh2) at the readings.
// B'rich Sh'meih was set here in full (MEMO-1 W4, 2026-07-26), and is CUT by
// R-0803-202c (2026-08-11) — see the dated comment at §1b below — WAVE-SH. The gap that
// stood here by ruling — the calling-up formula, deferred by MM-9 as a CRC-practice call —
// is RESOLVED by R-0803-356 (Daniel, 2026-08-16; supersedes MM-9, decided in person). See
// the dated comment at the calling-up line below.
//
// SA-3 (Daniel, 2026-07-11): the readings ARE typeset in full pointed Hebrew
// WITH TROPE. Day-2 texts are transplanted verbatim with ta'amim (Divine Name
// kept as source — a reading is chanted from the pointing, NOT converted to יְיָ):
// ALL TRADITIONAL READINGS in full (Daniel, 2026-07-11): Day-2 Gen 22:1–24 (7-03)
// + Jer 31:2–20 (7-04, trimmed to the Ashkenaz span by RH-TOR-1); Day-1 Gen 21:1–34
// + I Sam 1:1–2:10 fetched from Sefaria
// "Miqra according to the Masorah" (ta'amim intact). Divine Name kept as source in
// every reading. English pivots + Akedah teaching apparatus kept.
// ============================================================================

// Local helper (SA-2: book.typ is shared and must stay byte-identical — do NOT
// promote this there without a separate additive-helper pass). A chanted reading:
// full-width cantillated Hebrew (Ezra SIL trope font), subtle gold verse numbers,
// no translit (chanted from the pointing) and no per-verse English (the pivotal
// verses render in the #eng layer below).
#let rd(n, he) = [#text(size:if LPMODE {11pt} else {6.5pt}, fill:MUT)[#n]#h(2.5pt)#he#h(6pt)]
#let reading(body) = block(width:100%, breakable:true, above:6pt, below:8pt, {
  set par(leading:1.2em, justify: not LPMODE)
  set text(font:"Ezra SIL", lang:"he", dir:rtl, fill:TWID, size:if LPMODE {HBSIZE} else {12.5pt})
  body
})

// ---------------------------------------------------------------------------
#let EN-JUSTIFY = false
#let he-cell(body) = {
  set par(leading:1.12em, justify:false)
  set text(font:"Ezra SIL", lang:"he", dir:rtl, fill:TWID, size:if LPMODE {HBSIZE} else {12.5pt})
  body
}
#let en-cell(body) = {
  set text(size:if LPMODE {ENGSIZE} else {10.5pt}, fill: if LPMODE {ENGINK} else {rgb("#2e2c26")}, dir:ltr, lang:"en")
  set par(justify: EN-JUSTIFY and not LPMODE, leading: if LPMODE {LPLEAD-EN} else {0.58em})
  set block(spacing: 2pt)
  body
}
#let vrow(en, he, note: none, henote: none) = block(width:100%, breakable:LPMODE, above:0pt, below:if LPMODE {16pt} else {11pt},
  if LPMODE {
    block(width:100%, {
      he-cell([#he#if henote != none { text(size:ENGSIZE, dir:ltr, lang:"en", baseline:-3pt)[#footnote(henote)] }])
      v(6pt)
      en-cell([#en#if note != none { footnote(note) }])
    })
  } else {
  grid(columns:(1fr, 1.15fr), column-gutter:14pt, align:top,
    en-cell([#en#if note != none { footnote(note) }]),
    he-cell([#he#if henote != none { text(size:10.5pt, dir:ltr, lang:"en", baseline:-3pt)[#footnote(henote)] }]))
  })
#let bireading(ens, hes, notes: (:), henotes: (:)) = {
  let n = calc.min(ens.len(), hes.len())
  let rows() = {
    set text(dir:ltr, lang:"en")
    for i in range(n) {
      lp-anchor(i)
      reading-row-feed(ens.at(i), hes.at(i))
      vrow(ens.at(i), hes.at(i),
        note: notes.at(str(i), default: none), henote: henotes.at(str(i), default: none))
    }
  }
  if LPMODE { v(14pt); rows(); v(8pt) }
  else { block(width:100%, breakable:true, above:14pt, below:8pt, rows()) }
}
#let he-stack(hes) = reading[#hes.join(" ")]
#let readingcols(ens, hes, fallback, notes: (:), henotes: (:)) = {
  if ens.len() == 0 { he-stack(hes); fallback() } else { bireading(ens, hes, notes: notes, henotes: henotes) }
}

#let gen22-he-rows = (
  [#rd("1")[וַיְהִ֗י אַחַר֙ הַדְּבָרִ֣ים הָאֵ֔לֶּה וְהָ֣אֱלֹהִ֔ים נִסָּ֖ה אֶת־אַבְרָהָ֑ם וַיֹּ֣אמֶר אֵלָ֔יו אַבְרָהָ֖ם וַיֹּ֥אמֶר הִנֵּֽנִי׃] #rd("2")[וַיֹּ֡אמֶר קַח־נָ֠א אֶת־בִּנְךָ֨ אֶת־יְחִֽידְךָ֤ אֲשֶׁר־אָהַ֙בְתָּ֙ אֶת־יִצְחָ֔ק וְלֶ֨ךְ־לְךָ֔ אֶל־אֶ֖רֶץ הַמֹּרִיָּ֑ה וְהַעֲלֵ֤הוּ שָׁם֙ לְעֹלָ֔ה עַ֚ל אַחַ֣ד הֶֽהָרִ֔ים אֲשֶׁ֖ר אֹמַ֥ר אֵלֶֽיךָ׃] #rd("3")[וַיַּשְׁכֵּ֨ם אַבְרָהָ֜ם בַּבֹּ֗קֶר וַֽיַּחֲבֹשׁ֙ אֶת־חֲמֹר֔וֹ וַיִּקַּ֞ח אֶת־שְׁנֵ֤י נְעָרָיו֙ אִתּ֔וֹ וְאֵ֖ת יִצְחָ֣ק בְּנ֑וֹ וַיְבַקַּע֙ עֲצֵ֣י עֹלָ֔ה וַיָּ֣קׇם וַיֵּ֔לֶךְ אֶל־הַמָּק֖וֹם אֲשֶׁר־אָֽמַר־ל֥וֹ הָאֱלֹהִֽים׃]],
  [#rd("4")[בַּיּ֣וֹם הַשְּׁלִישִׁ֗י וַיִּשָּׂ֨א אַבְרָהָ֧ם אֶת־עֵינָ֛יו וַיַּ֥רְא אֶת־הַמָּק֖וֹם מֵרָחֹֽק׃] #rd("5")[וַיֹּ֨אמֶר אַבְרָהָ֜ם אֶל־נְעָרָ֗יו שְׁבוּ־לָכֶ֥ם פֹּה֙ עִֽם־הַחֲמ֔וֹר וַאֲנִ֣י וְהַנַּ֔עַר נֵלְכָ֖ה עַד־כֹּ֑ה וְנִֽשְׁתַּחֲוֶ֖ה וְנָשׁ֥וּבָה אֲלֵיכֶֽם׃] #rd("6")[וַיִּקַּ֨ח אַבְרָהָ֜ם אֶת־עֲצֵ֣י הָעֹלָ֗ה וַיָּ֙שֶׂם֙ עַל־יִצְחָ֣ק בְּנ֔וֹ וַיִּקַּ֣ח בְּיָד֔וֹ אֶת־הָאֵ֖שׁ וְאֶת־הַֽמַּאֲכֶ֑לֶת וַיֵּלְכ֥וּ שְׁנֵיהֶ֖ם יַחְדָּֽו׃] #rd("7")[וַיֹּ֨אמֶר יִצְחָ֜ק אֶל־אַבְרָהָ֤ם אָבִיו֙ וַיֹּ֣אמֶר אָבִ֔י וַיֹּ֖אמֶר הִנֶּ֣נִּֽי בְנִ֑י וַיֹּ֗אמֶר הִנֵּ֤ה הָאֵשׁ֙ וְהָ֣עֵצִ֔ים וְאַיֵּ֥ה הַשֶּׂ֖ה לְעֹלָֽה׃] #rd("8")[וַיֹּ֙אמֶר֙ אַבְרָהָ֔ם אֱלֹהִ֞ים יִרְאֶה־לּ֥וֹ הַשֶּׂ֛ה לְעֹלָ֖ה בְּנִ֑י וַיֵּלְכ֥וּ שְׁנֵיהֶ֖ם יַחְדָּֽו׃]],
  [#rd("9")[וַיָּבֹ֗אוּ אֶֽל־הַמָּקוֹם֮ אֲשֶׁ֣ר אָֽמַר־ל֣וֹ הָאֱלֹהִים֒ וַיִּ֨בֶן שָׁ֤ם אַבְרָהָם֙ אֶת־הַמִּזְבֵּ֔חַ וַֽיַּעֲרֹ֖ךְ אֶת־הָעֵצִ֑ים וַֽיַּעֲקֹד֙ אֶת־יִצְחָ֣ק בְּנ֔וֹ וַיָּ֤שֶׂם אֹתוֹ֙ עַל־הַמִּזְבֵּ֔חַ מִמַּ֖עַל לָעֵצִֽים׃] #rd("10")[וַיִּשְׁלַ֤ח אַבְרָהָם֙ אֶת־יָד֔וֹ וַיִּקַּ֖ח אֶת־הַֽמַּאֲכֶ֑לֶת לִשְׁחֹ֖ט אֶת־בְּנֽוֹ׃]],
  [#rd("11")[וַיִּקְרָ֨א אֵלָ֜יו מַלְאַ֤ךְ יְהֹוָה֙ מִן־הַשָּׁמַ֔יִם וַיֹּ֖אמֶר אַבְרָהָ֣ם ׀ אַבְרָהָ֑ם וַיֹּ֖אמֶר הִנֵּֽנִי׃] #rd("12")[וַיֹּ֗אמֶר אַל־תִּשְׁלַ֤ח יָֽדְךָ֙ אֶל־הַנַּ֔עַר וְאַל־תַּ֥עַשׂ ל֖וֹ מְא֑וּמָה כִּ֣י ׀ עַתָּ֣ה יָדַ֗עְתִּי כִּֽי־יְרֵ֤א אֱלֹהִים֙ אַ֔תָּה וְלֹ֥א חָשַׂ֛כְתָּ אֶת־בִּנְךָ֥ אֶת־יְחִידְךָ֖ מִמֶּֽנִּי׃] #rd("13")[וַיִּשָּׂ֨א אַבְרָהָ֜ם אֶת־עֵינָ֗יו וַיַּרְא֙ וְהִנֵּה־אַ֔יִל אַחַ֕ר נֶאֱחַ֥ז בַּסְּבַ֖ךְ בְּקַרְנָ֑יו וַיֵּ֤לֶךְ אַבְרָהָם֙ וַיִּקַּ֣ח אֶת־הָאַ֔יִל וַיַּעֲלֵ֥הוּ לְעֹלָ֖ה תַּ֥חַת בְּנֽוֹ׃] #rd("14")[וַיִּקְרָ֧א אַבְרָהָ֛ם שֵֽׁם־הַמָּק֥וֹם הַה֖וּא יְהֹוָ֣ה ׀ יִרְאֶ֑ה אֲשֶׁר֙ יֵאָמֵ֣ר הַיּ֔וֹם בְּהַ֥ר יְהֹוָ֖ה יֵרָאֶֽה׃]],
  [#rd("15")[וַיִּקְרָ֛א מַלְאַ֥ךְ יְהֹוָ֖ה אֶל־אַבְרָהָ֑ם שֵׁנִ֖ית מִן־הַשָּׁמָֽיִם׃] #rd("16")[וַיֹּ֕אמֶר בִּ֥י נִשְׁבַּ֖עְתִּי נְאֻם־יְהֹוָ֑ה כִּ֗י יַ֚עַן אֲשֶׁ֤ר עָשִׂ֙יתָ֙ אֶת־הַדָּבָ֣ר הַזֶּ֔ה וְלֹ֥א חָשַׂ֖כְתָּ אֶת־בִּנְךָ֥ אֶת־יְחִידֶֽךָ׃] #rd("17")[כִּֽי־בָרֵ֣ךְ אֲבָרֶכְךָ֗ וְהַרְבָּ֨ה אַרְבֶּ֤ה אֶֽת־זַרְעֲךָ֙ כְּכוֹכְבֵ֣י הַשָּׁמַ֔יִם וְכַח֕וֹל אֲשֶׁ֖ר עַל־שְׂפַ֣ת הַיָּ֑ם וְיִרַ֣שׁ זַרְעֲךָ֔ אֵ֖ת שַׁ֥עַר אֹיְבָֽיו׃] #rd("18")[וְהִתְבָּרְכ֣וּ בְזַרְעֲךָ֔ כֹּ֖ל גּוֹיֵ֣י הָאָ֑רֶץ עֵ֕קֶב אֲשֶׁ֥ר שָׁמַ֖עְתָּ בְּקֹלִֽי׃] #rd("19")[וַיָּ֤שׇׁב אַבְרָהָם֙ אֶל־נְעָרָ֔יו וַיָּקֻ֛מוּ וַיֵּלְכ֥וּ יַחְדָּ֖ו אֶל־בְּאֵ֣ר שָׁ֑בַע וַיֵּ֥שֶׁב אַבְרָהָ֖ם בִּבְאֵ֥ר שָֽׁבַע׃]],
  [#rd("20")[וַיְהִ֗י אַחֲרֵי֙ הַדְּבָרִ֣ים הָאֵ֔לֶּה וַיֻּגַּ֥ד לְאַבְרָהָ֖ם לֵאמֹ֑ר הִ֠נֵּ֠ה יָלְדָ֨ה מִלְכָּ֥ה גַם־הִ֛וא בָּנִ֖ים לְנָח֥וֹר אָחִֽיךָ׃] #rd("21")[אֶת־ע֥וּץ בְּכֹר֖וֹ וְאֶת־בּ֣וּז אָחִ֑יו וְאֶת־קְמוּאֵ֖ל אֲבִ֥י אֲרָֽם׃] #rd("22")[וְאֶת־כֶּ֣שֶׂד וְאֶת־חֲז֔וֹ וְאֶת־פִּלְדָּ֖שׁ וְאֶת־יִדְלָ֑ף וְאֵ֖ת בְּתוּאֵֽל׃]],
  [#rd("23")[וּבְתוּאֵ֖ל יָלַ֣ד אֶת־רִבְקָ֑ה שְׁמֹנָ֥ה אֵ֙לֶּה֙ יָלְדָ֣ה מִלְכָּ֔ה לְנָח֖וֹר אֲחִ֥י אַבְרָהָֽם׃] #rd("24")[וּפִֽילַגְשׁ֖וֹ וּשְׁמָ֣הּ רְאוּמָ֑ה וַתֵּ֤לֶד גַּם־הִוא֙ אֶת־טֶ֣בַח וְאֶת־גַּ֔חַם וְאֶת־תַּ֖חַשׁ וְאֶֽת־מַעֲכָֽה׃]],
)
#let jer31-he-rows = (
  [#rd("2")[כֹּ֚ה אָמַ֣ר יְהֹוָ֔ה מָצָ֥א חֵן֙ בַּמִּדְבָּ֔ר עַ֖ם שְׂרִ֣ידֵי חָ֑רֶב הָל֥וֹךְ לְהַרְגִּיע֖וֹ יִשְׂרָאֵֽל׃]],
  [#rd("3")[מֵרָח֕וֹק יְהֹוָ֖ה נִרְאָ֣ה לִ֑י וְאַהֲבַ֤ת עוֹלָם֙ אֲהַבְתִּ֔יךְ עַל־כֵּ֖ן מְשַׁכְתִּ֥יךְ חָֽסֶד׃] #rd("4")[ע֤וֹד אֶבְנֵךְ֙ וְֽנִבְנֵ֔ית בְּתוּלַ֖ת יִשְׂרָאֵ֑ל ע֚וֹד תַּעְדִּ֣י תֻפַּ֔יִךְ וְיָצָ֖את בִּמְח֥וֹל מְשַׂחֲקִֽים׃] #rd("5")[ע֚וֹד תִּטְּעִ֣י כְרָמִ֔ים בְּהָרֵ֖י שֹֽׁמְר֑וֹן נָטְע֥וּ נֹטְעִ֖ים וְחִלֵּֽלוּ׃]],
  [#rd("6")[כִּ֣י יֶשׁ־י֔וֹם קָרְא֥וּ נֹצְרִ֖ים בְּהַ֣ר אֶפְרָ֑יִם ק֚וּמוּ וְנַעֲלֶ֣ה צִיּ֔וֹן אֶל־יְהֹוָ֖ה אֱלֹהֵֽינוּ׃]],
  [#rd("7")[כִּי־כֹ֣ה ׀ אָמַ֣ר יְהֹוָ֗ה רׇנּ֤וּ לְיַֽעֲקֹב֙ שִׂמְחָ֔ה וְצַהֲל֖וּ בְּרֹ֣אשׁ הַגּוֹיִ֑ם הַשְׁמִ֤יעוּ הַֽלְלוּ֙ וְאִמְר֔וּ הוֹשַׁ֤ע יְהֹוָה֙ אֶֽת־עַמְּךָ֔ אֵ֖ת שְׁאֵרִ֥ית יִשְׂרָאֵֽל׃]],
  [#rd("8")[הִנְנִי֩ מֵבִ֨יא אוֹתָ֜ם מֵאֶ֣רֶץ צָפ֗וֹן וְקִבַּצְתִּים֮ מִיַּרְכְּתֵי־אָ֒רֶץ֒ בָּ֚ם עִוֵּ֣ר וּפִסֵּ֔חַ הָרָ֥ה וְיֹלֶ֖דֶת יַחְדָּ֑ו קָהָ֥ל גָּד֖וֹל יָשׁ֥וּבוּ הֵֽנָּה׃] #rd("9")[בִּבְכִ֣י יָבֹ֗אוּ וּֽבְתַחֲנוּנִים֮ אֽוֹבִילֵם֒ אֽוֹלִיכֵם֙ אֶל־נַ֣חֲלֵי מַ֔יִם בְּדֶ֣רֶךְ יָשָׁ֔ר לֹ֥א יִכָּשְׁל֖וּ בָּ֑הּ כִּֽי־הָיִ֤יתִי לְיִשְׂרָאֵל֙ לְאָ֔ב וְאֶפְרַ֖יִם בְּכֹ֥רִי הֽוּא׃] #rd("10")[שִׁמְע֤וּ דְבַר־יְהֹוָה֙ גּוֹיִ֔ם וְהַגִּ֥ידוּ בָאִיִּ֖ים מִמֶּרְחָ֑ק וְאִמְר֗וּ מְזָרֵ֤ה יִשְׂרָאֵל֙ יְקַבְּצֶ֔נּוּ וּשְׁמָר֖וֹ כְּרֹעֶ֥ה עֶדְרֽוֹ׃]],
  [#rd("11")[כִּֽי־פָדָ֥ה יְהֹוָ֖ה אֶֽת־יַעֲקֹ֑ב וּגְאָל֕וֹ מִיַּ֖ד חָזָ֥ק מִמֶּֽנּוּ׃]],
  [#rd("12")[וּבָ֘אוּ֮ וְרִנְּנ֣וּ בִמְרוֹם־צִיּוֹן֒ וְנָהֲר֞וּ אֶל־ט֣וּב יְהֹוָ֗ה עַל־דָּגָן֙ וְעַל־תִּירֹ֣שׁ וְעַל־יִצְהָ֔ר וְעַל־בְּנֵי־צֹ֖אן וּבָקָ֑ר וְהָיְתָ֤ה נַפְשָׁם֙ כְּגַ֣ן רָוֶ֔ה וְלֹא־יוֹסִ֥יפוּ לְדַאֲבָ֖ה עֽוֹד׃]],
  [#rd("13")[אָ֣ז תִּשְׂמַ֤ח בְּתוּלָה֙ בְּמָח֔וֹל וּבַחֻרִ֥ים וּזְקֵנִ֖ים יַחְדָּ֑ו וְהָפַכְתִּ֨י אֶבְלָ֤ם לְשָׂשׂוֹן֙ וְנִ֣חַמְתִּ֔ים וְשִׂמַּחְתִּ֖ים מִיגוֹנָֽם׃]],
  [#rd("14")[וְרִוֵּיתִ֛י נֶ֥פֶשׁ הַכֹּהֲנִ֖ים דָּ֑שֶׁן וְעַמִּ֛י אֶת־טוּבִ֥י יִשְׂבָּ֖עוּ נְאֻם־יְהֹוָֽה׃]],
  [#rd("15")[כֹּ֣ה ׀ אָמַ֣ר יְהֹוָ֗ה ק֣וֹל בְּרָמָ֤ה נִשְׁמָע֙ נְהִי֙ בְּכִ֣י תַמְרוּרִ֔ים רָחֵ֖ל מְבַכָּ֣ה עַל־בָּנֶ֑יהָ מֵאֲנָ֛ה לְהִנָּחֵ֥ם עַל־בָּנֶ֖יהָ כִּ֥י אֵינֶֽנּוּ׃]],
  [#rd("16")[כֹּ֣ה ׀ אָמַ֣ר יְהֹוָ֗ה מִנְעִ֤י קוֹלֵךְ֙ מִבֶּ֔כִי וְעֵינַ֖יִךְ מִדִּמְעָ֑ה כִּי֩ יֵ֨שׁ שָׂכָ֤ר לִפְעֻלָּתֵךְ֙ נְאֻם־יְהֹוָ֔ה וְשָׁ֖בוּ מֵאֶ֥רֶץ אוֹיֵֽב׃] #rd("17")[וְיֵשׁ־תִּקְוָ֥ה לְאַחֲרִיתֵ֖ךְ נְאֻם־יְהֹוָ֑ה וְשָׁ֥בוּ בָנִ֖ים לִגְבוּלָֽם׃] #rd("18")[שָׁמ֣וֹעַ שָׁמַ֗עְתִּי אֶפְרַ֙יִם֙ מִתְנוֹדֵ֔ד יִסַּרְתַּ֙נִי֙ וָֽאִוָּסֵ֔ר כְּעֵ֖גֶל לֹ֣א לֻמָּ֑ד הֲשִׁבֵ֣נִי וְאָשׁ֔וּבָה כִּ֥י אַתָּ֖ה יְהֹוָ֥ה אֱלֹהָֽי׃]],
  [#rd("19")[כִּֽי־אַחֲרֵ֤י שׁוּבִי֙ נִחַ֔מְתִּי וְאַֽחֲרֵי֙ הִוָּ֣דְעִ֔י סָפַ֖קְתִּי עַל־יָרֵ֑ךְ בֹּ֚שְׁתִּי וְגַם־נִכְלַ֔מְתִּי כִּ֥י נָשָׂ֖אתִי חֶרְפַּ֥ת נְעוּרָֽי׃]],
  [#rd("20")[הֲבֵן֩ יַקִּ֨יר לִ֜י אֶפְרַ֗יִם אִ֚ם יֶ֣לֶד שַׁעֲשֻׁעִ֔ים כִּֽי־מִדֵּ֤י דַבְּרִי֙ בּ֔וֹ זָכֹ֥ר אֶזְכְּרֶ֖נּוּ ע֑וֹד עַל־כֵּ֗ן הָמ֤וּ מֵעַי֙ ל֔וֹ רַחֵ֥ם אֲֽרַחֲמֶ֖נּוּ נְאֻם־יְהֹוָֽה׃]],
)

#let gen21-he-rows = (
  [#rd("1")[וַֽיהֹוָ֛ה פָּקַ֥ד אֶת־שָׂרָ֖ה כַּאֲשֶׁ֣ר אָמָ֑ר וַיַּ֧עַשׂ יְהֹוָ֛ה לְשָׂרָ֖ה כַּאֲשֶׁ֥ר דִּבֵּֽר׃] #rd("2")[וַתַּ֩הַר֩ וַתֵּ֨לֶד שָׂרָ֧ה לְאַבְרָהָ֛ם בֵּ֖ן לִזְקֻנָ֑יו לַמּוֹעֵ֕ד אֲשֶׁר־דִּבֶּ֥ר אֹת֖וֹ אֱלֹהִֽים׃] #rd("3")[וַיִּקְרָ֨א אַבְרָהָ֜ם אֶֽת־שֶׁם־בְּנ֧וֹ הַנּֽוֹלַד־ל֛וֹ אֲשֶׁר־יָלְדָה־לּ֥וֹ שָׂרָ֖ה יִצְחָֽק׃] #rd("4")[וַיָּ֤מׇל אַבְרָהָם֙ אֶת־יִצְחָ֣ק בְּנ֔וֹ בֶּן־שְׁמֹנַ֖ת יָמִ֑ים כַּאֲשֶׁ֛ר צִוָּ֥ה אֹת֖וֹ אֱלֹהִֽים׃] #rd("5")[וְאַבְרָהָ֖ם בֶּן־מְאַ֣ת שָׁנָ֑ה בְּהִוָּ֣לֶד ל֔וֹ אֵ֖ת יִצְחָ֥ק בְּנֽוֹ׃]],
  [#rd("6")[וַתֹּ֣אמֶר שָׂרָ֔ה צְחֹ֕ק עָ֥שָׂה לִ֖י אֱלֹהִ֑ים כׇּל־הַשֹּׁמֵ֖עַ יִֽצְחַק־לִֽי׃] #rd("7")[וַתֹּ֗אמֶר מִ֤י מִלֵּל֙ לְאַבְרָהָ֔ם הֵינִ֥יקָה בָנִ֖ים שָׂרָ֑ה כִּֽי־יָלַ֥דְתִּי בֵ֖ן לִזְקֻנָֽיו׃]],
  [#rd("8")[וַיִּגְדַּ֥ל הַיֶּ֖לֶד וַיִּגָּמַ֑ל וַיַּ֤עַשׂ אַבְרָהָם֙ מִשְׁתֶּ֣ה גָד֔וֹל בְּי֖וֹם הִגָּמֵ֥ל אֶת־יִצְחָֽק׃] #rd("9")[וַתֵּ֨רֶא שָׂרָ֜ה אֶֽת־בֶּן־הָגָ֧ר הַמִּצְרִ֛ית אֲשֶׁר־יָלְדָ֥ה לְאַבְרָהָ֖ם מְצַחֵֽק׃] #rd("10")[וַתֹּ֙אמֶר֙ לְאַבְרָהָ֔ם גָּרֵ֛שׁ הָאָמָ֥ה הַזֹּ֖את וְאֶת־בְּנָ֑הּ כִּ֣י לֹ֤א יִירַשׁ֙ בֶּן־הָאָמָ֣ה הַזֹּ֔את עִם־בְּנִ֖י עִם־יִצְחָֽק׃] #rd("11")[וַיֵּ֧רַע הַדָּבָ֛ר מְאֹ֖ד בְּעֵינֵ֣י אַבְרָהָ֑ם עַ֖ל אוֹדֹ֥ת בְּנֽוֹ׃]],
  [#rd("12")[וַיֹּ֨אמֶר אֱלֹהִ֜ים אֶל־אַבְרָהָ֗ם אַל־יֵרַ֤ע בְּעֵינֶ֙יךָ֙ עַל־הַנַּ֣עַר וְעַל־אֲמָתֶ֔ךָ כֹּל֩ אֲשֶׁ֨ר תֹּאמַ֥ר אֵלֶ֛יךָ שָׂרָ֖ה שְׁמַ֣ע בְּקֹלָ֑הּ כִּ֣י בְיִצְחָ֔ק יִקָּרֵ֥א לְךָ֖ זָֽרַע׃] #rd("13")[וְגַ֥ם אֶת־בֶּן־הָאָמָ֖ה לְג֣וֹי אֲשִׂימֶ֑נּוּ כִּ֥י זַרְעֲךָ֖ הֽוּא׃]],
  [#rd("14")[וַיַּשְׁכֵּ֣ם אַבְרָהָ֣ם ׀ בַּבֹּ֡קֶר וַיִּֽקַּֽח־לֶ֩חֶם֩ וְחֵ֨מַת מַ֜יִם וַיִּתֵּ֣ן אֶל־הָ֠גָ֠ר שָׂ֧ם עַל־שִׁכְמָ֛הּ וְאֶת־הַיֶּ֖לֶד וַֽיְשַׁלְּחֶ֑הָ וַתֵּ֣לֶךְ וַתֵּ֔תַע בְּמִדְבַּ֖ר בְּאֵ֥ר שָֽׁבַע׃] #rd("15")[וַיִּכְל֥וּ הַמַּ֖יִם מִן־הַחֵ֑מֶת וַתַּשְׁלֵ֣ךְ אֶת־הַיֶּ֔לֶד תַּ֖חַת אַחַ֥ד הַשִּׂיחִֽם׃] #rd("16")[וַתֵּ֩לֶךְ֩ וַתֵּ֨שֶׁב לָ֜הּ מִנֶּ֗גֶד הַרְחֵק֙ כִּמְטַחֲוֵ֣י קֶ֔שֶׁת כִּ֣י אָֽמְרָ֔ה אַל־אֶרְאֶ֖ה בְּמ֣וֹת הַיָּ֑לֶד וַתֵּ֣שֶׁב מִנֶּ֔גֶד וַתִּשָּׂ֥א אֶת־קֹלָ֖הּ וַתֵּֽבְךְּ׃]],
  [#rd("17")[וַיִּשְׁמַ֣ע אֱלֹהִים֮ אֶת־ק֣וֹל הַנַּ֒עַר֒ וַיִּקְרָא֩ מַלְאַ֨ךְ אֱלֹהִ֤ים ׀ אֶל־הָגָר֙ מִן־הַשָּׁמַ֔יִם וַיֹּ֥אמֶר לָ֖הּ מַה־לָּ֣ךְ הָגָ֑ר אַל־תִּ֣ירְאִ֔י כִּֽי־שָׁמַ֧ע אֱלֹהִ֛ים אֶל־ק֥וֹל הַנַּ֖עַר בַּאֲשֶׁ֥ר הוּא־שָֽׁם׃] #rd("18")[ק֚וּמִי שְׂאִ֣י אֶת־הַנַּ֔עַר וְהַחֲזִ֥יקִי אֶת־יָדֵ֖ךְ בּ֑וֹ כִּֽי־לְג֥וֹי גָּד֖וֹל אֲשִׂימֶֽנּוּ׃] #rd("19")[וַיִּפְקַ֤ח אֱלֹהִים֙ אֶת־עֵינֶ֔יהָ וַתֵּ֖רֶא בְּאֵ֣ר מָ֑יִם וַתֵּ֜לֶךְ וַתְּמַלֵּ֤א אֶת־הַחֵ֙מֶת֙ מַ֔יִם וַתַּ֖שְׁקְ אֶת־הַנָּֽעַר׃]],
  [#rd("20")[וַיְהִ֧י אֱלֹהִ֛ים אֶת־הַנַּ֖עַר וַיִּגְדָּ֑ל וַיֵּ֙שֶׁב֙ בַּמִּדְבָּ֔ר וַיְהִ֖י רֹבֶ֥ה קַשָּֽׁת׃] #rd("21")[וַיֵּ֖שֶׁב בְּמִדְבַּ֣ר פָּארָ֑ן וַתִּֽקַּֽח־ל֥וֹ אִמּ֛וֹ אִשָּׁ֖ה מֵאֶ֥רֶץ מִצְרָֽיִם׃]],
  [#rd("22")[וַֽיְהִי֙ בָּעֵ֣ת הַהִ֔וא וַיֹּ֣אמֶר אֲבִימֶ֗לֶךְ וּפִיכֹל֙ שַׂר־צְבָא֔וֹ אֶל־אַבְרָהָ֖ם לֵאמֹ֑ר אֱלֹהִ֣ים עִמְּךָ֔ בְּכֹ֥ל אֲשֶׁר־אַתָּ֖ה עֹשֶֽׂה׃] #rd("23")[וְעַתָּ֗ה הִשָּׁ֨בְעָה לִּ֤י בֵֽאלֹהִים֙ הֵ֔נָּה אִם־תִּשְׁקֹ֣ר לִ֔י וּלְנִינִ֖י וּלְנֶכְדִּ֑י כַּחֶ֜סֶד אֲשֶׁר־עָשִׂ֤יתִי עִמְּךָ֙ תַּעֲשֶׂ֣ה עִמָּדִ֔י וְעִם־הָאָ֖רֶץ אֲשֶׁר־גַּ֥רְתָּה בָּֽהּ׃] #rd("24")[וַיֹּ֙אמֶר֙ אַבְרָהָ֔ם אָנֹכִ֖י אִשָּׁבֵֽעַ׃]],
  [#rd("25")[וְהוֹכִ֥חַ אַבְרָהָ֖ם אֶת־אֲבִימֶ֑לֶךְ עַל־אֹדוֹת֙ בְּאֵ֣ר הַמַּ֔יִם אֲשֶׁ֥ר גָּזְל֖וּ עַבְדֵ֥י אֲבִימֶֽלֶךְ׃] #rd("26")[וַיֹּ֣אמֶר אֲבִימֶ֔לֶךְ לֹ֣א יָדַ֔עְתִּי מִ֥י עָשָׂ֖ה אֶת־הַדָּבָ֣ר הַזֶּ֑ה וְגַם־אַתָּ֞ה לֹא־הִגַּ֣דְתָּ לִּ֗י וְגַ֧ם אָנֹכִ֛י לֹ֥א שָׁמַ֖עְתִּי בִּלְתִּ֥י הַיּֽוֹם׃] #rd("27")[וַיִּקַּ֤ח אַבְרָהָם֙ צֹ֣אן וּבָקָ֔ר וַיִּתֵּ֖ן לַאֲבִימֶ֑לֶךְ וַיִּכְרְת֥וּ שְׁנֵיהֶ֖ם בְּרִֽית׃]],
  [#rd("28")[וַיַּצֵּ֣ב אַבְרָהָ֗ם אֶת־שֶׁ֛בַע כִּבְשֹׂ֥ת הַצֹּ֖אן לְבַדְּהֶֽן׃] #rd("29")[וַיֹּ֥אמֶר אֲבִימֶ֖לֶךְ אֶל־אַבְרָהָ֑ם מָ֣ה הֵ֗נָּה שֶׁ֤בַע כְּבָשֹׂת֙ הָאֵ֔לֶּה אֲשֶׁ֥ר הִצַּ֖בְתָּ לְבַדָּֽנָה׃] #rd("30")[וַיֹּ֕אמֶר כִּ֚י אֶת־שֶׁ֣בַע כְּבָשֹׂ֔ת תִּקַּ֖ח מִיָּדִ֑י בַּעֲבוּר֙ תִּֽהְיֶה־לִּ֣י לְעֵדָ֔ה כִּ֥י חָפַ֖רְתִּי אֶת־הַבְּאֵ֥ר הַזֹּֽאת׃] #rd("31")[עַל־כֵּ֗ן קָרָ֛א לַמָּק֥וֹם הַה֖וּא בְּאֵ֣ר שָׁ֑בַע כִּ֛י שָׁ֥ם נִשְׁבְּע֖וּ שְׁנֵיהֶֽם׃]],
  [#rd("32")[וַיִּכְרְת֥וּ בְרִ֖ית בִּבְאֵ֣ר שָׁ֑בַע וַיָּ֣קׇם אֲבִימֶ֗לֶךְ וּפִיכֹל֙ שַׂר־צְבָא֔וֹ וַיָּשֻׁ֖בוּ אֶל־אֶ֥רֶץ פְּלִשְׁתִּֽים׃] #rd("33")[וַיִּטַּ֥ע אֶ֖שֶׁל בִּבְאֵ֣ר שָׁ֑בַע וַיִּ֨קְרָא־שָׁ֔ם בְּשֵׁ֥ם יְהֹוָ֖ה אֵ֥ל עוֹלָֽם׃] #rd("34")[וַיָּ֧גׇר אַבְרָהָ֛ם בְּאֶ֥רֶץ פְּלִשְׁתִּ֖ים יָמִ֥ים רַבִּֽים׃]],
)
#let sam1-he-rows = (
  [#rd("1")[וַיְהִי֩ אִ֨ישׁ אֶחָ֜ד מִן־הָרָמָתַ֛יִם צוֹפִ֖ים מֵהַ֣ר אֶפְרָ֑יִם וּשְׁמ֡וֹ אֶ֠לְקָנָ֠ה בֶּן־יְרֹחָ֧ם בֶּן־אֱלִיה֛וּא בֶּן־תֹּ֥חוּ בֶן־צ֖וּף אֶפְרָתִֽי׃] #rd("2")[וְלוֹ֙ שְׁתֵּ֣י נָשִׁ֔ים שֵׁ֤ם אַחַת֙ חַנָּ֔ה וְשֵׁ֥ם הַשֵּׁנִ֖ית פְּנִנָּ֑ה וַיְהִ֤י לִפְנִנָּה֙ יְלָדִ֔ים וּלְחַנָּ֖ה אֵ֥ין יְלָדִֽים׃] #rd("3")[וְעָלָה֩ הָאִ֨ישׁ הַה֤וּא מֵֽעִירוֹ֙ מִיָּמִ֣ים ׀ יָמִ֔ימָה לְהִֽשְׁתַּחֲוֺ֧ת וְלִזְבֹּ֛חַ לַיהֹוָ֥ה צְבָא֖וֹת בְּשִׁלֹ֑ה וְשָׁ֞ם שְׁנֵ֣י בְנֵֽי־עֵלִ֗י חׇפְנִי֙ וּפִ֣נְחָ֔ס כֹּהֲנִ֖ים לַיהֹוָֽה׃]],
  [#rd("4")[וַיְהִ֣י הַיּ֔וֹם וַיִּזְבַּ֖ח אֶלְקָנָ֑ה וְנָתַ֞ן לִפְנִנָּ֣ה אִשְׁתּ֗וֹ וּֽלְכׇל־בָּנֶ֛יהָ וּבְנוֹתֶ֖יהָ מָנֽוֹת׃] #rd("5")[וּלְחַנָּ֕ה יִתֵּ֛ן מָנָ֥ה אַחַ֖ת אַפָּ֑יִם כִּ֤י אֶת־חַנָּה֙ אָהֵ֔ב וַיהֹוָ֖ה סָגַ֥ר רַחְמָֽהּ׃] #rd("6")[וְכִעֲסַ֤תָּה צָרָתָהּ֙ גַּם־כַּ֔עַס בַּעֲב֖וּר הַרְּעִמָ֑הּ כִּֽי־סָגַ֥ר יְהֹוָ֖ה בְּעַ֥ד רַחְמָֽהּ׃]],
  [#rd("7")[וְכֵ֨ן יַעֲשֶׂ֜ה שָׁנָ֣ה בְשָׁנָ֗ה מִדֵּ֤י עֲלֹתָהּ֙ בְּבֵ֣ית יְהֹוָ֔ה כֵּ֖ן תַּכְעִסֶ֑נָּה וַתִּבְכֶּ֖ה וְלֹ֥א תֹאכַֽל׃] #rd("8")[וַיֹּ֨אמֶר לָ֜הּ אֶלְקָנָ֣ה אִישָׁ֗הּ חַנָּה֙ לָ֣מֶה תִבְכִּ֗י וְלָ֙מֶה֙ לֹ֣א תֹֽאכְלִ֔י וְלָ֖מֶה יֵרַ֣ע לְבָבֵ֑ךְ הֲל֤וֹא אָֽנֹכִי֙ ט֣וֹב לָ֔ךְ מֵעֲשָׂרָ֖ה בָּנִֽים׃]],
  [#rd("9")[וַתָּ֣קׇם חַנָּ֔ה אַחֲרֵ֛י אׇכְלָ֥הֿ בְשִׁלֹ֖ה וְאַחֲרֵ֣י שָׁתֹ֑ה וְעֵלִ֣י הַכֹּהֵ֗ן יֹשֵׁב֙ עַל־הַכִּסֵּ֔א עַל־מְזוּזַ֖ת הֵיכַ֥ל יְהֹוָֽה׃] #rd("10")[וְהִ֖יא מָ֣רַת נָ֑פֶשׁ וַתִּתְפַּלֵּ֥ל עַל־יְהֹוָ֖ה וּבָכֹ֥ה תִבְכֶּֽה׃] #rd("11")[וַתִּדֹּ֨ר נֶ֜דֶר וַתֹּאמַ֗ר יְהֹוָ֨ה צְבָא֜וֹת אִם־רָאֹ֥ה תִרְאֶ֣ה ׀ בׇּעֳנִ֣י אֲמָתֶ֗ךָ וּזְכַרְתַּ֙נִי֙ וְלֹא־תִשְׁכַּ֣ח אֶת־אֲמָתֶ֔ךָ וְנָתַתָּ֥ה לַאֲמָתְךָ֖ זֶ֣רַע אֲנָשִׁ֑ים וּנְתַתִּ֤יו לַֽיהֹוָה֙ כׇּל־יְמֵ֣י חַיָּ֔יו וּמוֹרָ֖ה לֹא־יַעֲלֶ֥ה עַל־רֹאשֽׁוֹ׃]],
  [#rd("12")[וְהָיָה֙ כִּ֣י הִרְבְּתָ֔ה לְהִתְפַּלֵּ֖ל לִפְנֵ֣י יְהֹוָ֑ה וְעֵלִ֖י שֹׁמֵ֥ר אֶת־פִּֽיהָ׃] #rd("13")[וְחַנָּ֗ה הִ֚יא מְדַבֶּ֣רֶת עַל־לִבָּ֔הּ רַ֚ק שְׂפָתֶ֣יהָ נָּע֔וֹת וְקוֹלָ֖הּ לֹ֣א יִשָּׁמֵ֑עַ וַיַּחְשְׁבֶ֥הָ עֵלִ֖י לְשִׁכֹּרָֽה׃] #rd("14")[וַיֹּ֤אמֶר אֵלֶ֙יהָ֙ עֵלִ֔י עַד־מָתַ֖י תִּשְׁתַּכָּרִ֑ין הָסִ֥ירִי אֶת־יֵינֵ֖ךְ מֵעָלָֽיִךְ׃] #rd("15")[וַתַּ֨עַן חַנָּ֤ה וַתֹּ֙אמֶר֙ לֹ֣א אֲדֹנִ֔י אִשָּׁ֤ה קְשַׁת־ר֙וּחַ֙ אָנֹ֔כִי וְיַ֥יִן וְשֵׁכָ֖ר לֹ֣א שָׁתִ֑יתִי וָאֶשְׁפֹּ֥ךְ אֶת־נַפְשִׁ֖י לִפְנֵ֥י יְהֹוָֽה׃]],
  [#rd("16")[אַל־תִּתֵּן֙ אֶת־אֲמָ֣תְךָ֔ לִפְנֵ֖י בַּת־בְּלִיָּ֑עַל כִּֽי־מֵרֹ֥ב שִׂיחִ֛י וְכַעְסִ֖י דִּבַּ֥רְתִּי עַד־הֵֽנָּה׃] #rd("17")[וַיַּ֧עַן עֵלִ֛י וַיֹּ֖אמֶר לְכִ֣י לְשָׁל֑וֹם וֵאלֹהֵ֣י יִשְׂרָאֵ֗ל יִתֵּן֙ אֶת־שֵׁ֣לָתֵ֔ךְ אֲשֶׁ֥ר שָׁאַ֖לְתְּ מֵעִמּֽוֹ׃] #rd("18")[וַתֹּ֕אמֶר תִּמְצָ֧א שִׁפְחָתְךָ֛ חֵ֖ן בְּעֵינֶ֑יךָ וַתֵּ֨לֶךְ הָאִשָּׁ֤ה לְדַרְכָּהּ֙ וַתֹּאכַ֔ל וּפָנֶ֥יהָ לֹא־הָֽיוּ־לָ֖הּ עֽוֹד׃]],
  [#rd("19")[וַיַּשְׁכִּ֣מוּ בַבֹּ֗קֶר וַיִּֽשְׁתַּחֲווּ֙ לִפְנֵ֣י יְהֹוָ֔ה וַיָּשֻׁ֛בוּ וַיָּבֹ֥אוּ אֶל־בֵּיתָ֖ם הָרָמָ֑תָה וַיֵּ֤דַע אֶלְקָנָה֙ אֶת־חַנָּ֣ה אִשְׁתּ֔וֹ וַֽיִּזְכְּרֶ֖הָ יְהֹוָֽה׃] #rd("20")[וַֽיְהִי֙ לִתְקֻפ֣וֹת הַיָּמִ֔ים וַתַּ֥הַר חַנָּ֖ה וַתֵּ֣לֶד בֵּ֑ן וַתִּקְרָ֤א אֶת־שְׁמוֹ֙ שְׁמוּאֵ֔ל כִּ֥י מֵיְהֹוָ֖ה שְׁאִלְתִּֽיו׃]],
  [#rd("21")[וַיַּ֛עַל הָאִ֥ישׁ אֶלְקָנָ֖ה וְכׇל־בֵּית֑וֹ לִזְבֹּ֧חַ לַיהֹוָ֛ה אֶת־זֶ֥בַח הַיָּמִ֖ים וְאֶת־נִדְרֽוֹ׃] #rd("22")[וְחַנָּ֖ה לֹ֣א עָלָ֑תָה כִּֽי־אָמְרָ֣ה לְאִישָׁ֗הּ עַ֣ד יִגָּמֵ֤ל הַנַּ֙עַר֙ וַהֲבִאֹתִ֗יו וְנִרְאָה֙ אֶת־פְּנֵ֣י יְהֹוָ֔ה וְיָ֥שַׁב שָׁ֖ם עַד־עוֹלָֽם׃] #rd("23")[וַיֹּ֣אמֶר לָהּ֩ אֶלְקָנָ֨ה אִישָׁ֜הּ עֲשִׂ֧י הַטּ֣וֹב בְּעֵינַ֗יִךְ שְׁבִי֙ עַד־גׇּמְלֵ֣ךְ אֹת֔וֹ אַ֛ךְ יָקֵ֥ם יְהֹוָ֖ה אֶת־דְּבָר֑וֹ וַתֵּ֤שֶׁב הָֽאִשָּׁה֙ וַתֵּ֣ינֶק אֶת־בְּנָ֔הּ עַד־גׇּמְלָ֖הּ אֹתֽוֹ׃]],
  [#rd("24")[וַתַּעֲלֵ֨הוּ עִמָּ֜הּ כַּאֲשֶׁ֣ר גְּמָלַ֗תּוּ בְּפָרִ֤ים שְׁלֹשָׁה֙ וְאֵיפָ֨ה אַחַ֥ת קֶ֙מַח֙ וְנֵ֣בֶל יַ֔יִן וַתְּבִאֵ֥הוּ בֵית־יְהֹוָ֖ה שִׁל֑וֹ וְהַנַּ֖עַר נָֽעַר׃] #rd("25")[וַֽיִּשְׁחֲט֖וּ אֶת־הַפָּ֑ר וַיָּבִ֥אוּ אֶת־הַנַּ֖עַר אֶל־עֵלִֽי׃] #rd("26")[וַתֹּ֙אמֶר֙ בִּ֣י אֲדֹנִ֔י חֵ֥י נַפְשְׁךָ֖ אֲדֹנִ֑י אֲנִ֣י הָאִשָּׁ֗ה הַנִּצֶּ֤בֶת עִמְּכָה֙ בָּזֶ֔ה לְהִתְפַּלֵּ֖ל אֶל־יְהֹוָֽה׃] #rd("27")[אֶל־הַנַּ֥עַר הַזֶּ֖ה הִתְפַּלָּ֑לְתִּי וַיִּתֵּ֨ן יְהֹוָ֥ה לִי֙ אֶת־שְׁאֵ֣לָתִ֔י אֲשֶׁ֥ר שָׁאַ֖לְתִּי מֵעִמּֽוֹ׃] #rd("28")[וְגַ֣ם אָנֹכִ֗י הִשְׁאִלְתִּ֙הוּ֙ לַֽיהֹוָ֔ה כׇּל־הַיָּמִים֙ אֲשֶׁ֣ר הָיָ֔ה ה֥וּא שָׁא֖וּל לַֽיהֹוָ֑ה וַיִּשְׁתַּ֥חוּ שָׁ֖ם לַֽיהֹוָֽה׃]],
)
#let sam1-song-he-rows = (
  [#rd("1")[וַתִּתְפַּלֵּ֤ל חַנָּה֙ וַתֹּאמַ֔ר עָלַ֤ץ לִבִּי֙ בַּֽיהֹוָ֔ה רָ֥מָה קַרְנִ֖י בַּֽיהֹוָ֑ה רָ֤חַב פִּי֙ עַל־א֣וֹיְבַ֔י כִּ֥י שָׂמַ֖חְתִּי בִּישׁוּעָתֶֽךָ׃] #rd("2")[אֵין־קָד֥וֹשׁ כַּיהֹוָ֖ה כִּ֣י אֵ֣ין בִּלְתֶּ֑ךָ וְאֵ֥ין צ֖וּר כֵּאלֹהֵֽינוּ׃]],
  [#rd("3")[אַל־תַּרְבּ֤וּ תְדַבְּרוּ֙ גְּבֹהָ֣ה גְבֹהָ֔ה יֵצֵ֥א עָתָ֖ק מִפִּיכֶ֑ם כִּ֣י אֵ֤ל דֵּעוֹת֙ יְהֹוָ֔ה וְל֥וֹ נִתְכְּנ֖וּ עֲלִלֽוֹת׃] #rd("4")[קֶ֥שֶׁת גִּבֹּרִ֖ים חַתִּ֑ים וְנִכְשָׁלִ֖ים אָ֥זְרוּ חָֽיִל׃] #rd("5")[שְׂבֵעִ֤ים בַּלֶּ֙חֶם֙ נִשְׂכָּ֔רוּ וּרְעֵבִ֖ים חָדֵ֑לּוּ עַד־עֲקָרָה֙ יָלְדָ֣ה שִׁבְעָ֔ה וְרַבַּ֥ת בָּנִ֖ים אֻמְלָֽלָה׃]],
  [#rd("6")[יְהֹוָ֖ה מֵמִ֣ית וּמְחַיֶּ֑ה מוֹרִ֥יד שְׁא֖וֹל וַיָּֽעַל׃] #rd("7")[יְהֹוָ֖ה מוֹרִ֣ישׁ וּמַעֲשִׁ֑יר מַשְׁפִּ֖יל אַף־מְרוֹמֵֽם׃] #rd("8")[מֵקִ֨ים מֵעָפָ֜ר דָּ֗ל מֵֽאַשְׁפֹּת֙ יָרִ֣ים אֶבְי֔וֹן לְהוֹשִׁיב֙ עִם־נְדִיבִ֔ים וְכִסֵּ֥א כָב֖וֹד יַנְחִלֵ֑ם כִּ֤י לַֽיהֹוָה֙ מְצֻ֣קֵי אֶ֔רֶץ וַיָּ֥שֶׁת עֲלֵיהֶ֖ם תֵּבֵֽל׃]],
  [#rd("9")[רַגְלֵ֤י חֲסִידָו֙ יִשְׁמֹ֔ר וּרְשָׁעִ֖ים בַּחֹ֣שֶׁךְ יִדָּ֑מּוּ כִּי־לֹ֥א בְכֹ֖חַ יִגְבַּר־אִֽישׁ׃] #rd("10")[יְהֹוָ֞ה יֵחַ֣תּוּ מְרִיבָ֗ו עָלָו֙ בַּשָּׁמַ֣יִם יַרְעֵ֔ם יְהֹוָ֖ה יָדִ֣ין אַפְסֵי־אָ֑רֶץ וְיִתֶּן־עֹ֣ז לְמַלְכּ֔וֹ וְיָרֵ֖ם קֶ֥רֶן מְשִׁיחֽוֹ׃]],
)


// =============== §0 · EIN KAMOCHA → VAY'HI BINSO'A — the ark opens ===============
// RH-1CD-2 (Daniel 2026-07-27, on RH-COVERAGE-001): until now this service had NO
// ark-opening and NO procession — it opened the ark straight onto the Thirteen
// Attributes, so on the most-attended morning of the year the room had nothing to
// sing as the scroll came out and moved through it. Promoted byte-for-byte out of
// shacharit/torah-service.typ into shared/torah-service-body.typ on the MEMO-1 W2
// pattern; nothing here is retyped. The order is Metsudah's own "Va'yehi Binsoa"
// node: Ein Kamocha → Av harachamim heitiva (a stanza inside it) → Vay'hi Binso'a →
// the Thirteen Attributes → Ribono shel olam.
// THE ARK OPENS HERE, at Vay'hi Binso'a — where the received rubric puts it and
// where this book's Shacharit volume already put it. So the Thirteen Attributes
// below no longer claim to open it (two openings a page apart stage nothing — the
// same reasoning RH-CMP-COV-2-4 applied to Avinu Malkeinu). The `rise:` override that
// used to pass `all rise` here was DROPPED 2026-07-30 (§B): the shared default — *some
// turn toward the ark, and rise* — now serves both volumes, and the whole room's rising
// on the Days of Awe is the rabbi's live announcement, not the margin's.
// Vay'hi Binso'a's seal is the repository's ONLY printing of *Baruch shenatan
// Torah* — RULINGS-QUEUE item 4, closed as a side effect of promoting it.
// R-0803-202a (2026-08-11): the machzor relabels this unit functionally. Daniel's
// ruling asked for a job-description title ("like taking the Torah out or
// something"), but "Taking Out the Torah" is ALREADY this section's next unit
// (the Thirteen Attributes) and MZ-301 forbids two units of one name in a
// section — hence "Opening the Ark", the function this unit actually performs
// here. INTERPRETIVE CALL, flagged for Daniel. The shared default keeps
// Shacharit's "Ein Kamocha · None Like You" byte-for-byte — WAVE-SH.
#[
#set block(spacing: 5pt)
#set par(spacing: 5pt)
#ein-kamocha(sec: "Torah Service", id: "torah.ein-kamocha@rh-shacharit",
  title: "Ein Kamocha", sub: true, merge: true, no-dash: true)
#vayhi-binsoa(sec: "Torah Service", id: "torah.vayhi-binsoa@rh-shacharit", sub: true)

// =============== §1 · TAKING OUT THE TORAH — Thirteen Attributes ===============
#startprayer("The Thirteen Attributes", "שְׁלֹשׁ עֶשְׂרֵה מִדּוֹת", sec: "Torah Service", id: "torah.taking-out-the-torah@rh-shacharit", sub: true)
// R-0803-202b (2026-08-11): G-3 keep-together. The title was stranding at a page
// foot (baseline folio 158/159): startprayer's header block is sticky, but sticky
// only binds it to the NEXT block — header + rubric could still sit at the foot
// with the stanza overleaf. The whole small unit is one unbreakable block, so the
// title can never part from its body. Text untouched; layout-only — WAVE-SH.
// R-0803-471(14): the wrapper stops being unbreakable. R-0803-202b made this whole unit one
// unbreakable block so the title could not part from its body. At this tree the unit grew past
// what a part-page can hold, so the block moved whole to the next page and the sticky header
// stayed behind — the very defect the wrapper was built to prevent, reappearing through it.
// A breakable wrapper lets startprayer's sticky header bind to the conditional (also sticky),
// which binds to the stanza: the title travels with its first line, and the unit may break
// later if it must.
#block({
conditional([Three times.])
stanza("Adonai, Adonai, El rachum v’chanun, erech apayim v’rav chesed ve’emet, notzer chesed la’alafim, nosei avon vafesha v’chata’a, v’nakeh.",
  "יְיָ, יְיָ, אֵל רַחוּם וְחַנּוּן, אֶרֶךְ אַפַּיִם וְרַב חֶסֶד וֶאֱמֶת, נֹצֵר חֶסֶד לָאֲלָפִים, נֹשֵׂא עָוֹן וָפֶשַׁע וְחַטָּאָה, וְנַקֵּה.")
engn(translates: 1, "HaShem, HaShem, the Eternal, compassionate and gracious, patient, abounding in love and truth, keeping love to the thousandth generation, bearing wrongdoing and rebellion and failure, and granting pardon.",
  [Moses asks to see God’s glory; the answer is not a face but a list of ways of being (Exodus 33–34).])
})
// =============== §1b · B'RICH SH'MEIH — CUT ===============
// R-0803-202c (2026-08-11): B'rich Sh'meih is CUT from this machzor — the whole
// unit (startprayer + five Aramaic stanzas, Zohar Vayakhel 206a, + English +
// teaching note) removed at Daniel's ruling. The text set here had been
// transplanted from the Metsudah machzor's own node (MM-7) and survives in git
// history should it return. NOT in required-units (verified before the cut).
// Assembly surfaces still to move (reported, not touched here): the manifest's
// Torah-Service units row, its captions + spread entries, the sectionopener
// items list in shirei-tshuvah-FULL.typ, and the CAPTIONS.md row — WAVE-SH.

// =============== §1b(ii) · THE PROCESSION — the scroll moves through the room ======
// RH-1CD-2, second half. Sited before the calling-up on Metsudah's order
// ("Berich Shemei" 4–8: Sh'ma → Echad Eloheinu → Gadlu → L'cha Adonai HaGedulah /
// Romemu), so the room is singing while the Torah is carried. (It used to read
// "after B'rich Sh'meih"; that unit is cut by R-0803-202c, 2026-08-11 — the
// procession now follows the Thirteen Attributes directly — WAVE-SH.)
// vnora: TRUE — Metsudah prints קָדוֹשׁ וְנוֹרָא שְׁמוֹ in the text on these days, and the
// Shacharit unit already records the addition as a seasonmark ("Ten Days /
// Hoshana Rabbah: add v'nora"). This volume IS the Ten Days, so the addition
// prints and the seasonmark does not — the RH-1CD-12 class: no book carries a
// conditional that is always true inside it.
#shma-procession-call(sec: "Torah Service", id: "torah.shma-procession-call@rh-shacharit",
  vnora: true, sub: true, merge: true)
#lcha-adonai-hagedulah(sec: "Torah Service", id: "torah.lcha-adonai-hagedulah@rh-shacharit",
  sub: true, no-dash: true)
]   // R3 pagemap: close the Torah-service opening compaction scope

// =============== §1c · CALLED TO THE TORAH ===============
// Deut 4:4 nikud-only from MAM (no ta'amim: this is a liturgical verse, not a
// chanted one — 01_STYLE_GUIDE ta'amim rule). Frame pointing from "Machzor Rosh
// Hashanah Ashkenaz, Reading of the Torah, Berich Shemei 12"; Daat's copy of this
// line is defective and was NOT used.
// MM-9 (Daniel, 2026-07-25): the frame is printed; the calling-up formula is DEFERRED
// and deliberately absent — how a community names the person called up is a
// CRC-practice decision to make with the people who call aliyot, not inside a
// drafting wave. The gabbai calls by name aloud; the page does not script it.
#[
#set block(spacing: 4pt)
#set par(spacing: 4pt)
#startprayer("Called to the Torah", "קְרִיאָה לַתּוֹרָה", sec: "Torah Service", id: "torah.called-to-the-torah@rh-shacharit", newpage: true)

#stanza("V’atem had’vekim ba’Adonai Eloheichem, chayim kulchem hayom.",
  "וְאַתֶּם הַדְּבֵקִים בַּיְיָ אֱלֹהֵיכֶם, חַיִּים כֻּלְּכֶם הַיּוֹם.")
#stanza("V’ya’azor v’yagen v’yoshia l’chol hachosim bo, v’nomar: Amen. Hakol havu godel leloheinu utnu chavod laTorah.",
  "וְיַעֲזֹר וְיָגֵן וְיוֹשִׁיעַ לְכָל הַחוֹסִים בּוֹ, וְנֹאמַר: אָמֵן. הַכֹּל הָבוּ גֹדֶל לֵאלֹהֵינוּ וּתְנוּ כָבוֹד לַתּוֹרָה.", label: "Leader")
// RESOLVED by R-0803-356 (Daniel, 2026-08-16; SUPERSEDES MM-9 -- decided in person).
//   Of the sub-questions this comment listed as "six" and then enumerated as five:
//   (a) the call form and (b) ben/bat/mibeit with both parents are SET by the rubric
//   below. (c) haKohen/haLevi/Yisra'el, (d) the number of aliyot on RH, and
//   (e) Hebrew-vs-English presentation remain open and are untouched by R-356.
#rubric([Each is called up by name.#footnote([#emph[Ya’amod] (he), #emph[ta’amod] (she), or #emph[na la’amod] (any of us) — then #"[name]" #emph[ben] / #emph[bat] / #emph[mibeit] #"[parents’ names]". The third call follows the Conservative movement’s 2022 guidance (CJLS, Orach Chayim 139:3); the third form of #emph[ben] and #emph[bat] follows the Nonbinary Hebrew Project.])])
#eng(translates: 1, "And you, holding fast to the Eternal your God — all of you are alive today.")
// R-0803-13x (MZ-203 class, option B2) CUT by R-0803-190/202d (2026-08-11):
// the weak pagebreak here was stranding a half-blank page (folio 156/157 —
// this unit's content ended a third of the way down the leaf) before the
// blessing before the Torah, to solve a footnote-splitting problem that no
// longer exists at this page's current content balance. The seam merges;
// the footnote entry now sits with its marker without a forced break —
// WAVE-SH.
#engn(translates: 2, "May God help and shield and rescue all who take shelter in God — and let us say: Amen. All of you: give greatness to our God, and give honor to the Torah.",
  [The call is the oldest piece of congregational choreography in the service: before anyone reads, the whole room is told to #emph[give honor to the Torah] — and then a human being is called up by name to receive it. The verse before it (Deuteronomy 4:4) is a small insistence that the people standing here, now, are the living ones the Torah is addressed to. How a community phrases the calling-up — whose names, in whose lineage, and in which language — is one of the truest tells of what that community believes about who Torah belongs to.])
#blessing-before-torah(sec: "Torah Service", id: "torah.blessing-before-the-torah@rh-shacharit",
  teaching-note: false)
]   // R3 pagemap: close the call-up + blessing-before compaction scope
// R-0803-202d (2026-08-11): #blessing-after-torah MOVED from here — it printed
// with the before-blessing, AHEAD of the readings it is said after. It now sits
// below the Day-2 reading apparatus, before Mi Shebeirach, per the ruled order
// (readings → blessing after → Mi Shebeirach → haftarah) — WAVE-SH.

// ======================= §2 · TORAH READING — day-forked =======================
// --- DAY 1 (@rh1): Genesis 21 — the birth of Isaac; Hagar and Ishmael ---
// Full chanted Hebrew, ta'amim intact — Sefaria "Miqra according to the Masorah",
// fetched 2026-07-11 (Divine Name NOT converted). Gen 21:1–34.
#startprayer("Torah Reading · Genesis 21", "בְּרֵאשִׁית כא", sec: "Torah Service", unit: "Torah Reading · Day 1", id: "torah.torah-reading-day-1@rh1", newpage: true)
#rubric([Day 1 — Genesis 21, chanted from the scroll.#footnote[Isaac is born and named "laughter"; Sarah has
  Hagar and Ishmael sent into the wilderness of Beersheba; the water runs out, and God hears
  #emph[the cry of the boy] — #emph[ba'asher hu sham], "where he is." God is with the boy, and he grows.]])
// R-0803-194 (2026-08-11): the pivotal-verse excerpt MOVED verbatim to
// reading-translations-public.typ; the licensed edition prints the FULL RJPS
// translation here instead, via the generated selector (see
// select-reading-translations.sh) — WAVE-SH.
#readingcols(gen21-en-rows, gen21-he-rows, gen21-en)

// --- DAY 2 (@rh2): Genesis 22 — the Akedah ---
#startprayer("The Akedah", "עֲקֵדַת יִצְחָק", sec: "Torah Service", unit: "Torah Reading · Day 2", id: "torah.torah-reading-day-2@rh2", newpage: true)
#rubric([Day 2 — Genesis 22, chanted from the scroll.#footnote[The hardest story of the year, read on purpose.]])
// Full chanted Hebrew, ta'amim intact, verbatim from sources/7-03 (Divine Name NOT
// converted). Full Gen 22:1–24 — all traditional readings (Daniel, 2026-07-11).
// R-0803-194 (2026-08-11): the three pivotal-verse #eng blocks + closing engn
// MOVED verbatim to reading-translations-public.typ; full RJPS translation in
// the licensed edition, via the selector. The Akedah teaching apparatus below
// ("Three readings of the story") is NOT an excerpt and stays — WAVE-SH.
#readingcols(gen22-en-rows, gen22-he-rows, gen22-en,
  notes: ("3": [The Talmud makes the link explicit: “Why does one sound a ram’s horn? Sound
    a ram’s horn before Me, so that I will remember for you the binding of Isaac — and I
    will ascribe it to you as if you had bound yourselves before Me” (_Rosh Hashanah_ 16a).
    The _Zichronot_ blessing asks it again in prose: let the binding be remembered today,
    for Isaac’s descendants, with mercy. The animal is the argument.]),
  henotes: ("3": [“Your son, your only son” is a problem the text makes for itself: Abraham
    has two sons, and Ishmael is the elder. The midrash stages it as a negotiation. Abraham
    asks which son; God says “your only one”; Abraham answers that each is the only son of
    his own mother; God says “whom you love”; Abraham says he loves both — and only then is
    Isaac named (_Pirkei d’Rabbi Eliezer_ 31). The narrowing is the cruelty, and Abraham is
    made to resist it clause by clause.]))
#rubric([Three readings of the story, as questions, not answers:])

// R-0803-202d (2026-08-11): the after-blessing, MOVED here from beside the
// before-blessing (it had stood ahead of the readings it closes). Like the
// haftarah blessings below, it prints once, after whichever day's reading was
// chanted — readings → blessing after → Mi Shebeirach, per the ruled order —
// WAVE-SH.
#blessing-after-torah(sec: "Torah Service", id: "torah.blessing-after-the-torah@rh-shacharit")

// Mi Shebeirach — Healing (RH-CMP-COV-002, ruled IN by RH-CMP-COV-1). Until now the
// machzor was the one volume in the family with no way to pray for the sick — on the
// days of the year with the largest and most pastorally loaded attendance. Sited at
// the traditional slot, after the readings and before hagbahah, which is also exactly
// where the Shacharit volume sites it. Text is the CLASSICAL PUBLIC-DOMAIN formula
// from the shared module — never the licensed Friedman/Setel setting, which
// RH-CMP-COV-002 excludes explicitly and which is not in this repository.
// HANDOFF-CODE-LAYOUT §1 census item 9 (2026-08-20) — THE newpage CONFIG FIX. This
// call hardcoded `newpage: true`, and the paragraph that used to stand here explained
// why: the engn-near note is an unbreakable block that orphaned above V'zot HaTorah
// without a fresh page. That reasoning was measured on a much earlier tree, and on
// this one the flag is harmless only because the preceding page happens to be full —
// which is not a property anything holds. The plan's Torah row takes it out; the
// note's behaviour is what the measurement watches, and any orphan it re-creates is
// named rather than hidden behind a flag. LAYOUT ONLY: this is the licensed
// neighbourhood (the mi-shebeirach texts are the licensed set) and not one
// character of text is touched.
#mi-shebeirach-healing(en: "Mi Shebeirach",
  sec: "Torah Service", id: "torah.mi-shebeirach-healing@rh-shacharit")

// R-0803-202e (2026-08-11): the traditional Ashkenaz Mi Shebeirach for the sick,
// ADDED after the classical formula as a submark-style sub-unit INSIDE the Mi
// Shebeirach unit (no new manifest unit, no new rail row; the eyebrow label on
// the first stanza is the sub-heading). Gender-inclusive call line
// (hacholim/hacholot). ⚠ COMPOSED SACRED TEXT — this is a fresh setting of the
// public-domain traditional formula (NOT the licensed Friedman/Setel setting;
// nothing here is in the licensed lane): translit follows the ruled wording,
// Hebrew composed against the standard Ashkenaz text with pointing matched to
// this book's own copies (ba'agala uvizman kariv = the Kaddish's בַּעֲגָלָא וּבִזְמַן
// קָרִיב, kaddish-shalem.typ:27). FLAG FOR DANIEL'S REVIEW.
// R-0803-266 (Daniel, 2026-08-14) retires both ⚠ CHECK comments that stood here.
// The reconciliation went BOTH ways on a fresh Sefaria witness: this locus keeps its
// Hebrew (מְהֵרָה, no bet) and takes the house transliteration pair y'varech / virape;
// the two shared healing files move the other way, בִּמְהֵרָה → מְהֵרָה with m'heira
// beside it. The Hebrew pointing here was carried by that same witness.
// Book §7-97 / P2-MT-MZ-505 (ACCEPTED): six mothers here too. The Amidah of this volume
// names six imahot in the Hebrew at every instance and the G’vurot footnote argues for six
// by name; "the traditional formula" named four, in the one prayer the room says over its
// own sick. Bilha and Zilpa are sliced from shared/mi-shebeirach-placeholder.typ, the
// book’s own six-mother printing, and Le’a’s vav moves to Zilpa.
#keeptail[
#stanza(label: "The traditional Mi Shebeirach", "Mi shebeirach imoteinu Sara, Rivka, Rachel, Le’a, Bilha v’Zilpa, va’avoteinu Avraham, Yitzchak v’Ya’akov, hu y’varech virape et hacholim/hacholot […].",
  "מִי שֶׁבֵּרַךְ אִמּוֹתֵינוּ שָׂרָה, רִבְקָה, רָחֵל, לֵאָה, בִּלְהָה וְזִלְפָּה, וַאֲבוֹתֵינוּ אַבְרָהָם, יִצְחָק וְיַעֲקֹב, הוּא יְבָרֵךְ וִירַפֵּא אֶת הַחוֹלִים/הַחוֹלוֹת […].")
#stanza("HaKadosh Baruch Hu yimalei rachamim aleihem, l’hachalimam ul’rap’otam ul’hachazikam, v’yishlach lahem m’heira r’fuah sh’leima, r’fuat hanefesh ur’fuat haguf, hashta ba’agala uvizman kariv. V’nomar: Amen.",
  "הַקָּדוֹשׁ בָּרוּךְ הוּא יִמָּלֵא רַחֲמִים עֲלֵיהֶם, לְהַחֲלִימָם וּלְרַפְּאוֹתָם וּלְהַחֲזִיקָם, וְיִשְׁלַח לָהֶם מְהֵרָה רְפוּאָה שְׁלֵמָה, רְפוּאַת הַנֶּפֶשׁ וּרְפוּאַת הַגּוּף, הַשְׁתָּא בַּעֲגָלָא וּבִזְמַן קָרִיב. וְנֹאמַר: אָמֵן.")
#eng(translates: (3, 4), "May the One who blessed our mothers Sarah, Rebecca, Rachel, Leah, Bilhah, and Zilpah, and our fathers Abraham, Isaac, and Jacob, bless and heal those who are ill […]. May the Holy One of blessing be filled with compassion for them — to restore them, to heal them, to strengthen them — and send them, swiftly, a complete healing, healing of the spirit and healing of the body, now, speedily, and soon. And let us say: Amen.")
]

// Hagbahah comes after the reading and before the haftarah — where the Shacharit
// volume also sites it (MM-6: unit granularity matches Shacharit exactly).
#pagebreak(weak: true)
#vzot-hatorah(sec: "Torah Service", id: "torah.vzot-hatorah@rh-shacharit",
  title: "Hagbah", no-dash: true, gold: false)

// ========================= §3 · HAFTARAH — day-forked =========================
// --- DAY 1 (@rh1): I Samuel 1 — Hannah ---
// Full chanted Hebrew, ta'amim intact — Sefaria "Miqra according to the Masorah",
// fetched 2026-07-11 (Divine Name NOT converted). I Sam 1:1–2:10.
// Said once, before whichever haftarah is chanted — so it sits above the day-fork.
// (The blessings AFTER come below, after both forks.) The rubric that stood here
// promised "haMelech al kol ha'aretz" with the definite article; every attested
// witness — and this book's own three other copies of the seal — read מֶלֶךְ
// without it, and the seal now prints in full below rather than being described.
#blessing-before-haftarah(sec: "Torah Service", id: "torah.blessing-before-the-haftarah@rh-shacharit",
  close-note: false)
#startprayer("Haftarah, Day 1 · Hannah", "חַנָּה", sec: "Torah Service", unit: "Haftarah · Day 1", id: "torah.haftarah-day-1@rh1", newpage: true)
#rubric([Day 1 — I Samuel 1:1–2:10, chanted.])
#readingcols(sam1-en-rows, sam1-he-rows, () => none,
  notes: ("3": [Rav Hamnuna counted how many laws of prayer come out of a single verse
    about Hannah: because she _spoke in her heart_, prayer requires intention; because
    _her lips moved_, the words must be formed and not only thought; because _her voice was
    not heard_, the _Amidah_ is said silently; and because Eli took her for drunk, one who
    is drunk may not pray (Berakhot 31a). The standing prayer said three times a day is
    built on the posture of a woman nobody in the story understood.]))
#if LPMODE { rubric([And Hannah prayed — her song (I Samuel 2):]) } else { block(breakable: false, sticky: true, rubric([And Hannah prayed — her song (I Samuel 2):])) }
#readingcols(sam1-song-en-rows, sam1-song-he-rows, sam1-en)
// R-0803-194 (2026-08-11): excerpt MOVED verbatim to
// reading-translations-public.typ; full RJPS translation in the licensed
// edition, via the selector — WAVE-SH.

// --- DAY 2 (@rh2): Jeremiah 31 — Rachel weeping ---
#startprayer("Haftarah, Day 2", "קוֹל בְּרָמָה", sec: "Torah Service", unit: "Haftarah · Day 2", id: "torah.haftarah-day-2@rh2", newpage: true)
// Full chanted haftarah, ta'amim intact, verbatim from sources/7-04 (Divine Name
// NOT converted). Span is Jeremiah 31:2–20 per RH-TOR-1 (2026-07-16): standard
// Ashkenaz, v. 31:1 trimmed. Verse numbering follows the Hebrew, so it opens at 2.
#rubric([Day 2 — Jeremiah 31:2–20, chanted.])
// R-0803-194 (2026-08-11): the two #eng blocks + closing engn MOVED verbatim
// to reading-translations-public.typ; full RJPS translation in the licensed
// edition, via the selector — WAVE-SH.
#readingcols(jer31-en-rows, jer31-he-rows, jer31-en)

// The blessings after the haftarah are said once, after whichever haftarah was
// chanted — hence here, below both day-forks, with the Rosh Hashanah seal.
#[
#set block(spacing: 8pt)
#set par(spacing: 8pt)
#blessings-after-haftarah(sec: "Torah Service", id: "torah.blessings-after-the-haftarah@rh-shacharit", seal: "rh", newpage: true, tail-note-only: true)
]

// ======================= §4 · RETURNING THE TORAH =======================
// Y'halelu and Eitz Chayim are their own rail units here, as they are in the
// Shacharit volume (MM-6) — the single "Returning the Torah" unit that stood
// here is retired, and its caption with it.
#yhalelu(sec: "Torah Service", id: "torah.yhalelu@rh-shacharit", movement: "Putting the Torah Away")
// R-0803-202f (2026-08-11): keep-title — the Eitz Chayim title was stranding
// after Y'halelu at a page foot (old folios 173/174, G-3 class); the shared
// unit now fuses title-side lead content behind this default-preserving
// param — WAVE-SH.
#[
#set block(spacing: 4pt)
#set par(spacing: 4pt)
#eitz-chayim(sec: "Torah Service", id: "torah.eitz-chayim@rh-shacharit", keep-title: true, sub: true,
  heading-he: "עֵץ חַיִּים", merge-lead: true, bold-run: true, gold-seal: true,
  split: true, split-id: "torah.uvnucho-yomar@rh-shacharit",   // ROUND-13 B2
  note-tail: [On these days the last line is not a coda. #emph[Hashiveinu] — "turn us back" — is the season’s own verb; the ark closes on the word the whole ten days are named for.])
]

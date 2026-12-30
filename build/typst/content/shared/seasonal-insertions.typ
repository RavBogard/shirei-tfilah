#import "../../book.typ": *
#let nm() = if ss-edition.get().at("divine-caps", default: false) { "Name" } else { "name" }


// ============================================================
// 1 · YA’ALEH V’YAVO  (Rosh Chodesh & festivals)
// Source: Siddur Ashkenaz, adapted — zichron mashiach ben David not printed (logged, DECISIONS-LOG 2026-07-08)
// ============================================================
// Parameterized Wave B (Wave-A promotion pattern): code-mode body,
// self-called at defaults below — the evening include is byte-identical.
#let rise-and-come(sec: "Additions", id: "seasonal.rise-and-come@shabbat-maariv", under: false, intro: none, tail: none, day-table: false,
  avodah-days-only: false,
  chol-hamoed-note: false,
  petitions: "Remember us this day, Eternal our God, for goodness; count us on it for blessing; save us on it for life.",
  turn: false) = {
let _inst = () => {
conditional([On Rosh Chodesh and on festivals, add this to the Amidah:], rule: not under)
}
if not under { _inst() }
startprayer("Ya’aleh V’yavo", "יַעֲלֶה וְיָבֹא", sec: sec, id: id)
if intro != none { backintro(intro) } else if under { _inst() }
stanza("Eloheinu ve’lohei imoteinu va’avoteinu, ya’aleh v’yavo v’yagi’a v’yera’eh v’yeratzeh v’yishama v’yipaked v’yizacher zichroneinu ufikdoneinu, v’zichron imoteinu va’avoteinu, v’zichron Yerushalayim ir kodshecha, v’zichron kol am’cha beit Yisra’el l’fanecha,",
  "אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, יַעֲלֶה וְיָבֹא וְיַגִּיעַ וְיֵרָאֶה וְיֵרָצֶה וְיִשָּׁמַע וְיִפָּקֵד וְיִזָּכֵר זִכְרוֹנֵנוּ וּפִקְדוֹנֵנוּ, וְזִכְרוֹן אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, וְזִכְרוֹן יְרוּשָׁלַיִם עִיר קָדְשֶׁךָ, וְזִכְרוֹן כָּל עַמְּךָ בֵּית יִשְׂרָאֵל לְפָנֶיךָ,")
stanza("lifleita l’tova l’chein ulchesed ulrachamim, l’chayim ulshalom b’yom",
  "לִפְלֵיטָה לְטוֹבָה לְחֵן וּלְחֶסֶד וּלְרַחֲמִים, לְחַיִּים וּלְשָׁלוֹם בְּיוֹם")
let _days = (
  (when: "On Rosh Chodesh", tr: "Rosh haChodesh hazeh", he: "רֹאשׁ הַחֹדֶשׁ הַזֶּה",
    en: "the New Moon", avodah: true),
  (when: "On Pesach", tr: "Chag haMatzot hazeh", he: "חַג הַמַּצּוֹת הַזֶּה",
    en: "the Festival of Matzot", avodah: true),
  (when: "On Shavuot", tr: "Chag haShavu’ot hazeh", he: "חַג הַשָּׁבוּעוֹת הַזֶּה",
    en: "the Festival of Shavuot", avodah: false),
  (when: "On Sukkot", tr: "Chag haSukot hazeh", he: "חַג הַסֻּכּוֹת הַזֶּה",
    en: "the Festival of Sukkot", avodah: true),
  (when: "On Sh’mini Atzeret and Simchat Torah", tr: "haSh’mini Chag ha’Atzeret hazeh", he: "הַשְּׁמִינִי חַג הָעֲצֶרֶת הַזֶּה",
    en: "this eighth day, the Festival of Atzeret", avodah: false),
)
let _choices = if avodah-days-only { _days.filter(d => d.avodah) } else { _days }
let _day-text(field) = _choices.map(d => d.at(field)).join(" / ") + "."
let _DAY-TR = _day-text("tr")
let _DAY-HE = _day-text("he")
if not day-table {
stanza(_DAY-TR, _DAY-HE, label: "name the day", cond: true)
} else {
  feed-mark((type:"stanza", tr:_DAY-TR, he:_DAY-HE, label:"name the day", gold:false, sung:false))
  if LPMODE { block(width: 100%, inset: (left: 10pt), stroke: (left: 2pt + INK), {
    for d in _choices { block(breakable: false, width: 100%, below: 16pt, {
      text(size: 17pt, weight: "bold")[#d.when]
      lp-stream(hb(d.he), text(size: TRSIZE, fill: TRINK)[#d.tr])
    }) }
  }) } else {
  block(breakable: false, width: 100%, above: 10pt, below: 10pt, inset: (left: 10pt, top: 1pt, bottom: 1pt),
    stroke: (left: 1.2pt + GOLD), {
    grid(columns: (74pt, 1fr, auto), column-gutter: 8pt, row-gutter: 7pt, align: (left + horizon, left + horizon, right + horizon),
      .._choices.map(d => (
        text(size: 9pt, fill: MUT)[#d.when],
        text(size: TRSIZE, style: TRSTYLE, fill: TRINK)[#d.tr],
        hb(d.he, size: 13.5pt),
      )).flatten())
  }) }
}
let _Z = () => {
stanza("Zochreinu Adonai Eloheinu bo l’tova, ufokdeinu vo livracha, v’hoshi’einu vo l’chayim. Uvidvar y’shu’a v’rachamim chus v’choneinu, v’rachem aleinu v’hoshi’einu, ki eilecha eineinu, ki El melech chanun v’rachum ata.",
  "זָכְרֵנוּ יְיָ אֱלֹהֵינוּ בּוֹ לְטוֹבָה, וּפָקְדֵנוּ בוֹ לִבְרָכָה, וְהוֹשִׁיעֵנוּ בוֹ לְחַיִּים. וּבִדְבַר יְשׁוּעָה וְרַחֲמִים חוּס וְחָנֵּנוּ, וְרַחֵם עָלֵינוּ וְהוֹשִׁיעֵנוּ, כִּי אֵלֶיךָ עֵינֵינוּ, כִּי אֵל מֶלֶךְ חַנּוּן וְרַחוּם אָתָּה.")
}
let _E1 = () => {
eng(translates: (1, 3), "Our God and God of our ancestors, may the memory of us rise and come and reach You; be seen, accepted, and heard; be counted and remembered: the memory of us and of our ancestors, the memory of Yerushalayim Your holy city, and the memory of all Your people the house of Israel, for deliverance and goodness, for grace, kindness, and compassion, for life and for peace, on this day of " + _day-text("en"))
}
let _E2 = () => {
engn(translates: 4, petitions + " With a word of rescue and mercy, spare us and be gracious to us; have compassion on us and save us, for our eyes are turned to You. You are God, gracious and compassionate.",
  if chol-hamoed-note [#emph[Ya’aleh V’yavo], “rise and come,” is added to the Avodah blessing on Rosh Chodesh, the new month, and on the intermediate days of Pesach and Sukkot. It asks, in eight verbs, to be remembered on the day.] else [#emph[Ya’aleh V’yavo], “rise and come,” is added to the Avodah blessing on Rosh Chodesh, the new month, and on festivals. It asks, in eight verbs, to be remembered on the day.])
}
if turn { v(1fr); _E1(); v(1fr); pagebreak(weak: true); _Z(); _E2() } else { _Z(); _E1(); _E2() }
if tail != none { tail() }
}
#fit(1.0, gap: 11pt, rise-and-come(under: true, day-table: true, avodah-days-only: true, turn: true,
  petitions: "Remember us today for good, Eternal our God. Bless us today. Grant us life today.",
  chol-hamoed-note: true,
  intro: [On Rosh Chodesh and on the intermediate days of Pesach and Sukkot, in the Avodah blessing (from p. #folio-of("amidah.avodah@shabbat-maariv")). It is printed here with the rest of the blessing.],
  tail: () => {
  stanza("El karov l’chol kor’av, p’neh el avadecha v’choneinu. Sh’foch ruchacha aleinu, v’techezena eineinu b’shuvcha l’Tziyon b’rachamim.",
    "אֵל קָרוֹב לְכָל קֹרְאָיו, פְּנֵה אֶל עֲבָדֶיךָ וְחָנֵּנוּ. שְׁפֹךְ רוּחֲךָ עָלֵינוּ, וְתֶחֱזֶינָה עֵינֵינוּ בְּשׁוּבְךָ לְצִיּוֹן בְּרַחֲמִים.")
  chatimah("Baruch ata Adonai, hamachazir sh’chinato l’Tziyon.",
    "בָּרוּךְ אַתָּה יְיָ, הַמַּחֲזִיר שְׁכִינָתוֹ לְצִיּוֹן.")
  eng(translates: (5, 6), "God near to all who call, turn to those who serve You, and be gracious to us. Pour out Your spirit upon us. May our eyes behold Your loving return to Zion. Blessed are You, Eternal One, who returns Your Presence to Zion.")
  backreturn([Return to the Amidah at Modim, p. #folio-of("amidah.modim@shabbat-maariv").])
}))

// ============================================================
// 2 · AL HANISIM — HANUKKAH
// Source: Siddur Ashkenaz, Weekday, Shacharit, Amidah, Thanksgiving 7 (Metsudah, 1981)
// ============================================================
// Parameterized Wave B (Wave-A promotion pattern): code-mode body,
// self-called at defaults below — the evening include is byte-identical.
#let for-the-miracles(sec: "Additions", id: "seasonal.for-the-miracles@shabbat-maariv", purim: true, under: false, intro: none, tail: none) = {
let _inst = () => {
conditional([On Hanukkah, add this to the Modim blessing:], rule: not under)
}
if not under { _inst() }
startprayer("Al HaNisim", "עַל הַנִּסִּים", sec: sec, id: id)
if intro != none { backintro(intro) } else if under { _inst() }
stanza("Al hanisim v’al hapurkan v’al hag’vurot v’al hat’shu’ot v’al hamilchamot she’asita l’imoteinu va’avoteinu bayamim hahem baz’man hazeh.",
  "עַל הַנִּסִּים וְעַל הַפֻּרְקָן וְעַל הַגְּבוּרוֹת וְעַל הַתְּשׁוּעוֹת וְעַל הַמִּלְחָמוֹת שֶׁעָשִׂיתָ לְאִמּוֹתֵינוּ וַאֲבוֹתֵינוּ בַּיָּמִים הָהֵם בַּזְּמַן הַזֶּה.", label: if purim { "opening, said also on Purim" } else { none }, cond: purim)
stanza("Bimei Matityahu ben Yochanan Kohen Gadol Chashmona’i uvanav, k’she’am’da malchut Yavan har’sha’a al am’cha Yisra’el l’hashkicham toratecha, ulha’aviram mechukei r’tzonecha,",
  "בִּימֵי מַתִּתְיָהוּ בֶּן יוֹחָנָן כֹּהֵן גָּדוֹל חַשְׁמוֹנָאִי וּבָנָיו, כְּשֶׁעָמְדָה מַלְכוּת יָוָן הָרְשָׁעָה עַל עַמְּךָ יִשְׂרָאֵל לְהַשְׁכִּיחָם תּוֹרָתֶךָ, וּלְהַעֲבִירָם מֵחֻקֵּי רְצוֹנֶךָ,")
stanza("v’ata b’rachamecha harabim amadta lahem b’et tzaratam, ravta et rivam, danta et dinam, nakamta et nikmatam, masarta giborim b’yad chalashim, v’rabim b’yad m’atim, ut’me’im b’yad t’horim, ur’sha’im b’yad tzadikim, v’zeidim b’yad os’kei toratecha.",
  "וְאַתָּה בְּרַחֲמֶיךָ הָרַבִּים עָמַדְתָּ לָהֶם בְּעֵת צָרָתָם, רַבְתָּ אֶת רִיבָם, דַּנְתָּ אֶת דִּינָם, נָקַמְתָּ אֶת נִקְמָתָם, מָסַרְתָּ גִבּוֹרִים בְּיַד חַלָּשִׁים, וְרַבִּים בְּיַד מְעַטִּים, וּטְמֵאִים בְּיַד טְהוֹרִים, וּרְשָׁעִים בְּיַד צַדִּיקִים, וְזֵדִים בְּיַד עוֹסְקֵי תוֹרָתֶךָ.")
stanza("Ulcha asita shem gadol v’kadosh b’olamecha, ul’am’cha Yisra’el asita t’shu’a g’dola ufurkan k’hayom hazeh. V’achar ken ba’u vanecha lidvir beitecha, ufinu et heichalecha, v’tiharu et mikdashecha, v’hidliku nerot b’chatzrot kodshecha, v’kav’u sh’monat y’mei Chanuka eilu, l’hodot ulhalel l’shimcha hagadol.",
  "וּלְךָ עָשִׂיתָ שֵׁם גָּדוֹל וְקָדוֹשׁ בְּעוֹלָמֶךָ, וּלְעַמְּךָ יִשְׂרָאֵל עָשִׂיתָ תְּשׁוּעָה גְדוֹלָה וּפֻרְקָן כְּהַיּוֹם הַזֶּה. וְאַחַר כֵּן בָּאוּ בָנֶיךָ לִדְבִיר בֵּיתֶךָ, וּפִנּוּ אֶת הֵיכָלֶךָ, וְטִהֲרוּ אֶת מִקְדָּשֶׁךָ, וְהִדְלִיקוּ נֵרוֹת בְּחַצְרוֹת קָדְשֶׁךָ, וְקָבְעוּ שְׁמוֹנַת יְמֵי חֲנֻכָּה אֵלּוּ, לְהוֹדוֹת וּלְהַלֵּל לְשִׁמְךָ הַגָּדוֹל.")
engbreak()
eng(translates: 1, "For the miracles and the rescue, for the mighty acts, the deliverances, and the wars that You waged for our ancestors in those days, at this season:")
eng(translates: (2, 3), "In the days of Mattathias son of Johanan, the Hasmonean High Priest, and his sons, when the wicked kingdom of Greece rose against Your people Israel to make them forget Your Torah and turn them from the laws of Your will: You in Your great mercy stood by them in their time of trouble. You took up their cause, judged their claim, and answered their wrong; You gave the strong into the hands of the weak, the many into the hands of the few, the impure into the hands of the pure, the guilty into the hands of the innocent, and the arrogant into the hands of those who kept Your Torah.")
context engn(translates: 4, "For Yourself You made a great and holy " + nm() + " in Your world, and for Your people Israel You worked a great deliverance and rescue, as on this very day. Afterward Your children came into Your sanctuary, cleared Your Temple, purified Your holy place, and kindled lights in Your sacred courts, and they set these eight days of Hanukkah to give thanks and praise to Your great " + nm() + ".",
  [#emph[Al HaNisim] is added to Modim on Hanukkah. It gives thanks for the rescue itself, “the many into the hands of the few,” and does not mention the jar of oil, a story found in the Talmud (Shabbat 21b).])
if tail != none { tail() }
}
#pagebreak(weak: true)
#fit(0.85, for-the-miracles(purim: false, under: true,
  intro: [On Hanukkah, in the Modim blessing (from p. #folio-of("amidah.modim@shabbat-maariv")). It is printed here with the rest of the blessing.],
  tail: () => {
  stanza("V’al kulam yitbarach v’yitromam shimcha malkeinu tamid l’olam va’ed. V’chol hachayim yoducha sela, vihal’lu et shimcha be’emet, ha’El y’shu’ateinu v’ezrateinu sela.",
    "וְעַל כֻּלָּם יִתְבָּרַךְ וְיִתְרוֹמַם שִׁמְךָ מַלְכֵּנוּ תָּמִיד לְעוֹלָם וָעֶד. וְכֹל הַחַיִּים יוֹדוּךָ סֶלָה, וִיהַלְלוּ אֶת שִׁמְךָ בֶּאֱמֶת, הָאֵל יְשׁוּעָתֵנוּ וְעֶזְרָתֵנוּ סֶלָה.")
  chatimah("°Baruch ata Adonai, hatov shimcha ulcha na’eh l’hodot.",
    "בָּרוּךְ אַתָּה יְיָ, הַטּוֹב שִׁמְךָ וּלְךָ נָאֶה לְהוֹדוֹת.")
  eng(translates: (5, 6), "For all these things may Your Name, our Sovereign, be blessed and raised up, always and forever. Let all that lives give thanks to You, and praise Your Name in truth, God of our rescue and our help. °Blessed are You, Eternal One, whose Name is Goodness, and to whom thanks are due.")
  backreturn([Return to the Amidah at Shalom Rav, p. #folio-of("amidah.shalom-rav@shabbat-maariv").])
}))


// ============================================================
// 4 · THE TEN DAYS OF REPENTANCE (Aseret Y’mei Teshuvah)
// Sources: Siddur Ashkenaz, Shabbat Maariv Amidah — Patriarchs 3, Divine Might 4,
//   Thanksgiving 6, Peace 2 (Metsudah, 1981)
// ============================================================
// Parameterized Wave B (Wave-A promotion pattern): code-mode body,
// self-called at defaults below — the evening include is byte-identical.
#let remember-us-for-life(sec: "Additions", id: "seasonal.remember-us-for-life@shabbat-maariv", weekday: true, under: false) = {
let _inst = () => {
conditional([From Rosh Hashanah through Yom Kippur, add these four lines to the Amidah, each where it is marked.], rule: not under)
}
if not under { _inst() }
startprayer("Remember Us for Life", "זָכְרֵנוּ לְחַיִּים", sec: sec, id: id)
if under { _inst() }

conditional([Add to the first blessing, Imahot v’Avot, after #h(3.5pt)“…for the sake of Your #h(3.5pt)#context nm()”:], rule: not under)
stanza("Zochreinu l’chayim, melech chafetz bachayim, v’chotveinu b’sefer hachayim, l’ma’ancha Elohim chayim.",
  "זָכְרֵנוּ לְחַיִּים, מֶלֶךְ חָפֵץ בַּחַיִּים, וְכָתְבֵנוּ בְּסֵפֶר הַחַיִּים, לְמַעַנְךָ אֱלֹהִים חַיִּים.")
eng(translates: 1, "Remember us for life, You who delight in life, and write us in the Book of Life, for Your own sake, Source of life.")

conditional([Add to the second blessing, G’vurot, after #h(3.5pt)“…and make rescue blossom?”:], rule: not under)
stanza("Mi chamocha av harachamim, zocher y’tzurav l’chayim b’rachamim.",
  "מִי כָמוֹךָ אַב הָרַחֲמִים, זוֹכֵר יְצוּרָיו לְחַיִּים בְּרַחֲמִים.")
eng(translates: 2, "Who is like You, Source of mercy, who in compassion remembers Your creatures for life?")

conditional([Add to the Modim blessing, after #h(3.5pt)“…always and forever”:], rule: not under)
stanza("Uch’tov l’chayim tovim kol b’nei v’ritecha.",
  "וּכְתוֹב לְחַיִּים טוֹבִים כָּל בְּנֵי בְרִיתֶךָ.")
eng(translates: 3, "And write down for a good life all the children of Your covenant.")

xref-anchor("ten-days-bsefer")
conditional([Add to the final blessing, Shalom, just before its closing line:], rule: not under)
stanza("B’sefer chayim, b’racha v’shalom, ufarnasa tova, nizacher v’nikatev l’fanecha, anachnu v’chol am’cha beit Yisra’el, l’chayim tovim ulshalom.",
  "בְּסֵפֶר חַיִּים, בְּרָכָה וְשָׁלוֹם, וּפַרְנָסָה טוֹבָה, נִזָּכֵר וְנִכָּתֵב לְפָנֶיךָ, אֲנַחְנוּ וְכָל עַמְּךָ בֵּית יִשְׂרָאֵל, לְחַיִּים טוֹבִים וּלְשָׁלוֹם.")
eng(translates: 4, "In the Book of Life, for blessing, for peace, and for a good living, may we be remembered and written before You: we and all Your people Israel, for a good life and for peace.")

conditional([In the third blessing, say this closing line instead of ha’El hakadosh:], rule: not under)
xref-anchor("ten-days-hamelech")
chatimah("Baruch ata Adonai, haMelech hakadosh.",
  "בָּרוּךְ אַתָּה יְיָ, הַמֶּלֶךְ הַקָּדוֹשׁ.", label: "the Holy Sovereign")
engn(translates: 5, "Blessed are You, Eternal One, the holy Sovereign.",
  [These lines are added in the ten days from Rosh Hashanah through Yom Kippur, when tradition pictures the Book of Life as open (Rosh Hashanah 16b). Each asks to be remembered or written for life. In the same days the blessing’s closing line, #emph[ha’El hakadosh], “the holy God,” becomes #emph[haMelech hakadosh], “the holy Sovereign.”])
// R-0803-448(4) (Daniel, 2026-08-17): F-17, the worst blend in the three books, restructured.
// One rubric() carried an instruction, a transliteration, an English gloss, live Hebrew and a
// 60-word footnote, all in 10pt centred italic. It is now three devices, each in its own
// register: the conditional above (V3), the seal itself set as liturgy like every other seal
// on this folio, and the footnote reattached to the seal it is about — which is the
// haMelech hakadosh seal two lines up, not this instruction. Casing follows R-0803-445.
if weekday {
conditional([In the weekday Amidah only, the blessing for justice seals:])
chatimah("haMelech hamishpat", "הַמֶּלֶךְ הַמִּשְׁפָּט")
eng(translates: 6, "the Sovereign of justice")
}

conditional([In every Kaddish, say l’eila ul’eila mikol in place of l’eila min kol:], rule: not under)
xref-anchor("ten-days-leila")
stanza("…l’eila ul’eila mikol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma…",
  "…לְעֵלָּא וּלְעֵלָּא מִכָּל בִּרְכָתָא וְשִׁירָתָא, תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא…")
engn(translates: if weekday { 7 } else { 6 }, "…far, far beyond any blessing or song, any praise or consolation that can be spoken in the world…",
  [Elul, the month before Rosh Hashanah, does not take this change.])
}
// ============================================================
#let remember-us-complete(sec: "Additions", id: "seasonal.remember-us-for-life@shabbat-maariv") = {
startprayer("Remember Us for Life", "זָכְרֵנוּ לְחַיִּים", sec: sec, id: id)
backintro([From Rosh Hashanah through Yom Kippur, four lines are added to the Amidah. Each is printed here with the rest of its blessing.])
xref-anchor("ten-days-avot")
xref-anchor("ten-days-gvurot")
fit(0.84, {
keeptail({
backhead([First blessing · Imahot v’Avot], folio-of("amidah.avot-vimahot@shabbat-maariv"))
stanza("Zochreinu l’chayim, melech chafetz bachayim, v’chotveinu b’sefer hachayim, l’ma’ancha Elohim chayim.",
  "זָכְרֵנוּ לְחַיִּים, מֶלֶךְ חָפֵץ בַּחַיִּים, וְכָתְבֵנוּ בְּסֵפֶר הַחַיִּים, לְמַעַנְךָ אֱלֹהִים חַיִּים.")
engn(translates: 1, "Remember us for life, You who delight in life, and write us in the Book of Life, for Your own sake, Source of life.",
  [These lines are added in the ten days from Rosh Hashanah through Yom Kippur, when tradition pictures the Book of Life as open (Rosh Hashanah 16b). Each asks to be remembered or written for life.])
stanza("Melech ozer umoshi’a umagen.",
  "מֶלֶךְ עוֹזֵר וּמוֹשִׁיעַ וּמָגֵן.")
chatimah("°Baruch ata Adonai, ezrat Sara umagen Avraham.",
  "בָּרוּךְ אַתָּה יְיָ, עֶזְרַת שָׂרָה וּמָגֵן אַבְרָהָם.")
eng(translates: (2, 3), "You are our help, our rescue, our shield. °Blessed are You, Eternal One, help of Sarah and shield of Abraham.")
backreturn([Return to the Amidah at G’vurot, p. #folio-of("amidah.gvurot@shabbat-maariv").])
})
backrule()
keeptail({
backhead([Second blessing · G’vurot], folio-of("amidah.gvurot@shabbat-maariv"))
stanza("Mi chamocha av harachamim, zocher y’tzurav l’chayim b’rachamim.",
  "מִי כָמוֹךָ אַב הָרַחֲמִים, זוֹכֵר יְצוּרָיו לְחַיִּים בְּרַחֲמִים.")
eng(translates: 4, "Who is like You, Source of mercy, who in compassion remembers Your creatures for life?")
stanza("V’ne’eman ata l’hachayot hakol/meitim.",
  "וְנֶאֱמָן אַתָּה לְהַחֲיוֹת הַכֹּל/מֵתִים.")
chatimah("Baruch ata Adonai, m’chayeh hakol/hameitim.",
  "בָּרוּךְ אַתָּה יְיָ, מְחַיֵּה הַכֹּל/הַמֵּתִים.")
eng(translates: (5, 6), "You are faithful to give life to all / to revive the dead. Blessed are You, Eternal One, who gives life to all / who revives the dead.")
backreturn([Return to the Amidah at K’dushat HaShem, p. #folio-of("amidah.kdushat-hashem@shabbat-maariv").])
})
})
pagebreak(weak: true)
xref-anchor("ten-days-modim")
xref-anchor("ten-days-shalom")
fit(0.92, {
keeptail({
backhead([Modim], folio-of("amidah.modim@shabbat-maariv"))
stanza("V’al kulam yitbarach v’yitromam shimcha malkeinu tamid l’olam va’ed. Uch’tov l’chayim tovim kol b’nei v’ritecha.",
  "וְעַל כֻּלָּם יִתְבָּרַךְ וְיִתְרוֹמַם שִׁמְךָ מַלְכֵּנוּ תָּמִיד לְעוֹלָם וָעֶד. וּכְתוֹב לְחַיִּים טוֹבִים כָּל בְּנֵי בְרִיתֶךָ.")
eng(translates: 7, "For all these things may Your Name, our Sovereign, be blessed and raised up, always and forever. And write down for a good life all the children of Your covenant.")
stanza("V’chol hachayim yoducha sela, vihal’lu et shimcha be’emet, ha’El y’shu’ateinu v’ezrateinu sela.",
  "וְכֹל הַחַיִּים יוֹדוּךָ סֶלָה, וִיהַלְלוּ אֶת שִׁמְךָ בֶּאֱמֶת, הָאֵל יְשׁוּעָתֵנוּ וְעֶזְרָתֵנוּ סֶלָה.")
chatimah("°Baruch ata Adonai, hatov shimcha ulcha na’eh l’hodot.",
  "בָּרוּךְ אַתָּה יְיָ, הַטּוֹב שִׁמְךָ וּלְךָ נָאֶה לְהוֹדוֹת.")
eng(translates: (8, 9), "Let all that lives give thanks to You, and praise Your Name in truth, God of our rescue and our help. °Blessed are You, Eternal One, whose Name is Goodness, and to whom thanks are due.")
backreturn([Return to the Amidah at Shalom Rav, p. #folio-of("amidah.shalom-rav@shabbat-maariv").])
})
backrule()
keeptail({
backhead([Shalom Rav], folio-of("amidah.shalom-rav@shabbat-maariv"))
stanza("B’sefer chayim, b’racha v’shalom, ufarnasa tova, nizacher v’nikatev l’fanecha, anachnu v’chol am’cha beit Yisra’el, l’chayim tovim ulshalom.",
  "בְּסֵפֶר חַיִּים, בְּרָכָה וְשָׁלוֹם, וּפַרְנָסָה טוֹבָה, נִזָּכֵר וְנִכָּתֵב לְפָנֶיךָ, אֲנַחְנוּ וְכָל עַמְּךָ בֵּית יִשְׂרָאֵל, לְחַיִּים טוֹבִים וּלְשָׁלוֹם.")
eng(translates: 10, "In the Book of Life, for blessing, for peace, and for a good living, may we be remembered and written before You: we and all Your people Israel, for a good life and for peace.")
chatimah("Baruch ata Adonai, ham’varech et amo Yisra’el bashalom.",
  "בָּרוּךְ אַתָּה יְיָ, הַמְבָרֵךְ אֶת עַמּוֹ יִשְׂרָאֵל בַּשָּׁלוֹם.")
eng(translates: 11, "Blessed are You, Eternal One, who blesses Your people Israel with peace.")
backreturn([Return to the Amidah at Elohai N’tzor, p. #folio-of("amidah.elohai-ntzor@shabbat-maariv").])
})
})
}
#remember-us-complete()

// ============================================================
// 5 · COUNTING THE OMER (Sefirat HaOmer)
// Source: Siddur Ashkenaz, Weekday, Maariv, Sefirat HaOmer (Metsudah, 1981)
// ============================================================
// Parameterized Wave B (Wave-A promotion pattern): code-mode body,
// self-called at defaults below — the evening include is byte-identical.
#let counting-the-omer(sec: "Additions", id: "seasonal.counting-the-omer@shabbat-maariv", under: false) = {
let _lab = if LPMODE { 0pt } else { 4pt }
let _inst = () => {
conditional([From the second night of Pesach until the night before Shavuot begins, count the Omer: first the blessing, then the night’s count. The shaliach tzibur gives tonight’s number.], rule: not under, quiet: under)
}
if not under { _inst() }
startprayer("Counting the Omer", "סְפִירַת הָעֹמֶר", sec: sec, id: id)
if under { _inst(); v(_lab) }
stanza("Baruch ata Adonai, Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’tzivanu al s’firat ha’omer.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְצִוָּנוּ עַל סְפִירַת הָעֹמֶר.", label: "the blessing")
eng(translates: 1, "Blessed are You, Eternal our God, Source of the universe, who calls us toward holiness as we count the Omer.")
if under { v(_lab) }
conditional([On each night, name that night’s count.], rule: not under)
if under { v(_lab) }
stanza("Hayom sh’nei yamim ba’omer.",
  "הַיּוֹם שְׁנֵי יָמִים בָּעֹמֶר.", label: "For example, on the second night", cond: true)
engn-near(translates: 2, "Today is two days of the Omer.",
  [The Omer is counted each night for forty-nine nights, the seven weeks from the second night of Pesach to Shavuot (Leviticus 23:15–16). The count joins the barley harvest of Pesach to the wheat harvest, and the giving of the Torah, at Shavuot.])
if not under { pagebreak(weak: true) }
teachpage(fresh: false, air: if under { 9pt } else { 15pt }, lead-in: if under { 0.74em } else { 0.86em },
  source: "Leviticus 23:16 · Deuteronomy 16:9\nMenachot 66a · Sefer HaChinukh 306")[Why days and weeks? The Torah gives the count twice: “count fifty days” and “seven weeks shall you count.” The Talmud keeps both: it is a mitzvah to count the days and a mitzvah to count the weeks. A medieval teacher gives a reason for counting at all: a people freed from Egypt counted the days until Sinai.]
conditional([From the seventh night on, the count names weeks too:], rule: not under)
if under { v(_lab) }
stanza("Hayom shiv’a yamim, shehem shavu’a echad ba’omer.",
  "הַיּוֹם שִׁבְעָה יָמִים שֶׁהֵם שָׁבוּעַ אֶחָד בָּעֹמֶר.", label: "the seventh night", cond: true)
if under { v(_lab) }
stanza("Hayom tish’a yamim, shehem shavu’a echad ushnei yamim ba’omer.",
  "הַיּוֹם תִּשְׁעָה יָמִים שֶׁהֵם שָׁבוּעַ אֶחָד וּשְׁנֵי יָמִים בָּעֹמֶר.", label: "the ninth night", cond: true)
eng("Today is seven days, which are one week of the Omer. · Today is nine days, which are one week and two days of the Omer.")
if under { backreturn([Return to Aleinu, p. #folio-of("concluding.aleinu@shabbat-maariv").]) }
v(1fr)
}

// ============================================================
// 6 · FESTIVAL KIDDUSH  (Shalosh Regalim / Yom Tov evening)
// Source: Pesach Haggadah, Kadesh 6-8 (borei p’ri hagafen; asher bachar banu; chatimah)
// Shabbat-conditional additions omitted for the plain festival form — see note to rabbi.
// ============================================================
// Parameterized Wave B (Wave-A promotion pattern): code-mode body,
// self-called at defaults below — the evening include is byte-identical.
#let festival-kiddush(sec: "Additions", id: "seasonal.festival-kiddush@shabbat-maariv",
                      kiddush-id: "seasonal.kiddush@shabbat-maariv", under: false) = {
pagebreak(weak: true)
let _inst = () => {
conditional(if under [On a festival that falls on Shabbat, this is the Kiddush over wine.] else [On a festival that falls on Shabbat, this is the Kiddush over wine:], rule: not under, quiet: under)
conditional(if under [In synagogue, begin here. At home, begin on p. #folio-of(kiddush-id) and return here for the wine.] else [Begin with Vayechulu, as in the Shabbat Kiddush #h(3.5pt);(p. #h(3.5pt)#folio-of(kiddush-id)).], rule: not under, quiet: under)
}
if not under { _inst() }
startprayer("Festival Kiddush", "קִדּוּשׁ לְשַׁבָּת וְיוֹם טוֹב", sec: sec, id: id)
if under { _inst() }
if under { v(5pt) }
stanza("Baruch ata Adonai, Eloheinu melech ha’olam, borei p’ri hagafen.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, בּוֹרֵא פְּרִי הַגָּפֶן.", label: "over the wine")
if under { v(5pt) }
stanza("Baruch ata Adonai, Eloheinu melech ha’olam, asher bachar banu mikol am, v’rom’manu mikol lashon, v’kid’shanu b’mitzvotav. Vatiten lanu Adonai Eloheinu b’ahava shabbatot limnucha umo’adim l’simcha, chagim uz’manim l’sason, et yom haShabbat hazeh v’et yom",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר בָּחַר בָּנוּ מִכָּל עָם, וְרוֹמְמָנוּ מִכָּל לָשׁוֹן, וְקִדְּשָׁנוּ בְּמִצְוֹתָיו. וַתִּתֶּן לָנוּ יְיָ אֱלֹהֵינוּ בְּאַהֲבָה שַׁבָּתוֹת לִמְנוּחָה וּמוֹעֲדִים לְשִׂמְחָה, חַגִּים וּזְמַנִּים לְשָׂשׂוֹן, אֶת יוֹם הַשַּׁבָּת הַזֶּה וְאֶת יוֹם")
stanza("Chag haMatzot hazeh, z’man cheruteinu / Chag haShavu’ot hazeh, z’man matan torateinu / Chag haSukot hazeh, z’man simchateinu / haSh’mini Chag ha’Atzeret hazeh, z’man simchateinu,",
  "חַג הַמַּצּוֹת הַזֶּה, זְמַן חֵרוּתֵנוּ / חַג הַשָּׁבוּעוֹת הַזֶּה, זְמַן מַתַּן תּוֹרָתֵנוּ / חַג הַסֻּכּוֹת הַזֶּה, זְמַן שִׂמְחָתֵנוּ / הַשְּׁמִינִי חַג הָעֲצֶרֶת הַזֶּה, זְמַן שִׂמְחָתֵנוּ,", label: "name the festival", cond: true)
if under { v(5pt) }
stanza("b’ahava mikra kodesh, zecher litzi’at Mitzrayim. Ki vanu vacharta v’otanu kidashta mikol ha’amim, v’Shabbat umo’adei kodshecha b’ahava uvratzon b’simcha uvsason hinchaltanu.",
  "בְּאַהֲבָה מִקְרָא קֹדֶשׁ, זֵכֶר לִיצִיאַת מִצְרָיִם. כִּי בָנוּ בָחַרְתָּ וְאוֹתָנוּ קִדַּשְׁתָּ מִכָּל הָעַמִּים, וְשַׁבָּת וּמוֹעֲדֵי קָדְשֶׁךָ בְּאַהֲבָה וּבְרָצוֹן בְּשִׂמְחָה וּבְשָׂשׂוֹן הִנְחַלְתָּנוּ.")
chatimah("Baruch ata Adonai, m’kadesh haShabbat v’Yisra’el v’haz’manim.",
  "בָּרוּךְ אַתָּה יְיָ, מְקַדֵּשׁ הַשַּׁבָּת וְיִשְׂרָאֵל וְהַזְּמַנִּים.")
if under { pagebreak(weak: true) }
eng(translates: 1, "Blessed are You, Eternal our God, Source of the universe, Creator of the fruit of the vine.")
eng(translates: (2, 4), "Blessed are You, Eternal our God, Source of the universe, who chose us from among all peoples, lifted us up among all tongues, and made us holy with Your mitzvot. In love You gave us, Eternal our God, Shabbatot for rest and seasons for gladness, festivals and set times for joy: this Shabbat, and this day of the Festival of Matzot, the season of our freedom / this day of the Festival of Shavuot, the season of the giving of our Torah / this day of the Festival of Sukkot, the season of our rejoicing / this eighth day, the Festival of Atzeret, the season of our rejoicing; in love, a sacred gathering, a remembrance of the going-out from Egypt. For You chose us and made us holy from among all peoples, and gave us Your holy Shabbat and festivals, in love and favor, in gladness and joy, as our inheritance.")
engn-near(translates: 5, "Blessed are You, Eternal One, who makes Shabbat, Israel, and the seasons holy.",
  [When a festival falls on Shabbat, Kiddush names both and ends “who makes Shabbat, Israel, and the seasons holy.” Shabbat is named first because its holiness is fixed, while the festivals depend on Israel setting the calendar (Beitzah 17a; Pesachim 117b).])
if under { rubric([On the first night, add Shehecheyanu, p. #folio-of("seasonal.shehecheyanu@shabbat-maariv"). Then bread, p. #folio-of("seasonal.hamotzi@shabbat-maariv"), or Aleinu, p. #folio-of("concluding.aleinu@shabbat-maariv").]) }
}
#fit(0.88, gap: 7pt, festival-kiddush(under: true))

// ============================================================
// ============================================================
#let hanukkah-candles(sec: "Additions", id: "seasonal.hanukkah-candles@shabbat-maariv") = {
v(30pt, weak: true)
startprayer("Hanukkah Candles", "נֵרוֹת חֲנֻכָּה", sec: sec, id: id)
conditional([On each night of Hanukkah, before the lights are lit. On a Friday they are lit before the Shabbat candles.], rule: false, quiet: true)
stanza("Baruch ata Adonai, Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’tzivanu l’hadlik ner shel Chanuka.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְצִוָּנוּ לְהַדְלִיק נֵר שֶׁל חֲנֻכָּה.")
stanza("Baruch ata Adonai, Eloheinu melech ha’olam, she’asa nisim l’imoteinu va’avoteinu bayamim hahem baz’man hazeh.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, שֶׁעָשָׂה נִסִּים לְאִמּוֹתֵינוּ וַאֲבוֹתֵינוּ בַּיָּמִים הָהֵם בַּזְּמַן הַזֶּה.")
eng(translates: 1, "Blessed are You, Eternal our God, Source of the universe, who calls us toward holiness as we kindle the lights of Hanukkah.")
eng(translates: 2, "Blessed are You, Eternal our God, Source of the universe, who worked wonders for our ancestors in those days, at this season.")
backreturn([On the first night, add Shehecheyanu, p. #folio-of("seasonal.shehecheyanu@shabbat-maariv").])
}

// ============================================================
// 7 · SHEHECHEYANU  (v8 H5: added — festival firsts & joyful thresholds)
// Source: Pesach Haggadah, Kadesh 12 (Sefaria-verified 2026-07-07)
// ============================================================
// Parameterized Wave B (Wave-A promotion pattern): code-mode body,
// self-called at defaults below — the evening include is byte-identical.
#let shehecheyanu(sec: "Additions", id: "seasonal.shehecheyanu@shabbat-maariv", under: false, lead: 34pt,
    centered: false,
    cue: [On the opening nights of a festival, and at any first, we add the Shehecheyanu:]) = {
context { if ss-edition.get().at("shehecheyanu-own-page", default: false) { pagebreak(weak: true) } }
let _inst = () => {
conditional(cue, rule: not under, quiet: under)
}
v(lead, weak: true)
if not under { _inst() }
startprayer("Shehecheyanu", "שֶׁהֶחֱיָנוּ", sec: sec, id: id)
if under and not centered { _inst() }
let _tr = "Baruch ata Adonai, Eloheinu melech ha’olam, shehecheyanu v’kiy’manu v’higi’anu laz’man hazeh."
let _he = "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, שֶׁהֶחֱיָנוּ וְקִיְּמָנוּ וְהִגִּיעָנוּ לַזְּמַן הַזֶּה."
let _en = "Blessed are You, Eternal our God, Source of the universe, who has kept us alive, sustained us, and brought us to this moment."
let _nt = [#emph[Shehecheyanu] is said on the opening nights of a festival, on eating a new fruit of the season, on wearing new clothes, and at other first occasions (Eruvin 40b; Mishnah Berakhot 9:3).]
if centered {
  v(5pt)
  set par(leading: if LPMODE { 9pt } else { 6pt })
  dline(size: 20pt, trsize: 12.8pt, _tr, _he, display: ([Baruch ata Adonai, Eloheinu melech ha’olam, \ shehecheyanu v’kiy’manu v’higi’anu laz’man hazeh.], [בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, \ שֶׁהֶחֱיָנוּ וְקִיְּמָנוּ וְהִגִּיעָנוּ לַזְּמַן הַזֶּה.]))
  if not LPMODE { v(-6pt) }
  dcenter(width: 100%, fit(if LPMODE {1} else {1.03}, engn(translates: 1, _en, _nt, display: [Blessed are You, Eternal our God, Source of the universe, \ who has kept us alive, sustained us, and brought us to this moment.])))
} else {
  stanza(_tr, _he, label: "the blessing")
  engn-near(translates: 1, _en, _nt)
}
}
#fit(0.92, gap: 10pt, hanukkah-candles())

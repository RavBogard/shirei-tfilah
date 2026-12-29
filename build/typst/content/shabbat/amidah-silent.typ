#import "../../book.typ": *

// ===================== OPENING · Adonai s’fatai =====================
#startprayer("The Amidah", "עֲמִידָה", sec: "Amidah", id: "amidah.the-silent-amidah@shabbat-maariv")
#v(1fr)
#rubric("Stand with feet together. Three steps forward, and begin in silence.",
  display: text(size: 10.5pt, fill: MUT)[Stand with feet together. Three steps forward, and begin in silence.])
#v(14pt)
#dorn()
#v(18pt)
#[
#set par(leading: 18pt)
#dline(size: 33pt, trsize: 13.5pt, "Adonai, s’fatai tiftach, ufi yagid t’hilatecha.",
  "אֲדֹנָי, שְׂפָתַי תִּפְתָּח, וּפִי יַגִּיד תְּהִלָּתֶךָ.",
  display: ("Adonai, s’fatai tiftach, ufi yagid t’hilatecha.", [אֲדֹנָי, \ שְׂפָתַי תִּפְתָּח, \ וּפִי יַגִּיד תְּהִלָּתֶךָ.]),
  note: [The Amidah is traditionally said standing, feet together, and in silence. Traditionally one takes three steps forward before it and three steps back after it. The small circle (°) marks each customary bow: bend at #emph[Baruch] or #emph[Modim], and stand straight again at the Divine Name (Berakhot 10b, 12a, 34a; Yoma 53b). Hannah is the model: her lips moved, and her voice was not heard (1 Samuel 1:13; Berakhot 31a).])
]
#dcenter(width: 100%)[#fit(if LPMODE {1} else {1.19})[#engn(translates: 1, "Adonai, open my lips, that my mouth may declare Your praise.",
  [This verse is Psalm 51:17. The Talmud counts it as part of the Amidah, said before the first blessing (Berakhot 4b). On a festival that falls on Friday night, the blessing on p. #folio-of("seasonal.festival-amidah@shabbat-maariv") is said in place of K’dushat HaYom (p. #folio-of("amidah.kdushat-hayom@shabbat-maariv")).])]]
#v(16pt)
#dorn()
#v(1.3fr)

// ===================== 1 · AVOT V’IMAHOT =====================
#startprayer("Imahot v’Avot", "אִמָּהוֹת וְאָבוֹת", sec: "Amidah", id: "amidah.avot-vimahot@shabbat-maariv")
#fit(0.88)[
#stanza("°Baruch ata Adonai, Eloheinu ve’lohei imoteinu va’avoteinu,",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ,")
#stanza("Elohei Sara, Elohei Rivka, Elohei Le’a, ve’lohei Rachel, Elohei Bilha, ve’lohei Zilpa;",
  "אֱלֹהֵי שָׂרָה, אֱלֹהֵי רִבְקָה, אֱלֹהֵי לֵאָה, וֵאלֹהֵי רָחֵל, אֱלֹהֵי בִּלְהָה, וֵאלֹהֵי זִלְפָּה;")
#stanza("Elohei Avraham, Elohei Yitzchak, ve’lohei Ya’akov.",
  "אֱלֹהֵי אַבְרָהָם, אֱלֹהֵי יִצְחָק, וֵאלֹהֵי יַעֲקֹב.")
#stanza("Ha’El hagadol hagibor v’hanora, El elyon, gomel chasadim tovim, v’koneh hakol, v’zocher chasdei imahot v’avot, umevi go’el livnei v’neihem l’ma’an sh’mo b’ahava.",
  "הָאֵל הַגָּדוֹל הַגִּבּוֹר וְהַנּוֹרָא, אֵל עֶלְיוֹן, גּוֹמֵל חֲסָדִים טוֹבִים, וְקוֹנֵה הַכֹּל, וְזוֹכֵר חַסְדֵי אִמָּהוֹת וְאָבוֹת, וּמֵבִיא גוֹאֵל לִבְנֵי בְנֵיהֶם לְמַעַן שְׁמוֹ בְּאַהֲבָה.",
  note: [From Rosh Hashanah through Yom Kippur, continue on p. #folio-of("ten-days-avot").],
  note-at: ("b’ahava.", "בְּאַהֲבָה.", "tendays-avot"))
#keeptail[
#stanza("Melech ozer umoshi’a umagen.",
  "מֶלֶךְ עוֹזֵר וּמוֹשִׁיעַ וּמָגֵן.")
#chatimah("°Baruch ata Adonai, ezrat Sara umagen Avraham.",
  "בָּרוּךְ אַתָּה יְיָ, עֶזְרַת שָׂרָה וּמָגֵן אַבְרָהָם.")
]
#eng(translates: (1, 3), "°Blessed are You, Eternal our God, God of our ancestors: God of Sarah, God of Rebecca, God of Leah, God of Rachel, God of Bilhah, and God of Zilpah; God of Abraham, God of Isaac, and God of Jacob.")
// variant: 'redemption' for go'el — de-messianizing kept + disclosed per R-0803-316, same ruled move as ben Yishai (lcha-dodi.typ:44).
#eng(translates: 4, "Great, mighty, and awesome God, God Most High, who acts with love, who creates all, who remembers the faithfulness of our ancestors, and who lovingly brings redemption to their children’s children for the sake of Your Name.")
#engn(translates: (5, 6), "You are our help, our rescue, our shield. °Blessed are You, Eternal One, help of Sarah and shield of Abraham.",
  [The traditional text of this blessing names Abraham, Isaac and Jacob. Egalitarian prayerbooks add Sarah, Rebecca, Leah and Rachel. This book also names Bilhah and Zilpah, the enslaved women who bore four of Jacob’s twelve sons (Genesis 30).])
]

// ===================== 2 · G’VUROT =====================
#startprayer("G’vurot", "גְּבוּרוֹת", sec: "Amidah", id: "amidah.gvurot@shabbat-maariv")
#fit(0.9)[
// אֲדֹנָי in "l'olam Adonai" is the received text (not the Name) — conscious exception to the יְיָ rule. Logged 2026-07-08.
#stanza("Ata gibor l’olam Adonai, m’chayeh hakol/meitim ata, rav l’hoshi’a.",
  "אַתָּה גִּבּוֹר לְעוֹלָם אֲדֹנָי, מְחַיֵּה הַכֹּל/מֵתִים אַתָּה, רַב לְהוֹשִׁיעַ.",
  note: [Choose one wording each time. #emph[M’chayeh hakol], “who gives life to all,” is the Reform wording. #emph[M’chayeh hameitim], “who revives the dead,” is traditional.],
  note-at: ("hakol/meitim", "הַכֹּל/מֵתִים", "mchayeh-choice"), note-num: true)
#season-rows((("Winter", "mashiv haruach umorid hagashem", "מַשִּׁיב הָרוּחַ וּמוֹרִיד הַגָּשֶׁם", "You cause the wind to blow and the rain to fall."),
  ("Summer", "morid hatal", "מוֹרִיד הַטָּל", "You cause the dew to fall.")),
  [Winter: from the night after Sh’mini Atzeret through the first night of Pesach. Summer: from the second night of Pesach through Sh’mini Atzeret.], "winter-summer")
#stanza("M’chalkel chayim b’chesed, m’chayeh hakol/meitim b’rachamim rabim, somech nof’lim, v’rofe cholim, umatir asurim, umkayem emunato lishenei afar. Mi chamocha ba’al g’vurot, umi domeh lach, melech memit umchayeh umatzmiach y’shu’a.",
  "מְכַלְכֵּל חַיִּים בְּחֶסֶד, מְחַיֵּה הַכֹּל/מֵתִים בְּרַחֲמִים רַבִּים, סוֹמֵךְ נוֹפְלִים, וְרוֹפֵא חוֹלִים, וּמַתִּיר אֲסוּרִים, וּמְקַיֵּם אֱמוּנָתוֹ לִישֵׁנֵי עָפָר. מִי כָמוֹךָ בַּעַל גְּבוּרוֹת, וּמִי דּוֹמֶה לָּךְ, מֶלֶךְ מֵמִית וּמְחַיֶּה וּמַצְמִיחַ יְשׁוּעָה.",
  note: [From Rosh Hashanah through Yom Kippur, continue on p. #folio-of("ten-days-gvurot").],
  note-at: ("y’shu’a.", "יְשׁוּעָה.", "tendays-gvurot"))
#keeptail[
#stanza("V’ne’eman ata l’hachayot hakol/meitim.",
  "וְנֶאֱמָן אַתָּה לְהַחֲיוֹת הַכֹּל/מֵתִים.")
#chatimah("Baruch ata Adonai, m’chayeh hakol/hameitim.",
  "בָּרוּךְ אַתָּה יְיָ, מְחַיֵּה הַכֹּל/הַמֵּתִים.")
]
#v(0.4fr)
#eng(translates: 1, "You are forever mighty; You give life to all / revive the dead, and Your saving power is great. (In winter: You cause the wind to blow and the rain to fall. In summer: You cause the dew to fall.) You sustain the living with love, giving life to all / reviving the dead with great compassion; You hold up the falling, heal the sick, free the captive, and keep faith with those who sleep in the dust.")
#eng(translates: (5, 6), "Who is like You, Source of all power? Who can compare to You, who bring death and life and make rescue blossom? You are faithful to give life to all / to revive the dead. Blessed are You, Eternal One, who gives life to all / who revives the dead.")
#v(1fr)
]

// ===================== 3 · K’DUSHAT HASHEM =====================
#startprayer("K’dushat HaShem", "קְדֻשַּׁת הַשֵּׁם", sec: "Amidah", id: "amidah.kdushat-hashem@shabbat-maariv")
#fit(0.94)[
#keeptail[
#stanza("Ata kadosh v’shimcha kadosh, uk’doshim b’chol yom y’hal’lucha, sela.",
  "אַתָּה קָדוֹשׁ וְשִׁמְךָ קָדוֹשׁ, וּקְדוֹשִׁים בְּכָל יוֹם יְהַלְלוּךָ, סֶלָה.")
#chatimah("Baruch ata Adonai, ha’El hakadosh.",
  "בָּרוּךְ אַתָּה יְיָ, הָאֵל הַקָּדוֹשׁ.",
  note: tendays-melech-note("הַמֶּלֶךְ הַקָּדוֹשׁ"), note-key: "tendays-melech")
]
#engn(translates: (1, 2), "You are holy, and Your Name is holy, and those who seek holiness praise You every day. Blessed are You, Eternal One, the holy God.",
  [In the daytime repetition, the Kedushah adds the angels’ “holy, holy, holy.” At night there is no repetition (Shulchan Arukh, Orach Chayim 237:1).])
]

// ===================== 4 · K’DUSHAT HAYOM =====================
#v(-4pt)
#startprayer("K’dushat HaYom", "קְדֻשַּׁת הַיּוֹם", sec: "Amidah", id: "amidah.kdushat-hayom@shabbat-maariv")
#v(-6pt)
#fit(0.9, gap: 10pt)[
#rubric([On a festival day, but not its intermediate days, turn to p. #folio-of("seasonal.festival-amidah@shabbat-maariv") for this blessing.])
#stanza("Ata kidashta et yom hash’vi’i lishmecha, tachlit ma’aseh shamayim va’aretz, uverachto mikol hayamim, v’kidashto mikol haz’manim, v’chen katuv b’toratecha:",
  "אַתָּה קִדַּשְׁתָּ אֶת יוֹם הַשְּׁבִיעִי לִשְׁמֶךָ, תַּכְלִית מַעֲשֵׂה שָׁמַיִם וָאָרֶץ, וּבֵרַכְתּוֹ מִכָּל הַיָּמִים, וְקִדַּשְׁתּוֹ מִכָּל הַזְּמַנִּים, וְכֵן כָּתוּב בְּתוֹרָתֶךָ:")
#if LPMODE { pagebreak(weak: true) }   // large print: Vayechulu whole on one page
#stanza([Vay’chulu hashamayim v’ha’aretz v’chol tz’va’am. Vay’chal Elohim bayom hash’vi’i m’lachto asher asa, vayishbot bayom hash’vi’i mikol m’lachto asher asa. Vay’varech Elohim et yom hash’vi’i vay’kadesh oto, ki vo shavat mikol m’lachto asher bara Elohim la’asot.],
  [וַיְכֻלּוּ הַשָּׁמַיִם וְהָאָרֶץ וְכׇל־צְבָאָם. וַיְכַל אֱלֹהִים בַּיּוֹם הַשְּׁבִיעִי מְלַאכְתּוֹ אֲשֶׁר עָשָׂה, וַיִּשְׁבֹּת בַּיּוֹם הַשְּׁבִיעִי מִכׇּל־מְלַאכְתּוֹ אֲשֶׁר עָשָׂה. וַיְבָרֶךְ אֱלֹהִים אֶת־יוֹם הַשְּׁבִיעִי וַיְקַדֵּשׁ אֹתוֹ, כִּי בוֹ שָׁבַת מִכׇּל־מְלַאכְתּוֹ אֲשֶׁר־בָּרָא אֱלֹהִים לַעֲשׂוֹת.])
#keeptail[
#stanza("Eloheinu ve’lohei imoteinu va’avoteinu, r’tzeh vimnuchateinu, kad’sheinu b’mitzvotecha, v’ten chelkeinu b’toratecha, sab’einu mituvecha, v’sam’cheinu bishu’atecha, v’taher libeinu l’ovd’cha be’emet. V’hanchileinu Adonai Eloheinu b’ahava uvratzon Shabbat kodshecha, v’yanuchu vah Yisra’el m’kad’shei sh’mecha.",
  "אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, רְצֵה בִמְנוּחָתֵנוּ, קַדְּשֵׁנוּ בְּמִצְוֹתֶיךָ, וְתֵן חֶלְקֵנוּ בְּתוֹרָתֶךָ, שַׂבְּעֵנוּ מִטּוּבֶךָ, וְשַׂמְּחֵנוּ בִּישׁוּעָתֶךָ, וְטַהֵר לִבֵּנוּ לְעָבְדְּךָ בֶּאֱמֶת. וְהַנְחִילֵנוּ יְיָ אֱלֹהֵינוּ בְּאַהֲבָה וּבְרָצוֹן שַׁבַּת קָדְשֶׁךָ, וְיָנוּחוּ בָהּ יִשְׂרָאֵל מְקַדְּשֵׁי שְׁמֶךָ.")
#chatimah("Baruch ata Adonai, m’kadesh haShabbat.",
  "בָּרוּךְ אַתָּה יְיָ, מְקַדֵּשׁ הַשַּׁבָּת.")
]
#v(0.4fr)
#eng(translates: 1, "You made the seventh day holy to Your Name, the crown of the making of heaven and earth. You blessed it above all days and made it holy above all seasons, as it is written in Your Torah:")
#eng(translates: 2, "The heavens and the earth were finished, and all their vast array. On the seventh day God completed the work that had been made, and rested on the seventh day from all the work. And God blessed the seventh day and made it holy, because on it God rested from all the work of creation.")
#engn(translates: (3, 4), "Our God and God of our ancestors, take pleasure in our rest. Make us holy through Your mitzvot and give us our portion in Your Torah; fill us with Your goodness, gladden us with Your saving help, and make our hearts pure to serve You in truth. In love and favor, Eternal our God, grant us Your holy Shabbat as our inheritance, and let Israel, who make Your Name holy, find rest in her. Blessed are You, Eternal One, who makes Shabbat holy.",
  [On Shabbat and festivals one blessing for the day replaces the thirteen weekday requests. On Friday night it quotes #emph[Vayechulu], the account of the seventh day (Genesis 2:1–3).])
#v(1fr)
]

// ===================== 5 · AVODAH / R’TZEH =====================
#startprayer("Avodah", "עֲבוֹדָה", sec: "Amidah", id: "amidah.avodah@shabbat-maariv")
#fit(0.92)[
#stanza("R’tzeh Adonai Eloheinu b’am’cha Yisra’el. Ut’filatam b’ahava t’kabel b’ratzon, ut’hi l’ratzon tamid avodat Yisra’el amecha.",
  "רְצֵה יְיָ אֱלֹהֵינוּ בְּעַמְּךָ יִשְׂרָאֵל. וּתְפִלָּתָם בְּאַהֲבָה תְקַבֵּל בְּרָצוֹן, וּתְהִי לְרָצוֹן תָּמִיד עֲבוֹדַת יִשְׂרָאֵל עַמֶּךָ.",
  note: [On Rosh Chodesh and on the intermediate days of Pesach and Sukkot, continue on p. #folio-of("seasonal.rise-and-come@shabbat-maariv").],
  note-at: ("amecha.", "עַמֶּךָ.", "yaaleh-avodah"))
#keeptail[
#stanza("El karov l’chol kor’av, p’neh el avadecha v’choneinu. Sh’foch ruchacha aleinu, v’techezena eineinu b’shuvcha l’Tziyon b’rachamim.",
  "אֵל קָרוֹב לְכָל קֹרְאָיו, פְּנֵה אֶל עֲבָדֶיךָ וְחָנֵּנוּ. שְׁפֹךְ רוּחֲךָ עָלֵינוּ, וְתֶחֱזֶינָה עֵינֵינוּ בְּשׁוּבְךָ לְצִיּוֹן בְּרַחֲמִים.")
#chatimah("Baruch ata Adonai, hamachazir sh’chinato l’Tziyon.",
  "בָּרוּךְ אַתָּה יְיָ, הַמַּחֲזִיר שְׁכִינָתוֹ לְצִיּוֹן.")
]
#v(0.4fr)
#eng(translates: 1, "Take pleasure, Eternal our God, in Your people Israel and in their prayer; in love receive that prayer with favor, and may the service of Your people Israel always find favor with You.")
#engn-near(translates: (2, 3), "God near to all who call, turn to those who serve You, and be gracious to us. Pour out Your spirit upon us. May our eyes behold Your loving return to Zion. Blessed are You, Eternal One, who returns Your Presence to Zion.",
  [In its traditional form this blessing asks for the Temple sacrifices to be restored. That request is not printed here. The blessing asks that prayer be accepted and that the #emph[Shechinah], the divine Presence, return to Zion.])
#v(1fr)
]

// ===================== 6 · MODIM =====================
#startprayer("Modim", "מוֹדִים", sec: "Amidah", id: "amidah.modim@shabbat-maariv")
#fit(0.82, gap: 5pt)[
#stanza("°Modim anachnu lach, sha’ata hu Adonai Eloheinu ve’lohei imoteinu va’avoteinu l’olam va’ed. Tzur chayeinu, magen yish’einu ata hu l’dor vador. Nodeh l’cha unsaper t’hilatecha, al chayeinu ham’surim b’yadecha, v’al nishmoteinu hap’kudot lach, v’al nisecha sheb’chol yom imanu, v’al nifl’otecha v’tovotecha sheb’chol et, erev vavoker v’tzohorayim.",
  "מוֹדִים אֲנַחְנוּ לָךְ, שָׁאַתָּה הוּא יְיָ אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ לְעוֹלָם וָעֶד. צוּר חַיֵּינוּ, מָגֵן יִשְׁעֵנוּ אַתָּה הוּא לְדוֹר וָדוֹר. נוֹדֶה לְּךָ וּנְסַפֵּר תְּהִלָּתֶךָ, עַל חַיֵּינוּ הַמְּסוּרִים בְּיָדֶךָ, וְעַל נִשְׁמוֹתֵינוּ הַפְּקוּדוֹת לָךְ, וְעַל נִסֶּיךָ שֶׁבְּכָל יוֹם עִמָּנוּ, וְעַל נִפְלְאוֹתֶיךָ וְטוֹבוֹתֶיךָ שֶׁבְּכָל עֵת, עֶרֶב וָבֹקֶר וְצָהֳרָיִם.")
#v(4pt)
#stanza("Hatov ki lo chalu rachamecha, v’hamrachem ki lo tamu chasadecha, me’olam kivinu lach.",
  "הַטּוֹב כִּי לֹא כָלוּ רַחֲמֶיךָ, וְהַמְרַחֵם כִּי לֹא תַמּוּ חֲסָדֶיךָ, מֵעוֹלָם קִוִּינוּ לָךְ.",
  note: [On Hanukkah, continue on p. #folio-of("seasonal.for-the-miracles@shabbat-maariv"). From Rosh Hashanah through Yom Kippur, continue on p. #folio-of("ten-days-modim").],
  note-at: ("lach.", "לָךְ.", "tendays-modim"))
#v(4pt)
#keeptail[
  #stanza("V’al kulam yitbarach v’yitromam shimcha malkeinu tamid l’olam va’ed. V’chol hachayim yoducha sela, vihal’lu et shimcha be’emet, ha’El y’shu’ateinu v’ezrateinu sela.",
    "וְעַל כֻּלָּם יִתְבָּרַךְ וְיִתְרוֹמַם שִׁמְךָ מַלְכֵּנוּ תָּמִיד לְעוֹלָם וָעֶד. וְכֹל הַחַיִּים יוֹדוּךָ סֶלָה, וִיהַלְלוּ אֶת שִׁמְךָ בֶּאֱמֶת, הָאֵל יְשׁוּעָתֵנוּ וְעֶזְרָתֵנוּ סֶלָה.")
  #chatimah("°Baruch ata Adonai, hatov shimcha ulcha na’eh l’hodot.",
    "בָּרוּךְ אַתָּה יְיָ, הַטּוֹב שִׁמְךָ וּלְךָ נָאֶה לְהוֹדוֹת.")
]
#eng(translates: 1, "°We thank You, for You are the One, our God and the God of our ancestors, forever. Rock of our life, shield of our rescue: so You are, in every generation. We give thanks and tell Your praise: for our lives, held in Your hand; for our souls, entrusted to You; for Your miracles that are with us every day; and for Your wonders and Your gifts at every moment: evening, morning, and noon.")
#eng(translates: 2, "You are the Good, whose mercies never end; the Compassionate, whose kindnesses never fail. Forever we have placed our hope in You.")
#engn(translates: (3, 4), "For all these things may Your Name, our Sovereign, be blessed and raised up, always and forever. Let all that lives give thanks to You, and praise Your Name in truth, God of our rescue and our help. °Blessed are You, Eternal One, whose Name is Goodness, and to whom thanks are due.",
  [When the Amidah is repeated aloud, in the morning and afternoon, each person says a Modim of their own (Sotah 40a).])
]

// ===================== 7 · BIRKAT SHALOM · Shalom Rav =====================
#startprayer("Shalom Rav", "שָׁלוֹם רָב", sec: "Amidah", id: "amidah.shalom-rav@shabbat-maariv")
#stanza("Shalom rav al Yisra’el am’cha tasim l’olam, ki ata hu melech adon l’chol hashalom. V’tov b’einecha l’varech et am’cha Yisra’el b’chol et uvchol sha’a bishlomecha.",
  "שָׁלוֹם רָב עַל יִשְׂרָאֵל עַמְּךָ תָּשִׂים לְעוֹלָם, כִּי אַתָּה הוּא מֶלֶךְ אָדוֹן לְכָל הַשָּׁלוֹם. וְטוֹב בְּעֵינֶיךָ לְבָרֵךְ אֶת עַמְּךָ יִשְׂרָאֵל בְּכָל עֵת וּבְכָל שָׁעָה בִּשְׁלוֹמֶךָ.", rows: ((5, 2, 4, 3, 3, 3, 4, 1), (5, 2, 4, 3, 3, 3, 4, 1)),
  note: [From Rosh Hashanah through Yom Kippur, continue on p. #folio-of("ten-days-shalom").],
  note-at: ("bishlomecha.", "בִּשְׁלוֹמֶךָ.", "tendays-shalom"))
#chatimah("Baruch ata Adonai, ham’varech et amo Yisra’el bashalom.",
  "בָּרוּךְ אַתָּה יְיָ, הַמְבָרֵךְ אֶת עַמּוֹ יִשְׂרָאֵל בַּשָּׁלוֹם.")
#v(if LPMODE { 0pt } else { 2pt })
#engn(translates: (1, 2), "Grant abundant peace to Your people Israel forever, for You are the Source of all peace. May it be good in Your eyes to bless Your people Israel, in every season and at every hour, with Your peace. Blessed are You, Eternal One, who blesses Your people Israel with peace.",
  [#emph[Shalom Rav] is the form of the blessing for peace said in the evening; the morning service uses the longer #emph[Sim Shalom] (Isserles on Shulchan Arukh, Orach Chayim 127:2). #emph[Shalom] comes from a root meaning whole. Peace is the last request of every Amidah.])
#if not LPMODE { v(1pt) }

// ===================== CLOSING · Elohai N’tzor =====================
#startprayer("Elohai N’tzor", "אֱלֹהַי נְצוֹר", sec: "Amidah", id: "amidah.elohai-ntzor@shabbat-maariv")
#if not LPMODE { v(-4pt) }
#fit(if LPMODE {1} else {0.86}, gap: if LPMODE {none} else {5pt})[
#stanza("Elohai, n’tzor l’shoni mera, usfatai midaber mirma, v’limkal’lai nafshi tidom, v’nafshi ke’afar lakol tihyeh. P’tach libi b’toratecha, uvmitzvotecha tirdof nafshi.",
  "אֱלֹהַי, נְצוֹר לְשׁוֹנִי מֵרָע, וּשְׂפָתַי מִדַּבֵּר מִרְמָה, וְלִמְקַלְלַי נַפְשִׁי תִדּוֹם, וְנַפְשִׁי כֶּעָפָר לַכֹּל תִּהְיֶה. פְּתַח לִבִּי בְּתוֹרָתֶךָ, וּבְמִצְוֹתֶיךָ תִּרְדֹּף נַפְשִׁי.")
#eng(translates: 1, "My God, guard my tongue from evil and my lips from speaking deceit. To those who curse me, let my soul stay silent; let my soul be humble as the dust before all. Open my heart to Your Torah, that my soul may pursue Your mitzvot.")
]
#if not LPMODE { pagebreak() }
#fit(if LPMODE {1} else {0.92}, gap: if LPMODE {none} else {7pt})[
#stanza("V’chol hachosh’vim alai ra’a, m’hera hafer atzatam v’kalkel machashavtam. Aseh l’ma’an sh’mecha, aseh l’ma’an y’minecha, aseh l’ma’an k’dushatecha, aseh l’ma’an toratecha. L’ma’an yechal’tzun y’didecha, hoshi’a y’mincha va’aneni.",
  "וְכֹל הַחוֹשְׁבִים עָלַי רָעָה, מְהֵרָה הָפֵר עֲצָתָם וְקַלְקֵל מַחֲשַׁבְתָּם. עֲשֵׂה לְמַעַן שְׁמֶךָ, עֲשֵׂה לְמַעַן יְמִינֶךָ, עֲשֵׂה לְמַעַן קְדֻשָּׁתֶךָ, עֲשֵׂה לְמַעַן תּוֹרָתֶךָ. לְמַעַן יֵחָלְצוּן יְדִידֶיךָ, הוֹשִׁיעָה יְמִינְךָ וַעֲנֵנִי.")
#eng(translates: 2, "And all who plan evil against me, quickly undo their designs and unravel their schemes. Act for the sake of Your Name; act for the sake of Your right hand; act for the sake of Your holiness; act for the sake of Your Torah. That those You love may be freed, let Your right hand save. Answer me.")
#if not LPMODE { v(4pt) }
#stanza("Yihyu l’ratzon imrei fi v’hegyon libi l’fanecha, Adonai tzuri v’go’ali.",
  "יִהְיוּ לְרָצוֹן אִמְרֵי פִי וְהֶגְיוֹן לִבִּי לְפָנֶיךָ, יְיָ צוּרִי וְגוֹאֲלִי.")
#eng(translates: 3, "May the words of my mouth and the meditation of my heart be acceptable before You, Eternal One, my Rock and my Redeemer.")
#if LPMODE { v(14pt) } else { v(1fr) }
#dorn()
#v(7pt)
#rubric("Here we add our own prayers, in silence.", display: text(size: 13pt, fill: MUT)[Here we add our own prayers, in silence.])
#v(7pt)
#dorn()
#if LPMODE { v(14pt) } else { v(1fr) }
#stanza("°Oseh shalom bimromav, hu ya’aseh shalom aleinu, v’al kol Yisra’el, v’al kol yosh’vei tevel, v’imru: Amen.",
  "עוֹשֶׂה שָׁלוֹם בִּמְרוֹמָיו, הוּא יַעֲשֶׂה שָׁלוֹם עָלֵינוּ, וְעַל כָּל יִשְׂרָאֵל, וְעַל כָּל יוֹשְׁבֵי תֵבֵל, וְאִמְרוּ אָמֵן.", rows: ((3, 4, 3, 6), (3, 4, 3, 6)))
#engn(translates: 4, "°May the One who makes peace in the high places make peace for us, for all Israel, and for all who dwell on earth, and say: Amen.",
  [The Amidah closes with the private prayer of one sage, Mar son of Ravina (Berakhot 17a). From Rosh Hashanah through Yom Kippur, say #emph[Oseh haShalom], #hb("עוֹשֶׂה הַשָּׁלוֹם", size: 9.5pt), “who makes the peace.”])
#rubric([The shaliach tzibur resumes at Vayechulu, p. #folio-of("amidah.vayechulu@shabbat-maariv").])
]



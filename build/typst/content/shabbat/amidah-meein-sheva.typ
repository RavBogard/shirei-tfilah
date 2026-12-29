#import "../../book.typ": *
#submark("Me’ein Sheva", id: "amidah.meein-sheva@shabbat-maariv", sec: "Amidah", titled-above: true)
#pagebreak(weak: true)
#fit(1.0, gap: 11pt)[
#stanza("Baruch ata Adonai Eloheinu ve’lohei imoteinu va’avoteinu, Elohei Sara, Elohei Rivka, Elohei Le’a, ve’lohei Rachel, Elohei Bilha, ve’lohei Zilpa; Elohei Avraham, Elohei Yitzchak, ve’lohei Ya’akov, ha’El hagadol hagibor v’hanora, El elyon koneh shamayim va’aretz.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, אֱלֹהֵי שָׂרָה אֱלֹהֵי רִבְקָה אֱלֹהֵי לֵאָה וֵאלֹהֵי רָחֵל אֱלֹהֵי בִּלְהָה וֵאלֹהֵי זִלְפָּה, אֱלֹהֵי אַבְרָהָם אֱלֹהֵי יִצְחָק וֵאלֹהֵי יַעֲקֹב, הָאֵל הַגָּדוֹל הַגִּבּוֹר וְהַנּוֹרָא, אֵל עֶלְיוֹן קוֹנֵה שָׁמַיִם וָאָרֶץ.", label:"The Opening · Shaliach tzibur")
#v(0.25fr)
#eng(translates: 1, "Blessed are You, Eternal our God, God of our ancestors: God of Sarah, God of Rebecca, God of Leah, God of Rachel, God of Bilhah, and God of Zilpah; God of Abraham, God of Isaac, and God of Jacob; the great, the mighty, the awesome; God Most High, maker of heaven and earth.")
#if not LPMODE {
  v(1fr)
  dorn()
  v(4pt)
  align(center, text(size: 10.5pt, style: "italic", fill: MUT)[Turn the page: everyone sings Magen Avot.])
}
#v(1fr)
#pagebreak()
#stanza("Magen imahot v’avot bidvaro, m’chayeh hakol/meitim b’ma’amaro, ha’El hakadosh she’ein kamohu, hameniach l’amo b’yom Shabbat kodsho, ki vam ratza l’haniach lahem. L’fanav na’avod b’yir’a vafachad, v’nodeh lishmo b’chol yom tamid me’ein hab’rachot. El hahoda’ot, Adon hashalom, m’kadesh haShabbat umvarech sh’vi’i, umeniach bikdusha l’am m’dush’nei oneg, zecher l’ma’aseh v’reshit.",
  "מָגֵן אִמָּהוֹת וְאָבוֹת בִּדְבָרוֹ, מְחַיֵּה הַכֹּל/מֵתִים בְּמַאֲמָרוֹ, הָאֵל הַקָּדוֹשׁ שֶׁאֵין כָּמוֹהוּ, הַמֵּנִיחַ לְעַמּוֹ בְּיוֹם שַׁבַּת קָדְשׁוֹ, כִּי בָם רָצָה לְהָנִיחַ לָהֶם. לְפָנָיו נַעֲבוֹד בְּיִרְאָה וָפַחַד, וְנוֹדֶה לִשְׁמוֹ בְּכָל יוֹם תָּמִיד מֵעֵין הַבְּרָכוֹת. אֵל הַהוֹדָאוֹת, אֲדוֹן הַשָּׁלוֹם, מְקַדֵּשׁ הַשַּׁבָּת וּמְבָרֵךְ שְׁבִיעִי, וּמֵנִיחַ בִּקְדֻשָּׁה לְעַם מְדֻשְּׁנֵי עֹנֶג, זֵכֶר לְמַעֲשֵׂה בְרֵאשִׁית.", rows: ((4, 3, 4, 2, 3, 5, 4, 5, 2, 2, 2, 2, 2, 2, 3, 3), (4, 3, 4, 2, 3, 5, 4, 5, 2, 2, 2, 2, 2, 2, 3, 3)),
  verses: ((4, 3), (4, 5, 5), (4, 7), (4, 4), (5, 3)),
  label:"Magen Avot · Everyone sings",
  note: tendays-melech-note("הַמֶּלֶךְ הַקָּדוֹשׁ", say: true), note-at: ("ha’El hakadosh", "הַקָּדוֹשׁ", "tendays-melech-magen"))
#if not LPMODE { v(3pt); dorn(); v(2pt) }
#fit(if LPMODE {1} else {0.91})[#eng(translates: 2, "Shield of our ancestors by a word; giving life to all / reviving the dead by a spoken promise. The Holy One beyond compare delights in this people and gives them rest on Shabbat. Before the Eternal we serve in awe and trembling, giving thanks to the Name every day, always: an echo of all the blessings. God of all gratitude, Source of peace, who hallows Shabbat and blesses the seventh day, giving rest in holiness to a people brimming with delight, a remembrance of creation.")]
#v(1fr)
#pagebreak()
#stanza(label: "Shaliach tzibur", "Eloheinu ve’lohei imoteinu va’avoteinu r’tzeh vimnuchateinu, kad’sheinu b’mitzvotecha v’ten chelkeinu b’toratecha, sab’einu mituvecha v’sam’cheinu bishu’atecha, v’taher libeinu l’ovd’cha be’emet, v’hanchileinu Adonai Eloheinu b’ahava uvratzon Shabbat kodshecha, v’yanuchu vah Yisra’el m’kad’shei sh’mecha.",
  "אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ רְצֵה בִמְנוּחָתֵנוּ, קַדְּשֵׁנוּ בְּמִצְוֹתֶיךָ וְתֵן חֶלְקֵנוּ בְּתוֹרָתֶךָ, שַׂבְּעֵנוּ מִטּוּבֶךָ וְשַׂמְּחֵנוּ בִּישׁוּעָתֶךָ, וְטַהֵר לִבֵּנוּ לְעָבְדְּךָ בֶּאֱמֶת, וְהַנְחִילֵנוּ יְיָ אֱלֹהֵינוּ בְּאַהֲבָה וּבְרָצוֹן שַׁבַּת קָדְשֶׁךָ, וְיָנוּחוּ בָהּ יִשְׂרָאֵל מְקַדְּשֵׁי שְׁמֶךָ.")
#chatimah("Baruch ata Adonai, m’kadesh haShabbat.",
  "בָּרוּךְ אַתָּה יְיָ, מְקַדֵּשׁ הַשַּׁבָּת.")
#v(0.25fr)
#engn(translates: (3, 4), "Our God and God of our ancestors, take pleasure in our rest. Make us holy through Your mitzvot and give us our portion in Your Torah; fill us with Your goodness, gladden us with Your saving help, and make our hearts pure to serve You in truth. In love and favor, Eternal our God, grant us Your holy Shabbat as our inheritance, and let Israel, who make Your Name holy, find rest in her. Blessed are You, Eternal One, who makes Shabbat holy.",
  [Me’ein Sheva, “an echo of the seven,” was added so that latecomers could finish their Amidah while the shaliach tzibur went on: the synagogues of the time stood in the fields, and lingering there after dark was dangerous (Shabbat 24b; Tur, Orach Chayim 268).])
#v(1fr)
]

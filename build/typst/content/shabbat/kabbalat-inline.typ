#import "../../book.typ": *
// ===================== YEDID NEFESH =====================
#startprayer("Yedid Nefesh", "יְדִיד נֶפֶשׁ", id: "kabbalat.yedid-nefesh@shabbat-maariv")
#fit(1.0, gap: 12pt)[
#v(0.5fr)
#stanza("Yedid nefesh, Av harachaman, m’shoch avdach el r’tzonach. Yarutz avdach k’mo ayal, yishtachaveh mul hadarach. Ki ye’erav lo y’didutach, minofet tzuf v’chol ta’am.",
  "יְדִיד נֶפֶשׁ, אָב הָרַחֲמָן, מְשֹׁךְ עַבְדָּךְ אֶל רְצוֹנָךְ. יָרוּץ עַבְדָּךְ כְּמוֹ אַיָּל, יִשְׁתַּחֲוֶה מוּל הֲדָרָךְ. כִּי יֶעֱרַב לוֹ יְדִידוּתָךְ, מִנֹּפֶת צוּף וְכָל טָעַם.", rows: ((4, 4, 4, 3, 4, 4), (4, 4, 4, 3, 4, 4)))
#v(0.3fr)
#engn(translates: 1, "Beloved of the soul, compassionate Source: draw me toward what You want of me. I would run like a deer to bow before Your splendor; Your love is sweeter to me than honey, than any taste.",
  [#emph[Av harachaman] is literally “compassionate father.” #emph[Rachamim], compassion, comes from #emph[rechem], womb. The poem is traditionally attributed to Elazar Azikri (1533–1600) of Tzfat, a town in the Galilee. Its four stanzas begin with the four letters of the divine Name.])
#v(0.9fr)
#stanza("Hadur, na’eh, ziv ha’olam, nafshi cholat ahavatach. Ana, El na, r’fa na lah, b’har’ot lah no’am zivach. Az titchazek v’titrape, v’hayta lach shifchat olam.",
  "הָדוּר, נָאֶה, זִיו הָעוֹלָם, נַפְשִׁי חוֹלַת אַהֲבָתָךְ. אָנָּא, אֵל נָא, רְפָא נָא לָהּ, בְּהַרְאוֹת לָהּ נֹעַם זִיוָךְ. אָז תִּתְחַזֵּק וְתִתְרַפֵּא, וְהָיְתָה לָךְ שִׁפְחַת עוֹלָם.", rows: ((4, 3, 6, 4, 3, 4), (4, 3, 6, 4, 3, 4)))
#v(0.3fr)
#eng(translates: 2, "Splendor and grace, radiance of the world: my soul is sick with love for You. Please, God, heal her by letting her glimpse the sweetness of Your light; then she will grow strong and be well, and be Yours forever.")
#v(0.9fr)
#pagebreak()   // two verses to a page, each with its English
#v(0.9fr)
#stanza("Vatik, yehemu rachamecha, v’chus na al ben ohavach. Ki zeh kameh nichsof nichsaf lir’ot b’tif’eret uzach. Ana, Eli, machmad libi, chusha na, v’al tit’alam.",
  "וָתִיק, יֶהֱמוּ רַחֲמֶיךָ, וְחוּס נָא עַל בֵּן אוֹהֲבָךְ. כִּי זֶה כַּמֶּה נִכְסֹף נִכְסַף לִרְאוֹת בְּתִפְאֶרֶת עֻזָּךְ. אָנָּא, אֵלִי, מַחְמַד לִבִּי, חוּשָׁה נָּא, וְאַל תִּתְעַלָּם.", rows: ((3, 5, 5, 3, 4, 4), (3, 5, 5, 3, 4, 4)))
#v(0.3fr)
#eng(translates: 3, "Timeless One, please let Your mercy stir; have compassion on the child who loves You. So long, so deeply I have ached to see the beauty of Your strength. Please, my God, my heart’s desire: hurry, and do not hide.")
#v(1fr)
#stanza("Higaleh na ufros, chaviv, alai et sukat sh’lomach. Ta’ir eretz mik’vodach, nagila v’nism’cha vach. Maher, ahuv, ki va mo’ed, v’choneni kimei olam.",
  "הִגָּלֵה נָא וּפְרֹשׂ, חָבִיב, עָלַי אֶת סֻכַּת שְׁלוֹמָךְ. תָּאִיר אֶרֶץ מִכְּבוֹדָךְ, נָגִילָה וְנִשְׂמְחָה בָךְ. מַהֵר, אָהוּב, כִּי בָא מוֹעֵד, וְחָנֵּנִי כִּימֵי עוֹלָם.", rows: ((4, 4, 3, 3, 5, 3), (4, 4, 3, 3, 5, 3)))
#v(0.3fr)
#eng(translates: 4, "Reveal Yourself, Beloved, and spread over me the shelter of Your peace. Let the earth shine with Your glory; we will delight and rejoice in You. Hurry, Beloved: the time has come; be gracious to me as in the days of old.")
#v(1.3fr)
]

// ===================== LIGHTING THE CANDLES =====================
#startprayer("Lighting the Candles", "הַדְלָקַת נֵרוֹת", id: "kabbalat.lighting-the-candles@shabbat-maariv")

#let _cv(..a, w: 1.7pt) = curve(stroke: (paint: GOLD, thickness: w, cap: "round", join: "round"), ..a)
#let _at(body) = place(top + left, body)
#let _candle(lean: 0pt) = box(width: 110pt, height: 330pt, {
  _at(_cv(curve.move((55pt + lean, 4pt)), curve.cubic((61pt + lean, 20pt), (72pt, 38pt), (55pt, 52pt)), curve.cubic((38pt, 38pt), (49pt + lean, 20pt), (55pt + lean, 4pt)), curve.close()))
  _at(_cv(w: 1.1pt, curve.move((55pt, 52pt)), curve.line((55pt, 62pt))))
  _at(_cv(curve.move((45pt, 64pt)), curve.line((45pt, 196pt))))
  _at(_cv(curve.move((65pt, 64pt)), curve.line((65pt, 196pt))))
  _at(_cv(curve.move((45pt, 64pt)), curve.cubic((48pt, 60pt), (62pt, 60pt), (65pt, 64pt))))
  _at(_cv(curve.move((33pt, 196pt)), curve.line((77pt, 196pt)), curve.cubic((76pt, 212pt), (66pt, 220pt), (60pt, 222pt)), curve.line((50pt, 222pt)), curve.cubic((44pt, 220pt), (34pt, 212pt), (33pt, 196pt))))
  _at(_cv(curve.move((50pt, 222pt)), curve.cubic((50pt, 232pt), (40pt, 236pt), (40pt, 246pt)), curve.cubic((40pt, 256pt), (50pt, 258pt), (51pt, 270pt)), curve.line((51pt, 286pt))))
  _at(_cv(curve.move((60pt, 222pt)), curve.cubic((60pt, 232pt), (70pt, 236pt), (70pt, 246pt)), curve.cubic((70pt, 256pt), (60pt, 258pt), (59pt, 270pt)), curve.line((59pt, 286pt))))
  _at(_cv(curve.move((51pt, 286pt)), curve.cubic((46pt, 300pt), (26pt, 304pt), (16pt, 314pt)), curve.cubic((30pt, 324pt), (80pt, 324pt), (94pt, 314pt)), curve.cubic((84pt, 304pt), (64pt, 300pt), (59pt, 286pt))))
  _at(_cv(w: 1.1pt, curve.move((16pt, 314pt)), curve.cubic((34pt, 306pt), (76pt, 306pt), (94pt, 314pt))))
})
#let _candles = scale(27%, reflow: true,
  box(width: 240pt, height: 330pt, { place(top + left, _candle(lean: -3pt)); place(top + left, dx: 130pt, _candle(lean: 3pt)) }))
#v(1fr)
#dline(ritual: [Traditionally the candles are lit first, and then the eyes are covered for the blessing.], size: 17pt, "Baruch ata Adonai, Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’tzivanu l’hadlik ner shel Shabbat.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְצִוָּנוּ לְהַדְלִיק נֵר שֶׁל שַׁבָּת.")
#v(2pt)
#dcenter[#engn-near(translates: 1, "Blessed are You, Eternal our God, Source of the universe, who calls us toward holiness as we kindle the lights of Shabbat.",
  [Lighting Shabbat candles is a rabbinic mitzvah, not one stated in the Torah. The Talmud, the classic collection of rabbinic teaching, says the Shabbat lamp comes before even the Hanukkah lamp and the Kiddush wine, because of #emph[shalom bayit], peace in the home (Shabbat 23b). The blessing is not in the Talmud; Maimonides sets it out as for any rabbinic mitzvah (Mishneh Torah, Shabbat 5:1). On a festival, the blessing ends #emph[ner shel Shabbat v’shel Yom Tov], #hb("נֵר שֶׁל שַׁבָּת וְשֶׁל יוֹם טוֹב", size: 10.5pt), “the lights of Shabbat and of the festival” (Shulchan Arukh, Orach Chayim 263:5). For Shehecheyanu on a first night, see p. #folio-of("seasonal.shehecheyanu@shabbat-maariv"). On Hanukkah, light the Hanukkah candles first, p. #folio-of("seasonal.hanukkah-candles@shabbat-maariv").])]
#v(1fr)
#align(center, _candles)
#teachpage(fresh: false, close: false, tail: 1fr, source: "Exodus 20:8 · Deuteronomy 5:12 · Shulchan Arukh, Orach Chayim 263:1")[Why two candles? The Torah gives the Ten Commandments twice. About Shabbat, one telling says #emph[zachor], “remember,” and the other says #emph[shamor], “keep.” One candle stands for each word. L’cha Dodi says the two were spoken as one.]

// ===================== SHALOM ALEICHEM =====================
#startprayer("Shalom Aleichem", "שָׁלוֹם עֲלֵיכֶם", newpage: true, id: "kabbalat.shalom-aleichem@shabbat-maariv")
#fit(1.0)[
#stanza("Shalom aleichem, malachei hasharet, malachei elyon, mimelech malchei ham’lachim, haKadosh baruch hu.",
  "שָׁלוֹם עֲלֵיכֶם, מַלְאֲכֵי הַשָּׁרֵת, מַלְאֲכֵי עֶלְיוֹן, מִמֶּלֶךְ מַלְכֵי הַמְּלָכִים, הַקָּדוֹשׁ בָּרוּךְ הוּא.", rows: ((2, 2, 2, 3, 3), (2, 2, 2, 3, 3)))
#stanza("Bo’achem l’shalom, malachei hashalom, malachei elyon, mimelech malchei ham’lachim, haKadosh baruch hu.",
  "בּוֹאֲכֶם לְשָׁלוֹם, מַלְאֲכֵי הַשָּׁלוֹם, מַלְאֲכֵי עֶלְיוֹן, מִמֶּלֶךְ מַלְכֵי הַמְּלָכִים, הַקָּדוֹשׁ בָּרוּךְ הוּא.", rows: ((2, 2, 2, 3, 3), (2, 2, 2, 3, 3)))
#stanza("Barchuni l’shalom, malachei hashalom, malachei elyon, mimelech malchei ham’lachim, haKadosh baruch hu.",
  "בָּרְכוּנִי לְשָׁלוֹם, מַלְאֲכֵי הַשָּׁלוֹם, מַלְאֲכֵי עֶלְיוֹן, מִמֶּלֶךְ מַלְכֵי הַמְּלָכִים, הַקָּדוֹשׁ בָּרוּךְ הוּא.", rows: ((2, 2, 2, 3, 3), (2, 2, 2, 3, 3)))
#stanza("Tzet’chem l’shalom, malachei hashalom, malachei elyon, mimelech malchei ham’lachim, haKadosh baruch hu.",
  "צֵאתְכֶם לְשָׁלוֹם, מַלְאֲכֵי הַשָּׁלוֹם, מַלְאֲכֵי עֶלְיוֹן, מִמֶּלֶךְ מַלְכֵי הַמְּלָכִים, הַקָּדוֹשׁ בָּרוּךְ הוּא.", rows: ((2, 2, 2, 3, 3), (2, 2, 2, 3, 3)))
#eng(translates: 1, "Peace be upon you, ministering angels, angels of the Most High, sent by the Holy One of blessing.")
#eng(translates: (2, 3), "Come in peace; bless me with peace.")
#engn(translates: 4, "And when you take your leave, go in peace, angels of peace.",
  [The Talmud tells of two angels who accompany a person home on Friday night. If the lamp is lit and the table is set, the good angel says, “May it be so next Shabbat,” and the other must answer #emph[Amen] (Shabbat 119b). The song’s author is unknown.])
]

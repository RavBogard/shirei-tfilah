#import "../../book.typ": *

// ===================== BAR’CHU =====================
#startprayer("Bar’chu", "בָּרְכוּ", sec: "Sh’ma & Its Blessings", id: "shma.barchu@shabbat-maariv")

#v(1fr)
#dorn()
#v(20pt)
#dline(call-response: true, size: 25pt, trsize: 15pt, "°Bar’chu et Adonai ham’vorach.",
  "בָּרְכוּ אֶת יְיָ הַמְבֹרָךְ.", label: "Shaliach tzibur · Leader")
#dcenter[#eng(translates: 1, "°Bless the Eternal, Source of blessing.")]
#v(32pt)
#dline(call-response: true, size: 25pt, trsize: 15pt, "°Baruch Adonai ham’vorach l’olam va’ed.",
  "בָּרוּךְ יְיָ הַמְבֹרָךְ לְעוֹלָם וָעֶד.", label: "All",
  display: ([#text(fill: if LPMODE { TRINK } else { GOLDD }, weight: "bold")[°Baruch Adonai ham’vorach l’olam va’ed.]], [#text(fill: if LPMODE { TWID } else { GOLDD }, weight: "bold")[°בָּרוּךְ יְיָ הַמְבֹרָךְ לְעוֹלָם וָעֶד.]]))
#dcenter[#engn(translates: 2, "°Blessed is the Eternal, Source of blessing, now and forever.",
  [The shaliach tzibur calls and the kahal (congregation) answers. The small circle (°) marks a customary bow. Bar’chu is one of the prayers that need a minyan of ten (Mishnah Megillah 4:3). The Talmud derives the rule from the verse “I will be made holy among the people of Israel” (Leviticus 22:32; Megillah 23b).])]
#v(6pt)
#rubric("The shaliach tzibur repeats the answer.", display: text(size: 10.5pt, fill: MUT)[The shaliach tzibur repeats the answer.])
#v(20pt)
#dorn()
#v(1.2fr)

// ===================== MA’ARIV ARAVIM =====================
#startprayer("Ma’ariv Aravim", "מַעֲרִיב עֲרָבִים", sec: "Sh’ma & Its Blessings", id: "shma.maariv-aravim@shabbat-maariv")
#fit(0.96)[
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, asher bidvaro ma’ariv aravim, b’chochma poteach sh’arim, uvitvuna m’shaneh itim umachalif et haz’manim, umsader et hakochavim b’mishm’roteihem baraki’a kirtzono.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר בִּדְבָרוֹ מַעֲרִיב עֲרָבִים בְּחָכְמָה פּוֹתֵחַ שְׁעָרִים וּבִתְבוּנָה מְשַׁנֶּה עִתִּים וּמַחֲלִיף אֶת־הַזְּמַנִּים וּמְסַדֵּר אֶת־הַכּוֹכָבִים בְּמִשְׁמְרוֹתֵיהֶם בָּרָקִיעַ כִּרְצוֹנוֹ.")
#stanza("Borei yom valayla, golel or mip’nei choshech v’choshech mip’nei or, uma’avir yom umevi layla, umavdil bein yom uvein layla, Adonai tz’va’ot sh’mo.",
  "בּוֹרֵא יוֹם וָלָיְלָה, גּוֹלֵל אוֹר מִפְּנֵי חֹשֶׁךְ וְחֹשֶׁךְ מִפְּנֵי אוֹר, וּמַעֲבִיר יוֹם וּמֵבִיא לָיְלָה, וּמַבְדִּיל בֵּין יוֹם וּבֵין לָיְלָה, יְיָ צְבָאוֹת שְׁמוֹ.")
#keeptail[
#stanza("El chai v’kayam tamid yimloch aleinu l’olam va’ed.",
  "אֵל חַי וְקַיָּם תָּמִיד יִמְלֹךְ עָלֵינוּ לְעוֹלָם וָעֶד.")
#chatimah("Baruch ata Adonai, hama’ariv aravim.",
  "בָּרוּךְ אַתָּה יְיָ, הַמַּעֲרִיב עֲרָבִים.")
]
#eng(translates: 1, "Blessed are You, Eternal our God, Source of the universe, who brings on evening with a word. Wisdom opens the gates of the sky; understanding turns the seasons, setting the stars in their courses across the dome of the heavens.")
#eng(translates: 2, "Day becomes night, light rolling away before darkness and darkness before light, as day passes and night comes on, a line drawn between them. Source of all being is the Name of the Holy One.")
#engn(translates: (3, 4), "Living and enduring God, unchanging through all time: hold us, now and forever. Blessed are You, Eternal One, who brings on the evening.",
  [The first of the two blessings before the evening Sh’ma. It praises God for the change from day to night, and it speaks in the present tense, of something that happens every evening.])
]

// ===================== AHAVAT OLAM =====================
#startprayer("Ahavat Olam", "אַהֲבַת עוֹלָם", sec: "Sh’ma & Its Blessings", id: "shma.ahavat-olam@shabbat-maariv")
#stanza("Ahavat olam beit Yisra’el am’cha ahavta, Torah umitzvot, chukim umishpatim otanu limadta.",
  "אַהֲבַת עוֹלָם בֵּית יִשְׂרָאֵל עַמְּךָ אָהָבְתָּ, תּוֹרָה וּמִצְוֹת, חֻקִּים וּמִשְׁפָּטִים אוֹתָנוּ לִמַּדְתָּ.")
#stanza("Al ken Adonai Eloheinu b’shochveinu uvkumeinu nasiach b’chukecha, v’nismach b’divrei Toratecha uvmitzvotecha l’olam va’ed.",
  "עַל כֵּן יְיָ אֱלֹהֵינוּ בְּשָׁכְבֵנוּ וּבְקוּמֵנוּ נָשִׂיחַ בְּחֻקֶּיךָ, וְנִשְׂמַח בְּדִבְרֵי תוֹרָתֶךָ וּבְמִצְוֹתֶיךָ לְעוֹלָם וָעֶד.")
#keeptail[
#stanza("Ki hem chayeinu v’orech yameinu, uvahem nehgeh yomam valayla. V’ahavatcha al tasir mimenu l’olamim.",
  "כִּי הֵם חַיֵּינוּ וְאֹרֶךְ יָמֵינוּ, וּבָהֶם נֶהְגֶּה יוֹמָם וָלָיְלָה. וְאַהֲבָתְךָ אַל תָּסִיר מִמֶּנּוּ לְעוֹלָמִים.")
#chatimah("Baruch ata Adonai, ohev amo Yisra’el.",
  "בָּרוּךְ אַתָּה יְיָ, אוֹהֵב עַמּוֹ יִשְׂרָאֵל.")
]
#eng(translates: 1, "With everlasting love You have loved the house of Israel, Your people, teaching us Torah and mitzvot, the obligations and just ways that bind us to one another.")
#eng(translates: 2, "And so, lying down and rising up, we will speak of what You ask of us and delight in the words of Your Torah, bound to those who came before us, to those beside us, and most of all to those still to come.")
#engn(translates: (3, 4), "For they are our life and the length of our days; on them we will meditate day and night. May Your love never leave us. Blessed are You, Eternal One, who loves Your people Israel.",
  [The second blessing before the Sh’ma. It names the giving of Torah as an act of love, and it comes directly before the Sh’ma’s command to love God.])

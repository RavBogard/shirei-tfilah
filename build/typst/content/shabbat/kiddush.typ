#import "../../book.typ": *
// (2026-07-07 re-pagination) Kiddush is chanted with the cup in hand (music
// critique M-4): it must sit on a single open spread, never across a physical
// page turn. SPREAD-2 (2026-07-12): the verso start is now carried by the
// manifest `spread: true` flag on "Kiddush" (editions/shabbat-maariv.typ), which
// makes startprayer emit pagebreak(to:"even"). The hand-placed break was migrated
// into the flag so the invariant is gate-enforced (check_spread.py), not manual.
#startprayer("Kiddush", "קִדּוּשׁ", sec: "Concluding", id: "seasonal.kiddush@shabbat-maariv")
#fit(if LPMODE {0.93} else {0.86}, gap: if LPMODE {6pt} else {4.2pt})[

// M13 RESTORED 2026-07-30 (Daniel), after being struck 2026-07-05. The strike
// rejected BOTH proposed labels; the 2026-07-30 one-person exception reopened only
// the *one cup, raised, blesses us all* alternate, and the page argues against that
// one — the rubric above and the rail caption both already say the cup is lifted, so
// it would have been the page's third saying of it. This label is the other one: in
// register, needing no exception, sourced to the Rema (SA OC 271:10 — looking at the
// candlelight during Kiddush), and the only thing on the page nobody announces.
// Evening back matter ONLY, by ruling: it is false at the Shabbat-day Kiddush
// (candles long out) and at Havdalah (its own flame, a different practice), which is
// what keeps it from sweeping the other four cup printings.

// ===================== VAYECHULU · Genesis 2:1-3 =====================
#rubric([In synagogue Kiddush is said here; at home, before the meal. Genesis 1:31–2:3.])
#v(2pt)
#ts("Vay’hi erev vay’hi voker, yom hashishi.",
  "וַֽיְהִי־עֶ֥רֶב וַֽיְהִי־בֹ֖קֶר י֥וֹם הַשִּׁשִּֽׁי׃", rows: if LPMODE { ((4, 2), (2, 2)) } else { ((6,), (4,)) }, label: "At home, begin here", label-tab: true)
#eng(translates: 1, "And there was evening, and there was morning: the sixth day.")
#v(3pt)
#ts("Vay’chulu hashamayim v’ha’aretz v’chol tz’va’am.",
  "וַיְכֻלּ֛וּ הַשָּׁמַ֥יִם וְהָאָ֖רֶץ וְכׇל־צְבָאָֽם׃", rows: ((3, 2), (3, 1)), label: "Vayechulu")
#if not LPMODE { v(4pt) }
#ts("Vay’chal Elohim bayom hash’vi’i m’lachto asher asa, vayishbot bayom hash’vi’i mikol m’lachto asher asa.",
  "וַיְכַ֤ל אֱלֹהִים֙ בַּיּ֣וֹם הַשְּׁבִיעִ֔י מְלַאכְתּ֖וֹ אֲשֶׁ֣ר עָשָׂ֑ה וַיִּשְׁבֹּת֙ בַּיּ֣וֹם הַשְּׁבִיעִ֔י מִכׇּל־מְלַאכְתּ֖וֹ אֲשֶׁ֥ר עָשָֽׂה׃", rows: ((4, 3, 3, 4), (4, 3, 3, 3)))
#if not LPMODE { v(4pt) }
#ts("Vay’varech Elohim et yom hash’vi’i vay’kadesh oto, ki vo shavat mikol m’lachto asher bara Elohim la’asot.",
  "וַיְבָ֤רֶךְ אֱלֹהִים֙ אֶת־י֣וֹם הַשְּׁבִיעִ֔י וַיְקַדֵּ֖שׁ אֹת֑וֹ כִּ֣י ב֤וֹ שָׁבַת֙ מִכׇּל־מְלַאכְתּ֔וֹ אֲשֶׁר־בָּרָ֥א אֱלֹהִ֖ים לַעֲשֽׂוֹת׃", rows: ((5, 2, 5, 4), (4, 2, 4, 3)))
#engn(translates: (2, 4), "The heavens and the earth were finished, and all their vast array. On the seventh day God completed the work that had been made, and rested on the seventh day from all the work. And God blessed the seventh day and made it holy, because on it God rested from all the work of creation.",
  [The Vayechulu verses are said three times on Friday night: in the Amidah, after it, and at home over the cup. Kiddush means “sanctification.” The Sages, the rabbis of the Talmud, taught that Shabbat is to be remembered over wine (Pesachim 106a). The blessing gives the Torah’s two reasons for Shabbat, creation (Exodus 20:11) and the Exodus (Deuteronomy 5:15). Traditionally the cup is lifted, and some look at the Shabbat candles as the blessing begins (Shulchan Arukh, Orach Chayim 271:10). On the first nights of Pesach, Kiddush is traditionally said only at the Seder, not in synagogue (Orach Chayim 487:2).])

// ===================== BOREI P’RI HAGAFEN =====================
// R-0803-458(2): mark re-seated onto the line it governs (was a standalone gutter call).

#v(3pt)
#rubric([On a festival day, but not its intermediate days, turn to p. #folio-of("seasonal.festival-kiddush@shabbat-maariv") for the blessing over wine.])
#v(1fr)
#let _wine = [
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, borei p’ri hagafen.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, בּוֹרֵא פְּרִי הַגָּפֶן.", rows: ((3, 3, 3), (3, 3, 3)), label: "In synagogue, begin here", label-tab: true)
#fit(if LPMODE {1} else {1.09})[#eng(translates: 5, "Blessed are You, Eternal our God, Source of the universe, Creator of the fruit of the vine.")]
]
#if LPMODE { _wine } else { block(width: 100%, fill: rgb("#f3e8d2"), inset: (x: 12pt, y: 9pt), _wine) }
]
#fit(if LPMODE {0.98} else {0.94}, gap: if LPMODE {11pt} else {8pt})[
#pagebreak(weak: true)

// ===================== THE SANCTIFICATION OF THE DAY =====================
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’ratza vanu, v’Shabbat kodsho b’ahava uvratzon hinchilanu, zikaron l’ma’aseh v’reshit.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְרָצָה בָנוּ, וְשַׁבַּת קָדְשׁוֹ בְּאַהֲבָה וּבְרָצוֹן הִנְחִילָנוּ, זִכָּרוֹן לְמַעֲשֵׂה בְרֵאשִׁית.", rows: ((3, 3, 3, 2, 2, 3, 3), (3, 3, 3, 2, 2, 3, 3)), label: "Sanctifying the day")
#eng(translates: 6, "Blessed are You, Eternal our God, Source of the universe: You have made us holy with Your mitzvot and taken delight in us. In love and favor You have given us Your holy Shabbat as an inheritance, a remembrance of the work of creation.")
#stanza("Ki hu yom t’chila l’mikra’ei kodesh, zecher litzi’at Mitzrayim.",
  "כִּי הוּא יוֹם תְּחִלָּה לְמִקְרָאֵי קֹדֶשׁ, זֵכֶר לִיצִיאַת מִצְרָיִם.", rows: ((4, 2, 3), (4, 2, 3)))
#eng(translates: 7, "It is the first of our sacred days, a remembrance of the going-out from Egypt.")
#keeptail[
#stanza("Ki vanu vacharta v’otanu kidashta mikol ha’amim, v’Shabbat kodsh’cha b’ahava uvratzon hinchaltanu.",
  "כִּי בָנוּ בָחַרְתָּ וְאוֹתָנוּ קִדַּשְׁתָּ מִכָּל הָעַמִּים, וְשַׁבַּת קָדְשְׁךָ בְּאַהֲבָה וּבְרָצוֹן הִנְחַלְתָּנוּ.", rows: ((3, 4, 2, 3), (3, 4, 2, 3)))
#chatimah("Baruch ata Adonai, m’kadesh haShabbat.",
  "בָּרוּךְ אַתָּה יְיָ, מְקַדֵּשׁ הַשַּׁבָּת.")
]
#eng(translates: (8, 9), "You chose us from among all peoples and made us holy, and in love and favor You have given us Your holy Shabbat. Blessed are You, Eternal One, who makes Shabbat holy.")

// ===================== HAMOTZI =====================
#let _before-aleinu = [*Before Aleinu* we may turn to p. #folio-of("concluding.mi-shebeirach-healing@shabbat-maariv") for Mi Shebeirach, the prayer for healing. From the second night of Pesach until the night before Shavuot begins we count the Omer (p. #folio-of("seasonal.counting-the-omer@shabbat-maariv")).]
#rubric(note: _before-aleinu, display: [In synagogue we continue with Aleinu, p. #folio-of("concluding.aleinu@shabbat-maariv").#footnote(_before-aleinu)], [In synagogue we continue with Aleinu, p. #folio-of("concluding.aleinu@shabbat-maariv").])
#if LPMODE { lp-direction(_before-aleinu) }   // large print sets the plain rubric, so the turns are printed here
#if not LPMODE { v(3pt) }
#xref-anchor("seasonal.hamotzi@shabbat-maariv")
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, hamotzi lechem min ha’aretz.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, הַמּוֹצִיא לֶחֶם מִן הָאָרֶץ.", rows: ((3, 3, 4), (3, 3, 4)), label: "Blessing over the bread · at the table")
#eng(translates: 10, "Blessed are You, Eternal our God, Source of the universe, who brings forth bread from the earth.")
]

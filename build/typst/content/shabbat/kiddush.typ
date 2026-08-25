#import "../../book.typ": *
// (2026-07-07 re-pagination) Kiddush is chanted with the cup in hand (music
// critique M-4): it must sit on a single open spread, never across a physical
// page turn. SPREAD-2 (2026-07-12): the verso start is now carried by the
// manifest `spread: true` flag on "Kiddush" (editions/shabbat-maariv.typ), which
// makes startprayer emit pagebreak(to:"even"). The hand-placed break was migrated
// into the flag so the invariant is gate-enforced (check_spread.py), not manual.
#startprayer("Kiddush", "קִדּוּשׁ", sec: "Seasonal & Kiddush", newpage: true, id: "seasonal.kiddush@shabbat-maariv")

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
#rubric([Genesis 2:1–3.])
#ts("Vay’chulu hashamayim v’ha’aretz v’chol tz’va’am.",
  "וַיְכֻלּ֛וּ הַשָּׁמַ֥יִם וְהָאָ֖רֶץ וְכׇל־צְבָאָֽם׃", label: "Vayechulu")
#ts("Vay’chal Elohim bayom hash’vi’i m’lachto asher asa, vayishbot bayom hash’vi’i mikol m’lachto asher asa.",
  "וַיְכַ֤ל אֱלֹהִים֙ בַּיּ֣וֹם הַשְּׁבִיעִ֔י מְלַאכְתּ֖וֹ אֲשֶׁ֣ר עָשָׂ֑ה וַיִּשְׁבֹּת֙ בַּיּ֣וֹם הַשְּׁבִיעִ֔י מִכׇּל־מְלַאכְתּ֖וֹ אֲשֶׁ֥ר עָשָֽׂה׃")
#ts("Vay’varech Elohim et yom hash’vi’i vay’kadesh oto, ki vo shavat mikol m’lachto asher bara Elohim la’asot.",
  "וַיְבָ֤רֶךְ אֱלֹהִים֙ אֶת־י֣וֹם הַשְּׁבִיעִ֔י וַיְקַדֵּ֖שׁ אֹת֑וֹ כִּ֣י ב֤וֹ שָׁבַת֙ מִכׇּל־מְלַאכְתּ֔וֹ אֲשֶׁר־בָּרָ֥א אֱלֹהִ֖ים לַעֲשֽׂוֹת׃")
#engn("The heavens and the earth were finished, and all their vast array. On the seventh day God completed the work that had been made, and rested on the seventh day from all the work. And God blessed the seventh day and made it holy, because on it God rested from all the work of creation.",
  [These three verses are the Torah’s own account of the first Shabbat (Genesis 2:1–3); Friday night says them three times — in the Amidah, standing together, and here over the cup.])

// ===================== BOREI P’RI HAGAFEN =====================
// R-0803-458(2): mark re-seated onto the line it governs (was a standalone gutter call).
#stanza(ritual: [some watch the candlelight through the wine], "Baruch ata Adonai, Eloheinu melech ha’olam, borei p’ri hagafen.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, בּוֹרֵא פְּרִי הַגָּפֶן.", label: "Blessing over the wine")
#eng("Blessed are You, Eternal our God, Source of the universe, who creates the fruit of the vine.")

// ===================== THE SANCTIFICATION OF THE DAY =====================
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’ratza vanu, v’Shabbat kodsho b’ahava uvratzon hinchilanu, zikaron l’ma’asei v’reishit.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְרָצָה בָנוּ, וְשַׁבַּת קָדְשׁוֹ בְּאַהֲבָה וּבְרָצוֹן הִנְחִילָנוּ, זִכָּרוֹן לְמַעֲשֵׂה בְרֵאשִׁית.", label: "Sanctifying the day")
#stanza("Ki hu yom t’chila l’mikra’ei kodesh, zecher litzi’at mitzrayim.",
  "כִּי הוּא יוֹם תְּחִלָּה לְמִקְרָאֵי קֹדֶשׁ, זֵכֶר לִיצִיאַת מִצְרָיִם.")
#chatimah("Ki vanu vacharta v’otanu kidashta mikol ha’amim, v’Shabbat kodsh’cha b’ahava uvratzon hinchaltanu. Baruch ata Adonai, m’kadesh haShabbat.",
  "כִּי בָנוּ בָחַרְתָּ וְאוֹתָנוּ קִדַּשְׁתָּ מִכָּל הָעַמִּים וְשַׁבַּת קָדְשְׁךָ בְּאַהֲבָה וּבְרָצוֹן הִנְחַלְתָּנוּ. בָּרוּךְ אַתָּה יְיָ, מְקַדֵּשׁ הַשַּׁבָּת.")
#engn("Blessed are You, Eternal our God, Source of the universe: You have made us holy with Your mitzvot and taken delight in us. In love and favor You have given us Your holy Shabbat as an inheritance — a remembrance of the work of creation. It is the first of our sacred days, a reminder of our going-out from Egypt. You chose us from among all peoples and made us holy, and in love and favor You have given us Your holy Shabbat. Blessed are You, Eternal One, who makes Shabbat holy.",
  [Kiddush means "sanctification": we do not merely welcome Shabbat — we declare it holy, aloud, over a full cup; the Sages taught to remember Shabbat over wine (Pesachim 106a). (And why does Kiddush live at the back of this book? Because its true home is a table: the oneg after the service is the heir of the very meal in the synagogue courtyard for which the synagogue Kiddush was first created.) Its blessing binds the two reasons the Torah gives for Shabbat — a remembrance of creation, and a reminder of the Exodus: the world made, and a people set free. And "chose us"? Many of us have flinched at it; we hear it not as rank but as task — every people is chosen for something, and this is ours: to keep this day.])

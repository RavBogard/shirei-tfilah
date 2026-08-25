#import "../../book.typ": *

// Movement IV · Amidah — from spec-amidah.md; Adonai S'fatai/Avot/G'vurot/Avodah/Modim/Elohai N'tzor reused from evening amidah-silent.typ. GOLD: Amidah K'dushah responses (SH-40) + Oseh Shalom (SH-31); all other seals non-gold.

#startprayer("Adonai S’fatai", unit: "We Open Our Lips", "אֲדֹנָי שְׂפָתַי", sec: "Amidah", id: "amidah.we-open-our-lips@shabbat-maariv")
#stanza("Adonai, s’fatai tiftach, ufi yagid t’hilatecha.",
  "אֲדֹנָי שְׂפָתַי תִּפְתָּח, וּפִי יַגִּיד תְּהִלָּתֶךָ.")
#v(1pt)
#text(size:9.5pt, style:"italic", fill:rgb("#2e2c26"))[You, open my lips — and my mouth will speak Your praise.#footnote[A single verse from Psalm 51 is the doorway into the Amidah. Before we ask for anything, we ask only for the ability to pray at all — a reminder that even our words are a gift we receive before we offer them.]#footnote[Some of us step in and stand feet together — one single foot, like the angels of Ezekiel’s vision — and bow four times across the prayer: knees bending at #emph[Baruch], body bowing at #emph[ata], standing straight again before the Name. At Modim, head and body bow together, "like a reed." Inherited choreography, freely offered — stand in this prayer however your body stands.]]
#v(4pt)

#startprayer("Avot v’Imahot", "אָבוֹת וְאִמָּהוֹת", sec: "Amidah", id: "amidah.avot-vimahot@shabbat-maariv")
#stanza("Baruch ata Adonai, Eloheinu ve’lohei avoteinu v’imoteinu,",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ וֵאלֹהֵי אֲבוֹתֵינוּ וְאִמּוֹתֵינוּ,")
#stanza("Elohei Avraham, Elohei Yitzchak, ve’lohei Ya’akov;",
  "אֱלֹהֵי אַבְרָהָם, אֱלֹהֵי יִצְחָק, וֵאלֹהֵי יַעֲקֹב;")
#stanza("Elohei Sara, Elohei Rivka, Elohei Le’a, Elohei Rachel, Elohei Bilha, ve’lohei Zilpa.",
  "אֱלֹהֵי שָׂרָה, אֱלֹהֵי רִבְקָה, אֱלֹהֵי לֵאָה, אֱלֹהֵי רָחֵל, אֱלֹהֵי בִּלְהָה, וֵאלֹהֵי זִלְפָּה.")
#stanza("Ha’El hagadol hagibor v’hanora, El elyon, gomel chasadim tovim, v’koneh hakol, v’zocher chasdei avot v’imahot, umevi go’el livnei v’neihem l’ma’an sh’mo b’ahava.",
  "הָאֵל הַגָּדוֹל הַגִּבּוֹר וְהַנּוֹרָא, אֵל עֶלְיוֹן, גּוֹמֵל חֲסָדִים טוֹבִים, וְקוֹנֵה הַכֹּל, וְזוֹכֵר חַסְדֵי אָבוֹת וְאִמָּהוֹת, וּמֵבִיא גוֹאֵל לִבְנֵי בְנֵיהֶם לְמַעַן שְׁמוֹ בְּאַהֲבָה.")
#seasonmark[Ten Days — Rosh Hashanah through Yom Kippur: Zochreinu, see p. #folio-of("seasonal.remember-us-for-life@shabbat-shacharit")]
#stanza("Melech ozer umoshi’a umagen. Baruch ata Adonai, magen Avraham v’ezrat Sara.",
  "מֶלֶךְ עוֹזֵר וּמוֹשִׁיעַ וּמָגֵן. בָּרוּךְ אַתָּה יְיָ, מָגֵן אַבְרָהָם וְעֶזְרַת שָׂרָה.")
#eng("Blessed are You, Eternal our God, God of our ancestors — God of Abraham, God of Isaac, and God of Jacob; God of Sarah, God of Rebecca, God of Leah, God of Rachel, God of Bilhah, and God of Zilpah.")
// variant: 'redemption' for go'el — de-messianizing kept + disclosed per R-0803-316, same ruled move as ben Yishai (lcha-dodi.typ:44).
#eng("Great, mighty, and awesome God, God most high, who acts with love, who creates all, who remembers the faithfulness of our ancestors, and who lovingly brings redemption to their children’s children for the sake of Your name.")
#engn("You are our help, our rescue, our shield. Blessed are You, Eternal One, shield of Abraham and help of Sarah.",
  [The oldest layer of this blessing names only the patriarchs; egalitarian siddurim add the four matriarchs, and here we go further, reclaiming Bilhah and Zilpah — the enslaved women (Genesis 30) whose children became four of the twelve tribes but whom the tradition long left unnamed. To speak their names is to insist that the covenant runs through them too.])

#startprayer("G’vurot", "גְּבוּרוֹת", sec: "Amidah", id: "amidah.gvurot@shabbat-maariv")
// אֲדֹנָי in "l'olam Adonai" is the received text (not the Name) — conscious exception to the יְיָ rule. Logged 2026-07-08.
#stanza("Ata gibor l’olam Adonai, m’chayeh hakol/meitim ata, rav l’hoshi’a.",
  "אַתָּה גִּבּוֹר לְעוֹלָם אֲדֹנָי, מְחַיֵּה הַכֹּל/מֵתִים אַתָּה, רַב לְהוֹשִׁיעַ.")
#seasonal("In winter", "mashiv haruach umorid hagashem", "מַשִּׁיב הָרוּחַ וּמוֹרִיד הַגֶּשֶׁם", "You cause the wind to blow and the rain to fall.")
#seasonal("From Pesach through Sukkot", "morid hatal", "מוֹרִיד הַטָּל", "You cause the dew to fall.")
#stanza("M’chalkel chayim b’chesed, m’chayeh hakol/meitim b’rachamim rabim, somech nof’lim, v’rofe cholim, umatir asurim, umkayem emunato lishenei afar. Mi chamocha ba’al g’vurot, umi domeh lach, melech memit umchayeh umatzmi’ach y’shu’a.",
  "מְכַלְכֵּל חַיִּים בְּחֶסֶד, מְחַיֵּה הַכֹּל/מֵתִים בְּרַחֲמִים רַבִּים, סוֹמֵךְ נוֹפְלִים, וְרוֹפֵא חוֹלִים, וּמַתִּיר אֲסוּרִים, וּמְקַיֵּם אֱמוּנָתוֹ לִישֵׁנֵי עָפָר. מִי כָמוֹךָ בַּעַל גְּבוּרוֹת, וּמִי דּוֹמֶה לָּךְ, מֶלֶךְ מֵמִית וּמְחַיֶּה וּמַצְמִיחַ יְשׁוּעָה.")
#seasonmark[Ten Days: Mi Chamocha av harachamim]
#stanza("V’ne’eman ata l’hachayot hakol/meitim. Baruch ata Adonai, m’chayeh hakol/hameitim.",
  "וְנֶאֱמָן אַתָּה לְהַחֲיוֹת הַכֹּל/מֵתִים. בָּרוּךְ אַתָּה יְיָ, מְחַיֵּה הַכֹּל/הַמֵּתִים.")
#eng("You are forever mighty; You give life to all / revive the dead, and Your saving power is great. You sustain the living with love, giving life to all / reviving the dead with great compassion; You hold up the falling, heal the sick, free the captive, and keep faith with those who sleep in the dust.")
#engn("Who is like You, Source of all power? Who can compare — You who bring death and life, and make rescue blossom? You are faithful to give life to all / to revive the dead. Blessed are You, Eternal One, who gives life to all / who revives the dead.",
  [This siddur prints both, side by side — מְחַיֵּה הַכֹּל / מֵתִים, "who gives life to all," "who revives the dead." The older phrase (#emph[m’chayeh (ha)metim]) speaks of reviving the dead; the Reform phrase (#emph[m’chayeh hakol]) opens that hope to all. Pray whichever speaks to you — many hear it as metaphor for renewal: the buried seed, the waking dawn, the promise that nothing loved is finally lost.])

#startprayer("K’dushah", unit: "Kedushah", "קְדֻשָּׁה", sec: "Amidah", id: "amidah.kedushah@shabbat-shacharit")
 // SH-25 (RULED 2026-07-10): the single heiche-k'dushah head-rubric — reads naturally whether davened through aloud or continued silently after the K'dushah (implements SH-3). Q12 resolved for this rubric.
#stanza("Nekadesh et shimcha ba’olam, k’shem shemakdishim oto bishmei marom, kakatuv al yad n’vi’echa: v’kara zeh el zeh v’amar:",
  "נְקַדֵּשׁ אֶת שִׁמְךָ בָּעוֹלָם כְּשֵׁם שֶׁמַּקְדִּישִׁים אוֹתוֹ בִּשְׁמֵי מָרוֹם. כַּכָּתוּב עַל יַד נְבִיאֶֽךָ. וְקָרָא זֶה אֶל זֶה וְאָמַר:")
#stanza(ritual: [some rise on the toes at each "kadosh"], [#text(fill:GOLDD)[Kadosh, kadosh, kadosh Adonai tz’va’ot, m’lo chol ha’aretz k’vodo.]],
  [קָדוֹשׁ קָדוֹשׁ קָדוֹשׁ יְיָ צְבָאוֹת מְלֹא כָל־הָאָֽרֶץ כְּבוֹדוֹ.], label: "All", gold: true) // SH-31 (RULED, QS5): K'dushah is a gold convergence pillar — the communal responses set gold (GOLDD both columns).
#stanza("Az b’kol ra’ash gadol adir v’chazak mashmi’im kol, mitnas’im l’umat s’rafim, l’umatam baruch yomeru:",
  "אָז בְּקוֹל רַֽעַשׁ גָּדוֹל אַדִּיר וְחָזָק מַשְׁמִיעִים קוֹל מִתְנַשְּׂאִים לְעֻמַּת שְׂרָפִים. לְעֻמָּתָם בָּרוּךְ יֹאמֵֽרוּ:")
#stanza([#text(fill:GOLDD)[Baruch k’vod Adonai mim’komo.]],
  [בָּרוּךְ כְּבוֹד יְיָ מִמְּקוֹמוֹ.], label: "All", gold: true) // SH-31 (RULED, QS5): K'dushah gold convergence pillar.
#stanza("Mim’komcha malkeinu tofi’a v’timloch aleinu, ki m’chakim anachnu lach. Matai timloch b’Tziyon? B’karov b’yameinu, l’olam va’ed tishkon. Titgadal v’titkadash b’toch Yerushalayim ircha l’dor vador ulnetzach n’tzachim. V’eineinu tir’ena malchutecha, kadavar ha’amur b’shirei uzecha al y’dei David m’shiach tzidkecha:",
  "מִמְּקוֹמְךָ מַלְכֵּֽנוּ תוֹפִֽיעַ וְתִמְלוֹךְ עָלֵֽינוּ כִּי מְחַכִּים אֲנַחְנוּ לָךְ מָתַי תִּמְלוֹךְ בְּצִיּוֹן בְּקָרוֹב בְּיָמֵֽינוּ לְעוֹלָם וָעֶד תִּשְׁכּוֹן. תִּתְגַּדַּל וְתִתְקַדַּשׁ בְּתוֹךְ יְרוּשָׁלַֽיִם עִירְךָ לְדוֹר וָדוֹר וּלְנֵֽצַח נְצָחִים. וְעֵינֵֽינוּ תִרְאֶֽינָה מַלְכוּתֶֽךָ כַּדָּבָר הָאָמוּר בְּשִׁירֵי עֻזֶּֽךָ עַל יְדֵי דָוִד מְשִֽׁיחַ צִדְקֶֽךָ:")
#stanza([#text(fill:GOLDD)[Yimloch Adonai l’olam, Elohayich Tziyon l’dor vador, hal’luyah.]],
  [יִמְלֹךְ יְיָ לְעוֹלָם אֱלֹהַֽיִךְ צִיּוֹן לְדֹר וָדֹר הַלְלוּיָהּ.], label: "All", gold: true) // SH-31 (RULED, QS5): K'dushah gold convergence pillar.
#stanza("L’dor vador nagid godlecha, ulnetzach n’tzachim k’dushatcha nakdish, v’shivchacha Eloheinu mipinu lo yamush l’olam va’ed, ki El melech gadol v’kadosh ata.",
  "לְדוֹר וָדוֹר נַגִּיד גָּדְלֶֽךָ וּלְנֵֽצַח נְצָחִים קְדֻשָּׁתְךָ נַקְדִּישׁ וְשִׁבְחֲךָ אֱלֹהֵֽינוּ מִפִּֽינוּ לֹא יָמוּשׁ לְעוֹלָם וָעֶד כִּי אֵל מֶֽלֶךְ גָּדוֹל וְקָדוֹשׁ אָֽתָּה.")
#stanza("Baruch ata Adonai, ha’El hakadosh.",
  "בָּרוּךְ אַתָּה יְיָ, הָאֵל הַקָּדוֹשׁ.") // ⚠ CHECK: the L'dor vador seal — RESTORED from source 4-04 (line 13); it had been silently omitted (the exemplar failure mode). Transplanted; Name→יְיָ; normalized to plene (Daat הַקָּדושׁ→הַקָּדוֹשׁ) per SH-10; textually = the evening Atah Kadosh seal (amidah-silent.typ 53), so verified against evening. Regular type (Amidah §17 exception — not gold).
#seasonmark[Ten Days: haMelech hakadosh] // the Ten-Days variant of the seal (4-04: הָאֵל→הַמֶּלֶךְ); matches evening line 54.
#eng("We make Your name holy in the world as they make it holy in the heights of heaven, as Your prophet wrote: and they called out, one to another, and said:")
#eng("Holy, holy, holy is the Source of all being; the fullness of the whole earth is that glory.")
#eng("Then, with the sound of a great roar, mighty and strong, they raise their voices, lifting toward the seraphim, and facing them say: Blessed —")
#eng("Blessed is the glory of the Eternal, from its place.")
#eng("From Your place, shine out and hold over us — for we are waiting for You. When will it take hold in Zion? Soon, in our own days — dwell there forever. Be magnified and made holy within Jerusalem Your city, from generation to generation, for all time. May our own eyes see that oneness, as the word is sung in the songs of Your strength, by the hand of David, Your anointed of justice:")
#eng("The Eternal will reign forever, your God, O Zion, from generation to generation. Halleluyah.")
#eng("From generation to generation we will tell Your greatness, and for all time make holy Your holiness; Your praise, our God, will never leave our mouths, for You are God, great and holy.")
#eng("Blessed are You, Eternal One, the holy God.") // English seal for the restored L'dor vador chatimah; matches the Atah Kadosh rendering at 4b ("Blessed are You, the holy God").

#stanza("Ata kadosh v’shimcha kadosh, ukdoshim b’chol yom y’hal’lucha, selah. Baruch ata Adonai, ha’El hakadosh.",
  "אַתָּה קָדוֹשׁ וְשִׁמְךָ קָדוֹשׁ, וּקְדוֹשִׁים בְּכָל יוֹם יְהַלְלוּךָ, סֶלָה. בָּרוּךְ אַתָּה יְיָ, הָאֵל הַקָּדוֹשׁ.")
#seasonmark[Ten Days: haMelech hakadosh]
#align(center, text(size:8pt, fill:MUT, tracking:2pt)[·   ·   ·]) // SH-25 (RULED): the subtle typographic transition cue at the point after the K'dushah — a quiet muted dinkus (not a rubric) where the aloud K'dushah drops into silence; Path B continues silently from K'dushat HaYom, below. MUT (not gold) so it does not collide with the gold = convergence grammar (SH-16 / SH-31). Q12 resolved.
#engn("You are holy, and Your name is holy, and those who seek holiness praise You every day. Blessed are You, Eternal One, the holy God.",
  [Only the morning and afternoon Amidah are repeated aloud, and only in the repetition does the third blessing swell into the #emph[Kedushah] — the sanctification the prophets imagined the angels singing (Isaiah 6:3; Ezekiel 3:12), which we borrow and make our own. Prayed silently, or in a #emph[heiche k'dushah] where the opening blessings are sung aloud together, it seals here, in the same three-word form: #emph[the holy God].])

#startprayer("K’dushat HaYom", "קְדֻשַּׁת הַיּוֹם", sec: "Amidah", id: "amidah.kdushat-hayom@shabbat-shacharit")
#stanza("Yismach Moshe b’matnat chelko, ki eved ne’eman karata lo. K’lil tif’eret b’rosho natata, b’omdo l’fanecha al har Sinai. Ushnei luchot avanim horid b’yado, v’chatuv bahem sh’mirat Shabbat. V’chen katuv b’toratecha:",
  "יִשְׂמַח מֹשֶׁה בְּמַתְּנַת חֶלְקוֹ. כִּי עֶבֶד נֶאֱמָן קָרָאתָ לּוֹ. כְּלִיל תִּפְאֶרֶת בְּרֹאשׁוֹ נָתַתָּ. בְּעָמְדוֹ לְפָנֶיךָ עַל הַר סִינַי. וּשְׁנֵי לֻחוֹת אֲבָנִים הוֹרִיד בְּיָדוֹ. וְכָתוּב בָּהֶם שְׁמִירַת שַׁבָּת. וְכֵן כָּתוּב בְּתוֹרָתֶךָ:") // SH-10: normalized to standard plene (Daat DEFECTIVE משֶׁה→מֹשֶׁה, חֶלְקו→חֶלְקוֹ, בְּראשׁו→בְּרֹאשׁוֹ, בְּעָמְדו→בְּעָמְדוֹ, לֻחות→לֻחוֹת, בְּתורָתֶךָ→בְּתוֹרָתֶךָ; plus sin-dot/plene יִשמַח→יִשְׂמַח, הורִיד→הוֹרִיד, בְּיָדו→בְּיָדוֹ). Keep plene; verified (SH-10 sweep 2026-08-05, vs Daat Siddur Ashkenaz) against a standard siddur.
#eng("Moses rejoiced in the gift of his portion, for You called him a faithful servant. You set a crown of glory on his head as he stood before You on Mount Sinai; and he brought down two tablets of stone in his hand, and written on them was the keeping of Shabbat. And so it is written in Your Torah:")

#ts("V’shamru v’nei Yisra’el et haShabbat, la’asot et haShabbat l’dorotam b’rit olam.",
  "וְשָׁמְר֥וּ בְנֵֽי־יִשְׂרָאֵ֖ל אֶת־הַשַּׁבָּ֑ת לַעֲשׂ֧וֹת אֶת־הַשַּׁבָּ֛ת לְדֹרֹתָ֖ם בְּרִ֥ית עוֹלָֽם׃", label: "V’shamru")
#ts("Beini uvein b’nei Yisra’el ot hi l’olam, ki sheshet yamim asa Adonai et hashamayim v’et ha’aretz, uvayom hash’vi’i shavat vayinafash.",
  "בֵּינִ֗י וּבֵין֙ בְּנֵ֣י יִשְׂרָאֵ֔ל א֥וֹת הִ֖וא לְעֹלָ֑ם כִּי־שֵׁ֣שֶׁת יָמִ֗ים עָשָׂ֤ה יְיָ֙ אֶת־הַשָּׁמַ֣יִם וְאֶת־הָאָ֔רֶץ וּבַיּוֹם֙ הַשְּׁבִיעִ֔י שָׁבַ֖ת וַיִּנָּפַֽשׁ׃")
#engn("The people of Israel shall keep Shabbat, observing Shabbat in every generation as a covenant for all time.",
  [V’shamru (Exodus 31:16–17) is the Torah’s own commandment of Shabbat, set inside the blessing for the day so that the day’s holiness is declared in Torah’s words before it is asked for in ours.])
#engn("It is a sign forever between Me and the people of Israel, for in six days the Eternal made heaven and earth, and on the seventh day rested and drew breath.",
  [These verses from Exodus 31:16–17 name Shabbat as an ot, a "sign" of covenant. In the Torah’s word for God’s rest — vayinafash, "caught breath, was refreshed" — the rabbis heard nefesh, soul: as if even the Creator were re-souled on the seventh day, the model for our own weekly renewal.])

#stanza("V’lo n’tato Adonai Eloheinu l’goyei ha’aratzot, v’lo hinchalto malkeinu l’ov’dei f’silim, v’gam bimnuchato lo yishk’nu arelim, ki l’Yisra’el am’cha n’tato b’ahava, l’zera Ya’akov asher bam bachareta.",
  "וְלֹא נְתַתּוֹ יְיָ אֱלֹהֵינוּ לְגוֹיֵי הָאֲרָצוֹת. וְלֹא הִנְחַלְתּוֹ מַלְכֵּנוּ לְעוֹבְדֵי פְסִילִים. וְגַם בִּמְנוּחָתוֹ לֹא יִשְׁכְּנוּ עֲרֵלִים. כִּי לְיִשְׂרָאֵל עַמְּךָ נְתַתּוֹ בְּאַהֲבָה. לְזֶרַע יַעֲקֹב אֲשֶׁר בָּם בָּחָרְתָּ:") // provisional (theology-stances QS): particularist/arelim language — keep full / soften / omit is Daniel's gate. (Q2 closed by SH-13.) SH-10: normalized to plene (Daat וְלא→וְלֹא, נְתַתּו→נְתַתּוֹ, הִנְחַלְתּו→הִנְחַלְתּוֹ, בִּמְנוּחָתו→בִּמְנוּחָתוֹ, לְגויֵי→לְגוֹיֵי, יַעֲקב→יַעֲקֹב, sin-dot יִשרָאֵל→יִשְׂרָאֵל; Name ה'→יְיָ), verified (SH-10 sweep 2026-08-05, vs Daat Siddur Ashkenaz).
#stanza("Am m’kad’shei sh’vi’i, kulam yisb’u v’yit’an’gu mituvecha, uvashvi’i ratzita bo v’kidashto, chemdat yamim oto karata, zecher l’ma’aseh v’reshit.",
  "עַם מְקַדְּשֵׁי שְׁבִיעִי. כֻּלָּם יִשְׂבְּעוּ וְיִתְעַנְּגוּ מִטּוּבֶךָ. וּבַשְּׁבִיעִי רָצִיתָ בּוֹ וְקִדַּשְׁתּוֹ. חֶמְדַּת יָמִים אוֹתוֹ קָרָאתָ. זֵכֶר לְמַעֲשֵׂה בְרֵאשִׁית:")
#eng("You did not give it to the nations of the lands, nor make it the inheritance of those who serve carved images; and in its rest the uncircumcised shall not dwell — for to Israel Your people You gave it, in love, to the seed of Jacob whom You chose.") // provisional (theology-stances QS; Q2 closed by SH-13)
#eng("A people who make the seventh day holy — all of them fill themselves and delight in Your goodness; for in the seventh day You took pleasure and made it holy, calling it the treasure of days, a remembrance of the work of creation.")

#submark("Yism'chu", id: "amidah.yismchu@shabbat-shacharit") // ⚠ CHECK: add "Yism'chu": "K’dushat HaYom" (or its own UNITS entry) to ALIASES so submark resolves
#stanza("Yism’chu v’malchutcha shom’rei Shabbat v’kor’ei oneg, am m’kad’shei sh’vi’i, kulam yisb’u v’yit’an’gu mituvecha, uvashvi’i ratzita bo v’kidashto, chemdat yamim oto karata, zecher l’ma’aseh v’reshit.",
  "יִשְׂמְחוּ בְמַלְכוּתְךָ שׁוֹמְרֵי שַׁבָּת וְקוֹרְאֵי עֹנֶג. עַם מְקַדְּשֵׁי שְׁבִיעִי. כֻּלָּם יִשְׂבְּעוּ וְיִתְעַנְּגוּ מִטּוּבֶךָ. וּבַשְּׁבִיעִי רָצִיתָ בּוֹ וְקִדַּשְׁתּוֹ חֶמְדַּת יָמִים אוֹתוֹ קָרָאתָ. זֵכֶר לְמַעֲשֵׂה בְרֵאשִׁית:") // SH-10: normalized to plene (Daat יִשמְחוּ→יִשְׂמְחוּ, שׁומְרֵי→שׁוֹמְרֵי, ענֶג→עֹנֶג, יִשבְּעוּ→יִשְׂבְּעוּ, בּו→בּוֹ, וְקִדַּשְׁתּו→וְקִדַּשְׁתּוֹ), verified (SH-10 sweep 2026-08-05, vs Daat Siddur Ashkenaz). Note near-repeat of 5c's second stanza — intentional (shared Musaf/Shacharit cadence), NOT a duplication error.
#engn("Those who keep Shabbat and call it a delight will rejoice in a world made whole — a people who make the seventh day holy, all of them filling themselves, delighting in Your goodness; for in the seventh day You took pleasure and made it holy, calling it the treasure of days, a remembrance of the work of creation.",
  [#emph[Yism'chu] — "they will rejoice" — belongs, in the traditional siddur, to the additional #emph[Musaf] service that this book does not include. We borrow it here, into the morning, for its plain gladness: Shabbat named not as law but as delight (#emph[oneg]), the day called the treasure of days.])

#stanza("Eloheinu ve’lohei avoteinu v’imoteinu, r’tzeh vimnuchatenu, kad’shenu b’mitzvotecha, v’ten chelkenu b’toratecha, sab’enu mituvecha, v’samchenu bishu’atecha, v’taher libenu l’ovd’cha be’emet. V’hanchilenu Adonai Eloheinu b’ahava uvratzon Shabbat kodshecha, v’yanuchu vah Yisra’el m’kad’shei sh’mecha. Baruch ata Adonai, m’kadesh haShabbat.",
  "אֱלֹהֵינוּ וֵאלֹהֵי אֲבוֹתֵינוּ וְאִמּוֹתֵינוּ, רְצֵה בִמְנוּחָתֵנוּ, קַדְּשֵׁנוּ בְּמִצְוֹתֶיךָ, וְתֵן חֶלְקֵנוּ בְּתוֹרָתֶךָ, שַׂבְּעֵנוּ מִטּוּבֶךָ, וְשַׂמְּחֵנוּ בִּישׁוּעָתֶךָ, וְטַהֵר לִבֵּנוּ לְעָבְדְּךָ בֶּאֱמֶת. וְהַנְחִילֵנוּ יְיָ אֱלֹהֵינוּ בְּאַהֲבָה וּבְרָצוֹן שַׁבַּת קָדְשֶׁךָ, וְיָנוּחוּ בָהּ יִשְׂרָאֵל מְקַדְּשֵׁי שְׁמֶךָ. בָּרוּךְ אַתָּה יְיָ, מְקַדֵּשׁ הַשַּׁבָּת.")
#engn("Our God and God of our ancestors — take pleasure in our rest. Make us holy through Your mitzvot and give us our portion in Your Torah; fill us with Your goodness, gladden us with Your saving help, and make our hearts pure to serve You in truth. In love and favor, grant us Your holy Shabbat as our inheritance, and let Israel, who make Your name holy, find rest in her — and let rest be the portion of everyone alive. Blessed are You, Eternal One, who makes Shabbat holy.",
  [The middle blessing of every Amidah changes with the day; on Shabbat it becomes this meditation on rest, sealing the same plea across morning and evening — #emph[grant us Your holy Shabbat as our inheritance].])

#startprayer("R’tzei", unit: "Avodah", "עֲבוֹדָה", sec: "Amidah", id: "amidah.avodah@shabbat-maariv")
#stanza("R’tzeh Adonai Eloheinu b’am’cha Yisra’el uvitfilatam, uvahava t’kabel b’ratzon, uthi l’ratzon tamid avodat Yisra’el amecha.",
  "רְצֵה יְיָ אֱלֹהֵינוּ בְּעַמְּךָ יִשְׂרָאֵל וּבִתְפִלָּתָם, וּבְאַהֲבָה תְקַבֵּל בְּרָצוֹן, וּתְהִי לְרָצוֹן תָּמִיד עֲבוֹדַת יִשְׂרָאֵל עַמֶּךָ.")
#seasonmark[Ya’aleh V’yavo — on Rosh Chodesh & festivals, see p. #folio-of("seasonal.rise-and-come@shabbat-shacharit")]
#stanza("V’techezena eineinu b’shuvcha l’Tziyon b’rachamim. Baruch ata Adonai, hamachazir sh’chinato l’Tziyon.",
  "וְתֶחֱזֶינָה עֵינֵינוּ בְּשׁוּבְךָ לְצִיּוֹן בְּרַחֲמִים. בָּרוּךְ אַתָּה יְיָ, הַמַּחֲזִיר שְׁכִינָתוֹ לְצִיּוֹן.")
#eng("Take pleasure, Eternal our God, in Your people Israel and in their prayer; in love receive that prayer with favor, and may the service of Your people Israel always be, in truth, for the good.")
#engn-near("May our eyes behold Your loving return to Zion. Blessed are You, Eternal One, who returns Your presence to Zion.",
  [This blessing once pleaded for the restoration of the Temple sacrifices; here that language is set aside, keeping only the deeper longing beneath it — that the #emph[Shechinah], the indwelling Presence, come home, and that our own prayer be received as an offering of the heart.])

#startprayer("Modim", "מוֹדִים", sec: "Amidah", id: "amidah.modim@shabbat-maariv")
#stanza("Modim anachnu lach, sha’ata hu Adonai Eloheinu ve’lohei avoteinu v’imoteinu l’olam va’ed. Tzur chayeinu, magen yish’einu ata hu l’dor vador. Nodeh l’cha unsaper t’hilatecha, al chayeinu ham’surim b’yadecha, v’al nishmoteinu hap’kudot lach, v’al nisecha sheb’chol yom imanu, v’al nifl’otecha v’tovotecha sheb’chol et, erev vavoker v’tzohorayim.",
  "מוֹדִים אֲנַחְנוּ לָךְ, שָׁאַתָּה הוּא יְיָ אֱלֹהֵינוּ וֵאלֹהֵי אֲבוֹתֵינוּ וְאִמּוֹתֵינוּ לְעוֹלָם וָעֶד. צוּר חַיֵּינוּ, מָגֵן יִשְׁעֵנוּ אַתָּה הוּא לְדוֹר וָדוֹר. נוֹדֶה לְּךָ וּנְסַפֵּר תְּהִלָּתֶךָ, עַל חַיֵּינוּ הַמְּסוּרִים בְּיָדֶךָ, וְעַל נִשְׁמוֹתֵינוּ הַפְּקוּדוֹת לָךְ, וְעַל נִסֶּיךָ שֶׁבְּכָל יוֹם עִמָּנוּ, וְעַל נִפְלְאוֹתֶיךָ וְטוֹבוֹתֶיךָ שֶׁבְּכָל עֵת, עֶרֶב וָבֹקֶר וְצָהֳרָיִם.")
#seasonmark[Al HaNisim — on Hanukkah & Purim, see p. #folio-of("seasonal.for-the-miracles@shabbat-shacharit")]
#stanza("Hatov ki lo chalu rachamecha, v’hamrachem ki lo tamu chasadecha, me’olam kivinu lach.",
  "הַטּוֹב כִּי לֹא כָלוּ רַחֲמֶיךָ, וְהַמְרַחֵם כִּי לֹא תַמּוּ חֲסָדֶיךָ, מֵעוֹלָם קִוִּינוּ לָךְ.")
#seasonmark[Ten Days: Uch’tov l’chayim]
#block(breakable:false)[
  #stanza("V’al kulam yitbarech v’yitromam shimcha tamid l’olam va’ed. V’chol hachayim yoducha selah, vihal’lu et shimcha be’emet, ha’El y’shu’atenu v’ezratenu selah. Baruch ata Adonai, hatov shimcha ulcha na’eh l’hodot.",
    "וְעַל כֻּלָּם יִתְבָּרַךְ וְיִתְרוֹמַם שִׁמְךָ תָּמִיד לְעוֹלָם וָעֶד. וְכֹל הַחַיִּים יוֹדוּךָ סֶלָה, וִיהַלְלוּ אֶת שִׁמְךָ בֶּאֱמֶת, הָאֵל יְשׁוּעָתֵנוּ וְעֶזְרָתֵנוּ סֶלָה. בָּרוּךְ אַתָּה יְיָ, הַטּוֹב שִׁמְךָ וּלְךָ נָאֶה לְהוֹדוֹת.")
]
#eng("We thank You, for You are the One, our God and the God of our ancestors, forever. Rock of our life, shield of our rescue — so You are, in every generation. We give thanks and tell Your praise: for our lives, held in Your hand; for our souls, entrusted to You; for Your miracles that are with us every day; and for Your wonders and Your gifts at every moment — evening, morning, and noon.")
#eng("You are the Good, whose mercies never end; the Compassionate, whose kindnesses never fail — always we have placed our hope in You.")
#engn("For all these things may Your name be blessed and raised up, always and forever. Let all that lives give thanks to You, and praise Your name in truth, God of our rescue and our help. Blessed are You, Eternal One, whose name is Goodness, and to whom thanks are due.",
  [#emph[Modim] is said with a slight bow, and tradition holds it is the one blessing a person must speak in their own voice rather than lean on the prayer leader — because gratitude, unlike petition, cannot be delegated. It thanks God not for the extraordinary but for the daily: the breath, the ordinary morning, the miracles "that are with us every day."])

// Modim D'Rabbanan — SA-2 RULED (Daniel, 2026-07-11): parallel congregational box, so a
// FULL repetition is buildable with this siddur (said only when the Amidah is repeated aloud;
// in heiche-k'dushah it is not reached). Text from source 4-09, SH-10 plene-normalized (Q2).
// Box border is neutral MUT, NOT gold — gold stays reserved for the five convergence pillars (SH-16/31).
// Alias "modim d'rabbanan"→"Modim" keeps the rail on Modim (not a separate unit).
#block(width:100%, breakable:false, inset:(x:12pt, y:9pt), radius:3pt, stroke:0.6pt+MUT)[
  #submark("Modim D'Rabbanan", id: "amidah.modim-drabbanan@shabbat-shacharit")
  #conditional([When said aloud.])
  #stanza("Modim anachnu lach, sha’ata hu Adonai Eloheinu ve’lohei avoteinu, Elohei chol basar, yotzreinu yotzer b’reishit. B’rachot v’hoda’ot l’shimcha hagadol v’hakadosh, al shehecheyitanu v’kiyamtanu. Ken t’chayeinu utkaymeinu, v’te’esof galuyoteinu l’chatzrot kodshecha, lishmor chukecha v’la’asot r’tzonecha, ul’ovd’cha b’levav shalem, al she’anachnu modim lach. Baruch El hahoda’ot.",
    "מוֹדִים אֲנַחְנוּ לָךְ, שָׁאַתָּה הוּא יְיָ אֱלֹהֵינוּ וֵאלֹהֵי אֲבוֹתֵינוּ, אֱלֹהֵי כָל בָּשָׂר, יוֹצְרֵנוּ יוֹצֵר בְּרֵאשִׁית. בְּרָכוֹת וְהוֹדָאוֹת לְשִׁמְךָ הַגָּדוֹל וְהַקָּדוֹשׁ, עַל שֶׁהֶחֱיִיתָנוּ וְקִיַּמְתָּנוּ. כֵּן תְּחַיֵּנוּ וּתְקַיְּמֵנוּ, וְתֶאֱסוֹף גָּלֻיּוֹתֵינוּ לְחַצְרוֹת קָדְשֶׁךָ, לִשְׁמוֹר חֻקֶּיךָ וְלַעֲשׂוֹת רְצוֹנֶךָ וּלְעָבְדְךָ בְּלֵבָב שָׁלֵם, עַל שֶׁאֲנַחְנוּ מוֹדִים לָךְ. בָּרוּךְ אֵל הַהוֹדָאוֹת.",
    label: "Congregation")
  #engn("We give thanks to You, for You are the One, our God and the God of our ancestors, the God of all flesh, our Maker, Maker of all creation. Blessings and thanks to Your great and holy name, for giving us life and sustaining us. So give us life and sustain us, and gather our scattered ones to Your holy courts, to keep Your laws and do Your will and serve You with a whole heart — for this we thank You. Blessed is the God of thanksgivings.",
    [In the repetition, the congregation does not stay silent through the leader's Modim: tradition gives us our own bowing response to say alongside it, in an undertone — #emph[Modim D'Rabbanan], "the thanksgiving of the rabbis." Where the leader's Modim is heard by the room, this one is spoken by each of us in our own voice — echoing the older teaching, carried from the silent Amidah, that gratitude cannot be delegated.])
]

#startprayer("Birkat Kohanim", "בִּרְכַּת כֹּהֲנִים", sec: "Amidah", id: "amidah.birkat-kohanim@shabbat-shacharit")
#conditional([When said aloud.])
#stanza("Eloheinu ve’lohei avoteinu v’imoteinu, bar’cheinu bab’racha ham’shuleshet baTorah, hak’tuva al y’dei Moshe avdecha, ha’amura mipi Aharon uvanav kohanim am k’doshecha, ka’amur:",
  "אֱלֹהֵינוּ וֵאלֹהֵי אֲבוֹתֵינוּ וְאִמּוֹתֵינוּ, בָּרְכֵנוּ בַּבְּרָכָה הַמְשֻׁלֶּשֶׁת בַּתּוֹרָה הַכְּתוּבָה עַל יְדֵי מֹשֶׁה עַבְדֶּךָ, הָאֲמוּרָה מִפִּי אַהֲרֹן וּבָנָיו כֹּהֲנִים עַם קְדוֹשֶׁךָ, כָּאָמוּר:") // RULED (SH-13): וְאִמּוֹתֵינוּ / v'imoteinu — the six-mothers imahot pattern carries to morning UNCHANGED, so Hebrew+translit agree with the English "and mothers" (cf. evening amidah-silent.typ 17/85). Also normalized to plene per SH-10 (Daat משֶׁה→מֹשֶׁה, אַהֲרן→אַהֲרֹן, כּהֲנִים→כֹּהֲנִים, קְדושֶׁךָ→קְדוֹשֶׁךָ), verified (SH-10 sweep 2026-08-05, vs Daat Siddur Ashkenaz).
#ts("Y’varech’cha Adonai v’yishm’recha.",
  "יְבָרֶכְךָ֥ יְיָ֖ וְיִשְׁמְרֶֽךָ׃", label: "Numbers 6:24–26")
#ts("Ya’er Adonai panav eilecha vichuneka.",
  "יָאֵ֨ר יְיָ֧ ׀ פָּנָ֛יו אֵלֶ֖יךָ וִֽיחֻנֶּֽךָּ׃") // R-0803-255 §1-5 / P2-SKEPTIC-MO-502: paseq RESTORED, and this note corrected. It said the paseq was dropped to match the evening copy — the evening copy has it (concluding-body.typ:124/126), and MAM gives darga+paseq at Num 6:25 and mahapakh+paseq at 6:26. This line is now byte-identical to the evening set.
#ts("Yisa Adonai panav eilecha v’yasem l’cha shalom.",
  "יִשָּׂ֨א יְיָ֤ ׀ פָּנָיו֙ אֵלֶ֔יךָ וְיָשֵׂ֥ם לְךָ֖ שָׁלֽוֹם׃") // R-0803-255 §1-5 / P2-SKEPTIC-MO-502: paseq RESTORED, and this note corrected. It said the paseq was dropped to match the evening copy — the evening copy has it (concluding-body.typ:124/126), and MAM gives darga+paseq at Num 6:25 and mahapakh+paseq at 6:26. This line is now byte-identical to the evening set.
#eng("Our God and God of our ancestors — bless us with the threefold blessing of the Torah, written by the hand of Moses Your servant, spoken by Aaron and his sons, the priests, Your holy people, as it is said:")
#engn("May the Eternal bless you and keep you. May the Eternal’s face shine upon you and be gracious to you. May the Eternal’s face turn toward you and grant you peace.",
  [In the repetition the blessing is lifted over the whole room (Numbers 6:24–26) — the words Aaron and his sons were told to place upon the people (Numbers 6:27), spoken now not as petition but as blessing turned toward us.])

#startprayer("Sim Shalom", "שִׂים שָׁלוֹם", sec: "Amidah", id: "amidah.sim-shalom@shabbat-shacharit")
#stanza("Sim shalom tovah uvracha, chein vachesed v’rachamim, aleinu v’al kol Yisra’el amecha. Bar’cheinu avinu kulanu k’echad b’or panecha, ki v’or panecha natata lanu Adonai Eloheinu torat chayim v’ahavat chesed, utz’daka uvracha v’rachamim v’chayim v’shalom. V’tov b’einecha l’varech et kol am’cha Yisra’el b’chol et uvchol sha’a bishlomecha.",
  "שִׂים שָׁלוֹם טוֹבָה וּבְרָכָה, חֵן וָחֶסֶד וְרַחֲמִים, עָלֵינוּ וְעַל כָּל יִשְׂרָאֵל עַמֶּךָ. בָּרְכֵנוּ אָבִינוּ כֻּלָּנוּ כְּאֶחָד בְּאוֹר פָּנֶיךָ, כִּי בְאוֹר פָּנֶיךָ נָתַתָּ לָּנוּ יְיָ אֱלֹהֵינוּ תּוֹרַת חַיִּים וְאַהֲבַת חֶסֶד, וּצְדָקָה וּבְרָכָה וְרַחֲמִים וְחַיִּים וְשָׁלוֹם. וְטוֹב בְּעֵינֶיךָ לְבָרֵךְ אֶת כָּל עַמְּךָ יִשְׂרָאֵל בְּכָל עֵת וּבְכָל שָׁעָה בִּשְׁלוֹמֶךָ.") // SH-10: normalized to standard plene (Daat שים→שִׂים, שָׁלום→שָׁלוֹם, טובָה→טוֹבָה, בְּאור→בְּאוֹר, תּורַת→תּוֹרַת, וְטוב→וְטוֹב, בִּשְׁלומֶךָ→בִּשְׁלוֹמֶךָ), verified (SH-10 sweep 2026-08-05, vs Daat Siddur Ashkenaz) against a standard siddur.
#seasonmark[Ten Days: B'sefer chayim]
#sealn("Baruch ata Adonai, hamvarech et amo Yisra’el bashalom.",
  "בָּרוּךְ אַתָּה יְיָ, הַמְבָרֵךְ אֶת עַמּוֹ יִשְׂרָאֵל בַּשָּׁלוֹם.")
#eng("Grant peace, goodness, and blessing — grace, kindness, and mercy — to us and to all Your people Israel. Bless us, our Source, all of us as one, in the light of Your face; for in the light of Your face You have given us, Eternal our God, a Torah of life and the love of kindness, and justice and blessing and mercy and life and peace. And may it be good in Your eyes to bless Your people Israel, in every season and at every hour, with Your peace.")
#engn("Blessed are You, Eternal One, who blesses Your people Israel with peace.",
  [The Amidah ends where it has been reaching all along — #emph[shalom], peace, from the root meaning wholeness. The daytime service uses this longer _Sim Shalom_; the evening uses the shorter #emph[Shalom Rav]. Both make peace the last word, the goal toward which every other blessing has been quietly bending.])

#startprayer("Elohai N’tzor", "אֱלֹהַי נְצוֹר", sec: "Amidah", id: "amidah.elohai-ntzor@shabbat-maariv")
#stanza("Elohai, n’tzor l’shoni mera, usfatai midaber mirma, v’limkal’lai nafshi tidom, v’nafshi ke’afar lakol tihyeh. P’tach libi b’toratecha, uvmitzvotecha tirdof nafshi.",
  "אֱלֹהַי, נְצוֹר לְשׁוֹנִי מֵרָע, וּשְׂפָתַי מִדַּבֵּר מִרְמָה, וְלִמְקַלְלַי נַפְשִׁי תִדּוֹם, וְנַפְשִׁי כֶּעָפָר לַכֹּל תִּהְיֶה. פְּתַח לִבִּי בְּתוֹרָתֶךָ, וּבְמִצְוֹתֶיךָ תִּרְדֹּף נַפְשִׁי.")
#stanza("V’chol hachosh’vim alai ra’a, m’hera hafer atzatam v’kalkel machashavtam. Aseh l’ma’an sh’mecha, aseh l’ma’an y’minecha, aseh l’ma’an k’dushatecha, aseh l’ma’an toratecha. L’ma’an yechal’tzun y’didecha, hoshi’a y’min’cha va’aneni.",
  "וְכֹל הַחוֹשְׁבִים עָלַי רָעָה, מְהֵרָה הָפֵר עֲצָתָם וְקַלְקֵל מַחֲשַׁבְתָּם. עֲשֵׂה לְמַעַן שְׁמֶךָ, עֲשֵׂה לְמַעַן יְמִינֶךָ, עֲשֵׂה לְמַעַן קְדֻשָּׁתֶךָ, עֲשֵׂה לְמַעַן תּוֹרָתֶךָ. לְמַעַן יֵחָלְצוּן יְדִידֶיךָ, הוֹשִׁיעָה יְמִינְךָ וַעֲנֵנִי.")
#stanza("Yihyu l’ratzon imrei fi v’hegyon libi l’fanecha, Adonai tzuri v’go’ali.",
  "יִהְיוּ לְרָצוֹן אִמְרֵי פִי וְהֶגְיוֹן לִבִּי לְפָנֶיךָ, יְיָ צוּרִי וְגוֹאֲלִי.")
#stanza([#text(fill:GOLDD)[Oseh shalom bimromav, hu ya’aseh shalom aleinu, v’al kol Yisra’el, v’al kol yosh’vei tevel, v’imru: Amen.]], [עוֹשֶׂה שָׁלוֹם בִּמְרוֹמָיו, הוּא יַעֲשֶׂה שָׁלוֹם עָלֵינוּ, וְעַל כָּל יִשְׂרָאֵל, וְעַל כָּל יוֹשְׁבֵי תֵבֵל, וְאִמְרוּ אָמֵן.], gold: true)
#eng("My God, guard my tongue from evil and my lips from speaking deceit. To those who curse me, let my soul stay silent; let my soul be humble as the dust before all. Open my heart to Your Torah, that my soul may pursue Your mitzvot.")
#eng("And all who plan evil against me — quickly undo their designs and unravel their schemes. Act for the sake of Your name; act for the sake of Your right hand; act for the sake of Your holiness; act for the sake of Your Torah. That those You love may be freed, let Your right hand save — answer me.")
#eng("May the words of my mouth and the meditation of my heart be acceptable before You, Eternal One, my Rock and my Redeemer.")
#engn("May the One who makes peace in the high places make peace for us, for all Israel, and for all who dwell on earth — and say: Amen.",
  [The Amidah closes not with a fixed blessing but with a private meditation attributed to the fourth-century sage Mar bar Ravina (Berakhot 17a) — a turn inward from the grand "we" of the fixed prayers to a single, vulnerable "I" asking only to speak less harm and hold less pride. The verse from Psalm 19:15 hands our own imperfect words back to God; #emph[Oseh Shalom], the same plea for peace that seals the Kaddish, walks us gently back out into the world. Here we may add our own words, in silence.])


#conditional([On festival mornings and Chanukah, the Hallel is sung here — p. #folio-of("hallel.blessing-before-the-hallel@shabbat-shacharit").])

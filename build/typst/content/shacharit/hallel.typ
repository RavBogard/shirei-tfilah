#import "../../book.typ": *

// Back matter · Hallel (festival, SH-11c/32/33) — from spec-hallel.md. Super-musical song-set; GOLD on the five Ps 118 refrains only (SH-32); half-Hallel brackets via seasonal() (SH-33).

#startprayer("Blessing before the Hallel", "בִּרְכַּת הַהַלֵּל", sec: "Hallel & Kiddush", newpage: true, id: "hallel.blessing-before-the-hallel@shabbat-shacharit")

#conditional([On Rosh Chodesh and the last days of Pesach, read לִקְרֹא for לִגְמֹר.])
#sealn("Baruch ata Adonai, Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’tzivanu likro et haHallel.",  // Name יְיָ verbatim from source (→ יְיָ at typeset). SH-10 sweep 2026-08-05: likro לִקְרֹא attested (Siddur Sefard/Torat Emet 357; standard printed siddurim) — stands; mitzvotav encoding unified to U+05B9 (prose norm).
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם,. אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְצִוָּנוּ לִקְרֹא אֶת הַהַלֵּל:")
#engn(translates: 1, "Blessed are You, Eternal our God, Source of the universe, who calls us toward holiness as we sing the Hallel.",  // SH-20: "Source of the universe"; English Name = "HaShem our God" (never "Adonai" in English — evening kiddush.typ precedent)
  [#emph[Hallel] — literally "praise" — is Psalms 113–118, sung on the festivals (Pesach, Shavuot, Sukkot, Shemini Atzeret/Simchat Torah), on Chanukah, and on Rosh Chodesh. It is joy set to music, and the joy is meant to reach the body before it reaches the head: the tradition sings it standing, and here we sing it the way we sing on Friday night — responsively, out loud, and free to clap and to linger on the refrains we love. On some days the whole of it is sung ("full Hallel"); on others a little is left out ("half-Hallel") — see the marks at Psalms 115 and 116. Full Hallel says #emph[ligmor], "to complete"; the shortened Hallel of Rosh Chodesh and the last days of Pesach says #emph[likro], "to recite." The blessing tells the room which Hallel this is before a word of it is sung.])

#startprayer("Psalm 113 · Hal’lu Yah", "תְּהִלִּים קי״ג", sec: "Hallel & Kiddush", newpage: false, id: "hallel.psalm-113@shabbat-shacharit")
#stanza("Hal’lu Yah. Hal’lu avdei Adonai, hal’lu et shem Adonai. Y’hi shem Adonai m’vorach, me’ata v’ad olam. Mimizrach shemesh ad m’vo’o, m’hulal shem Adonai.",
  "הַלְלוּ־יָהּ הַלְלוּ עַבְדֵי יְיָ הַלְלוּ אֶת־שֵׁם יְיָ. יְהִי שֵׁם יְיָ מְבֹרָךְ מֵעַתָּה וְעַד־עוֹלָם. מִמִּזְרַח־שֶׁמֶשׁ עַד־מְבוֹאוֹ מְהֻלָּל שֵׁם יְיָ.")
#stanza("Ram al kol goyim Adonai, al hashamayim k’vodo. Mi k’Adonai Eloheinu, hamagbihi lashavet. Hamashpili lir’ot bashamayim uva’aretz.",
  "רָם עַל־כׇּל־גּוֹיִם יְיָ עַל הַשָּׁמַיִם כְּבוֹדוֹ. מִי כַּיְיָ אֱלֹהֵינוּ הַמַּגְבִּיהִי לָשָׁבֶת. הַמַּשְׁפִּילִי לִרְאוֹת בַּשָּׁמַיִם וּבָאָרֶץ.")
#stanza("M’kimi me’afar dal, me’ashpot yarim evyon. L’hoshivi im n’divim, im n’divei amo. Moshivi akeret habayit, em habanim s’meicha, hal’lu Yah.",
  "מְקִימִי מֵעָפָר דָּל מֵאַשְׁפֹּת יָרִים אֶבְיוֹן. לְהוֹשִׁיבִי עִם־נְדִיבִים עִם נְדִיבֵי עַמּוֹ. מוֹשִׁיבִי עֲקֶרֶת הַבַּיִת אֵם־הַבָּנִים שְׂמֵחָה הַלְלוּ־יָהּ.")
#eng(translates: 1, "Halleluyah! Praise, you servants of the One; praise the Name. Blessed be the Name now and forever — from the rising of the sun to its setting, the Name is praised.")  // voice-pass done
#eng(translates: 2, "High above all the nations is the One; God's glory rises over the heavens. Who is like the One our God — enthroned on high, yet bending low to look upon the heavens and the earth —")  // voice-pass done
#engn(translates: 3, "who lifts the poor from the dust and raises the needy from the ash-heap, to seat them among the generous, among the generous of the people; who makes the childless one at home a happy mother of children. Halleluyah!",
  [Psalm 113 opens the Hallel by naming who God is: the One high above everything, whose greatness is measured not by distance but by mercy — stooping to lift the poor and to gladden the lonely. The song of praise begins, characteristically, from below.])  // voice-pass done

#startprayer("Psalm 114 · B’tzeit Yisra’el", "תְּהִלִּים קי״ד", sec: "Hallel & Kiddush", newpage: false, id: "hallel.psalm-114@shabbat-shacharit")
#stanza("B’tzeit Yisra’el mimitzrayim, beit Ya’akov me’am lo’ez, hay’ta Y’huda l’kodsho, Yisra’el mamsh’lotav.",
  "בְּצֵאת יִשְׂרָאֵל מִמִּצְרָיִם, בֵּית יַעֲקֹב מֵעַם לֹעֵז. הָיְתָה יְהוּדָה לְקׇדְשׁוֹ, יִשְׂרָאֵל מַמְשְׁלוֹתָיו.")
#stanza("Hayam ra’a vayanos, haYarden yisov l’achor. Heharim rak’du ch’eilim, g’va’ot kivnei tzon.",
  "הַיָּם רָאָה וַיָּנֹס הַיַּרְדֵּן יִסֹּב לְאָחוֹר. הֶהָרִים רָקְדוּ כְאֵילִים גְּבָעוֹת כִּבְנֵי־צֹאן.")
#stanza("Ma l’cha hayam ki tanus, haYarden tisov l’achor. Heharim tirk’du ch’eilim, g’va’ot kivnei tzon.",
  "מַה־לְּךָ הַיָּם כִּי תָנוּס הַיַּרְדֵּן תִּסֹּב לְאָחוֹר. הֶהָרִים תִּרְקְדוּ כְאֵילִים גְּבָעוֹת כִּבְנֵי־צֹאן.")
#stanza("Milifnei Adon chuli aretz, milifnei Eloah Ya’akov. Hahofchi hatzur agam mayim, chalamish l’ma’y’no mayim.",
  "מִלִּפְנֵי אָדוֹן חוּלִי אָרֶץ מִלִּפְנֵי אֱלוֹהַּ יַעֲקֹב. הַהֹפְכִי הַצּוּר אֲגַם־מָיִם חַלָּמִישׁ לְמַעְיְנוֹ־מָיִם.")
#engn(translates: (1, 4), "When Israel went out from Egypt, the house of Jacob from a people of strange speech, Judah became God’s holy place, Israel God’s dominion. The sea saw and fled, the Jordan turned back; the mountains danced like rams, the hills like young sheep. What frightened you, sea, that you fled — Jordan, that you turned back? Mountains, that you danced like rams — hills, like young sheep? Tremble, earth, before the One, before the God of Jacob, who turns rock into a pool of water, flint into a flowing spring.",
  [A miniature of the Exodus, told as if creation itself were dancing. The psalm never once names God until the last lines — the sea and the mountains flee and leap before a presence the poem withholds, then finally reveals. It is the Hallel's memory of liberation set to motion.])  // voice-pass done

#startprayer("Psalm 115 · Lo Lanu", "תְּהִלִּים קט״ו", sec: "Hallel & Kiddush", newpage: false, id: "hallel.psalm-115@shabbat-shacharit")
// --- SH-33 half-Hallel bracket OPENS: vv.1–11 omitted on Rosh Chodesh + last days of Pesach ---
#seasonal("On full Hallel", "vv. 1–11 — omitted on Rosh Chodesh and the last days of Pesach", "", "")  // bracket-open cue (SH-33)
#stanza("Lo lanu Adonai, lo lanu, ki l’shimcha ten kavod, al chasd’cha al amitecha. Lama yom’ru hagoyim, ayeh na Eloheihem. Ve’loheinu vashamayim, kol asher chafetz asa.",
  "לֹא לָנוּ יְיָ לֹא־לָנוּ כִּי־לְשִׁמְךָ תֵּן כָּבוֹד עַל־חַסְדְּךָ עַל־אֲמִתֶּךָ. לָמָּה יֹאמְרוּ הַגּוֹיִם אַיֵּה־נָא אֱלֹהֵיהֶם. וֵאלֹהֵינוּ בַשָּׁמָיִם כֹּל אֲשֶׁר־חָפֵץ עָשָׂה.")
#stanza("Atzabeihem kesef v’zahav, ma’aseh y’dei adam. Peh lahem v’lo y’dabeiru, einayim lahem v’lo yir’u. Oznayim lahem v’lo yishma’u, af lahem v’lo y’richun. Y’deihem v’lo y’mishun, ragleihem v’lo y’haleichu, lo yehgu bigronam. K’mohem yihyu oseihem, kol asher botei’ach bahem.",
  "עֲצַבֵּיהֶם כֶּסֶף וְזָהָב מַעֲשֵׂה יְדֵי אָדָם. פֶּה־לָהֶם וְלֹא יְדַבֵּרוּ עֵינַיִם לָהֶם וְלֹא יִרְאוּ. אׇזְנַיִם לָהֶם וְלֹא יִשְׁמָעוּ אַף לָהֶם וְלֹא יְרִיחוּן. יְדֵיהֶם וְלֹא יְמִישׁוּן רַגְלֵיהֶם וְלֹא יְהַלֵּכוּ לֹא־יֶהְגּוּ בִּגְרוֹנָם. כְּמוֹהֶם יִהְיוּ עֹשֵׂיהֶם כֹּל אֲשֶׁר־בֹּטֵחַ בָּהֶם.")
#stanza("Yisra’el b’tach ba’Adonai, ezram umaginam hu. Beit Aharon bitchu va’Adonai, ezram umaginam hu. Yir’ei Adonai bitchu va’Adonai, ezram umaginam hu.",
  "יִשְׂרָאֵל בְּטַח בַּיְיָ, עֶזְרָם וּמָגִנָּם הוּא. בֵּית אַהֲרֹן בִּטְחוּ בַיְיָ, עֶזְרָם וּמָגִנָּם הוּא. יִרְאֵי יְיָ בִּטְחוּ בַיְיָ, עֶזְרָם וּמָגִנָּם הוּא.")
// --- SH-33 half-Hallel bracket CLOSES; from here (v.12) sung on every Hallel occasion ---
#seasonal("Always", "v. 12 onward", "", "")  // bracket-close / resume cue (SH-33)
#stanza("Adonai z’charanu y’vareich, y’vareich et beit Yisra’el, y’vareich et beit Aharon. Y’vareich yir’ei Adonai, hak’tanim im hag’dolim. Yosef Adonai aleichem, aleichem v’al b’neichem. B’ruchim atem la’Adonai, oseh shamayim va’aretz.",
  "יְיָ זְכָרָנוּ יְבָרֵךְ יְבָרֵךְ אֶת־בֵּית יִשְׂרָאֵל יְבָרֵךְ אֶת־בֵּית אַהֲרֹן. יְבָרֵךְ יִרְאֵי יְיָ הַקְּטַנִּים עִם־הַגְּדֹלִים. יֹסֵף יְיָ עֲלֵיכֶם עֲלֵיכֶם וְעַל־בְּנֵיכֶם. בְּרוּכִים אַתֶּם לַיְיָ עֹשֵׂה שָׁמַיִם וָאָרֶץ.")
#stanza("Hashamayim shamayim la’Adonai, v’ha’aretz natan livnei adam. Lo hameitim y’hal’lu Yah, v’lo kol yor’dei duma. Va’anachnu n’vareich Yah, me’ata v’ad olam, hal’lu Yah.",
  "הַשָּׁמַיִם שָׁמַיִם לַיְיָ וְהָאָרֶץ נָתַן לִבְנֵי־אָדָם. לֹא הַמֵּתִים יְהַלְלוּ־יָהּ וְלֹא כׇּל־יֹרְדֵי דוּמָה. וַאֲנַחְנוּ נְבָרֵךְ יָהּ מֵעַתָּה וְעַד־עוֹלָם הַלְלוּ־יָהּ.")
// R-0803-506(3) (Daniel, 2026-08-21) -- VERDICT: FALSE, and corrected. The footnote said
// "The brackets in the margin show the traditional omission." Measured at this tree it was
// false on BOTH counts: there are no brackets, and nothing is in the margin. What the page
// actually does is seasonal()'s cue row -- a gold hairline drawn at the LEFT EDGE OF THE
// TEXT BLOCK carrying a small-caps label -- twice: "ON FULL HALLEL / vv. 1-11 - omitted on
// Rosh Chodesh and the last days of Pesach" where the omission opens, and "ALWAYS / v. 12
// onward" where it resumes. The margin channel itself was retired by R-0803-458(2), so the
// sentence could not have been true of any current build. Corrected in the legend's own
// vocabulary; the clause after the semicolon is untouched.
// THE FORM WAS CHOSEN BY MEASUREMENT, not taste. R-0803-506(3) offers "corrects ... or
// deletes", and a longer true sentence (75 chars) cost the morning volume TWO PAGES and
// re-created the very cup-in-hand blank R-0803-503 had just killed. Four true forms and the
// outright deletion were measured; all four cost ZERO, so the fullest true sentence is
// taken, at 57 chars -- exactly the length of the false one it replaces.
#engn(translates: (1, 5), "Not to us, O One, not to us, but to Your name give the glory — for Your love, for Your faithfulness. Why should the nations ask, “Where, now, is their God?” — when our God is in the heavens, doing whatever God wills. Their idols are silver and gold, the work of human hands: mouths that cannot speak, eyes that cannot see, ears that cannot hear, noses that cannot smell; hands that cannot feel, feet that cannot walk, no sound rising in their throats. Those who make them become like them — everyone who trusts in them. Israel, trust in the One — our help and our shield. House of Aaron, trust in the One — our help and our shield. You who revere the One, trust in the One — our help and our shield. The One has remembered us, and will bless: the house of Israel, the house of Aaron, all who revere the One, the small together with the great. May the One increase you — you and your children. Blessed are you by the One, maker of heaven and earth. The heavens are the heavens of the One, but the earth is given to humankind. The dead do not praise Yah, nor any who go down into silence — but we will bless Yah, now and forever. Halleluyah!",
  [On the festivals the whole psalm is sung; on Rosh Chodesh and the last days of Pesach the tradition leaves out its first eleven verses — the mockery of the idols and the opening calls to trust — beginning instead at “The One has remembered us.” A gold cue line shows where the omission begins and ends; in this room we sing as the song moves us. Beneath the polemic runs a quiet, radical claim: the gods people carve with their own hands can neither see nor speak, but the God no hands can make is the One who remembers.])  // voice-pass done

#startprayer("Psalm 116 · Ahavti", "תְּהִלִּים קט״ז", sec: "Hallel & Kiddush", newpage: false, id: "hallel.psalm-116@shabbat-shacharit")
// --- SH-33 half-Hallel bracket OPENS: vv.1–11 omitted on half-Hallel days ---
#seasonal("On full Hallel", "vv. 1–11 — omitted on Rosh Chodesh and the last days of Pesach", "", "")  // bracket-open cue (SH-33)
#stanza("Ahavti ki yishma Adonai et koli tachanunai. Ki hita ozno li, uv’yamai ekra. Afafuni chevlei mavet, um’tzarei sh’ol m’tza’uni, tzara v’yagon emtza. Uvshem Adonai ekra, ana Adonai malta nafshi.",
  "אָהַבְתִּי כִּי־יִשְׁמַע יְיָ אֶת־קוֹלִי תַּחֲנוּנָי. כִּי־הִטָּה אׇזְנוֹ לִי וּבְיָמַי אֶקְרָא. אֲפָפוּנִי חֶבְלֵי־מָוֶת וּמְצָרֵי שְׁאוֹל מְצָאוּנִי צָרָה וְיָגוֹן אֶמְצָא. וּבְשֵׁם־יְיָ אֶקְרָא אָנָּה יְיָ מַלְּטָה נַפְשִׁי.")
#stanza("Chanun Adonai v’tzadik, ve’loheinu m’racheim. Shomer p’ta’im Adonai, daloti v’li y’hoshia. Shuvi nafshi limnuchay’chi, ki Adonai gamal alay’chi. Ki chilatzta nafshi mimavet, et eini min dim’a, et ragli midechi. Et’haleich lifnei Adonai b’artzot hachayim.",
  "חַנּוּן יְיָ וְצַדִּיק וֵאלֹהֵינוּ מְרַחֵם. שֹׁמֵר פְּתָאיִם יְיָ דַּלֹּתִי וְלִי יְהוֹשִׁיעַ. שׁוּבִי נַפְשִׁי לִמְנוּחָיְכִי כִּי־יְיָ גָּמַל עָלָיְכִי. כִּי חִלַּצְתָּ נַפְשִׁי מִמָּוֶת אֶת־עֵינִי מִן־דִּמְעָה אֶת־רַגְלִי מִדֶּחִי. אֶתְהַלֵּךְ לִפְנֵי יְיָ בְּאַרְצוֹת הַחַיִּים.")
#stanza("He’emanti ki adabeir, ani aniti m’od. Ani amarti v’chofzi, kol ha’adam kozev.",
  "הֶאֱמַנְתִּי כִּי אֲדַבֵּר אֲנִי עָנִיתִי מְאֹד. אֲנִי אָמַרְתִּי בְחׇפְזִי כׇּל־הָאָדָם כֹּזֵב.")
// --- SH-33 half-Hallel bracket CLOSES; from here (v.12, Ma ashiv) sung on every Hallel occasion ---
#seasonal("Always", "v. 12 onward", "", "")  // bracket-close / resume cue (SH-33)
#stanza("Ma ashiv la’Adonai, kol tagmulohi alai. Kos y’shu’ot esa, uvshem Adonai ekra. N’darai la’Adonai ashaleim, negda na l’chol amo.",
  "מָה־אָשִׁיב לַיְיָ כׇּל־תַּגְמוּלוֹהִי עָלָי. כּוֹס־יְשׁוּעוֹת אֶשָּׂא וּבְשֵׁם יְיָ אֶקְרָא. נְדָרַי לַיְיָ אֲשַׁלֵּם נֶגְדָה־נָּא לְכׇל־עַמּוֹ.")
#stanza("Yakar b’einei Adonai hamavta lachasidav. Ana Adonai ki ani avdecha, ani avd’cha ben amatecha, pitachta l’moseirai. L’cha ezbach zevach toda, uvshem Adonai ekra. N’darai la’Adonai ashaleim, negda na l’chol amo.",
  "יָקָר בְּעֵינֵי יְיָ הַמָּוְתָה לַחֲסִידָיו. אָנָּה יְיָ כִּי־אֲנִי עַבְדֶּךָ אֲנִי־עַבְדְּךָ בֶּן־אֲמָתֶךָ פִּתַּחְתָּ לְמוֹסֵרָי. לְךָ־אֶזְבַּח זֶבַח תּוֹדָה וּבְשֵׁם יְיָ אֶקְרָא. נְדָרַי לַיְיָ אֲשַׁלֵּם נֶגְדָה־נָּא לְכׇל־עַמּוֹ.")
#stanza("B’chatzrot beit Adonai, b’tocheichi Y’rushalayim, hal’lu Yah.",  // ⚠ CGJ artifact in the Hebrew יְרוּשָׁלָ͏ִם — verbatim, check at typeset
  "בְּחַצְרוֹת בֵּית יְיָ בְּתוֹכֵכִי יְרוּשָׁלָ͏ִם הַלְלוּ־יָהּ.")
#engn(translates: (1, 6), "I love that the One hears my voice, my pleading — that You bent an ear to me, so all my days I will call. The cords of death wound round me, the straits of Sheol found me, and I met only trouble and grief; then I called on the name of the One: “Please — save my life.” Gracious is the One, and just; our God overflows with mercy. The One keeps the simple; I was brought low, and God saved me. Return, my soul, to your rest, for the One has been good to you — You freed my life from death, my eyes from tears, my feet from stumbling. I will walk before the One in the land of the living. I kept faith even when I said, “I am greatly afflicted”; even in my panic, when I said, “No one can be trusted.” How can I repay the One for all the One's goodness to me? I will lift the cup of rescue and call on the name of the One. My vows to the One I will keep, in the sight of all the people. Precious in the eyes of the One is the death of the faithful. O One — I am Your servant, Your servant, the child of Your handmaid; You have loosed my bonds. To You I will bring a thanksgiving-offering and call on the name of the One. My vows to the One I will keep, in the sight of all the people — in the courts of the house of the One, in your midst, Yerushalayim. Halleluyah!",
  [A psalm of rescue and gratitude — the voice of one pulled back from the edge, who answers not with a sacrifice of animals but with a raised cup and a promise kept in public. On half-Hallel days the tradition begins at “How can I repay,” leaving out the opening of near-death and rescue. Two of its lines have held readers for centuries: “Precious in the eyes of the One is the death of the faithful” — read less as a longing for death than as a promise that no faithful life is ever cheap in God's sight — and “I am Your servant, the child of Your handmaid,” the psalmist claiming the one bond worth keeping.])  // voice-pass done (Ps 116:15–17 now rendered)

#startprayer("Psalm 117 · Hal’lu et Adonai", "תְּהִלִּים קי״ז", sec: "Hallel & Kiddush", newpage: false, id: "hallel.psalm-117@shabbat-shacharit")
#stanza("Hal’lu et Adonai kol goyim, shab’chuhu kol ha’umim. Ki gavar aleinu chasdo, ve’emet Adonai l’olam, hal’lu Yah.",
  "הַלְלוּ אֶת־יְיָ כׇּל־גּוֹיִם שַׁבְּחוּהוּ כׇּל־הָאֻמִּים. כִּי־גָבַר עָלֵינוּ חַסְדּוֹ וֶאֱמֶת־יְיָ לְעוֹלָם הַלְלוּ־יָהּ.")
#engn(translates: 1, "Praise the One, all you nations; sing praise, all you peoples — for great is God’s love toward us, and the faithfulness of the One is forever. Halleluyah!",
  [The shortest chapter in all of Tehillim, and the most universal: two verses that call every nation and people into the praise. In a song about one people's rescue, this is the turn outward — the joy is meant for everyone.])  // voice-pass done

#startprayer("Psalm 118 · Hodu la’Adonai", "תְּהִלִּים קי״ח", sec: "Hallel & Kiddush", newpage: false, id: "hallel.psalm-118@shabbat-shacharit")
// --- HODU: responsorial opening. Leader calls the line, All answer "ki l'olam chasdo." GOLD (SH-32). ---

#chatimah("Hodu la’Adonai ki tov, ki l’olam chasdo.",  // GOLD refrain (SH-32) · Leader → All
  "הוֹדוּ לַיְיָ כִּי־טוֹב כִּי לְעוֹלָם חַסְדּוֹ.")
#stanza("Yomar na Yisra’el, ki l’olam chasdo. Yom’ru na veit Aharon, ki l’olam chasdo. Yom’ru na yir’ei Adonai, ki l’olam chasdo.",
  "יֹאמַר־נָא יִשְׂרָאֵל כִּי לְעוֹלָם חַסְדּוֹ. יֹאמְרוּ־נָא בֵית־אַהֲרֹן כִּי לְעוֹלָם חַסְדּוֹ. יֹאמְרוּ־נָא יִרְאֵי יְיָ כִּי לְעוֹלָם חַסְדּוֹ.", label: "All")
#stanza("Min hameitzar karati Yah, anani vamerchav Yah. Adonai li lo ira, ma ya’aseh li adam. Adonai li b’oz’rai, va’ani er’eh v’son’ai. Tov lachasot ba’Adonai mib’toach ba’adam. Tov lachasot ba’Adonai mib’toach bindivim.",
  "מִן־הַמֵּצַר קָרָאתִי יָּהּ עָנָנִי בַמֶּרְחָב יָהּ. יְיָ לִי לֹא אִירָא מַה־יַּעֲשֶׂה לִי אָדָם. יְיָ לִי בְּעֹזְרָי וַאֲנִי אֶרְאֶה בְשֹׂנְאָי. טוֹב לַחֲסוֹת בַּיְיָ מִבְּטֹחַ בָּאָדָם. טוֹב לַחֲסוֹת בַּיְיָ מִבְּטֹחַ בִּנְדִיבִים.")
#stanza("Kol goyim s’vavuni, b’shem Adonai ki amilam. Sabuni gam s’vavuni, b’shem Adonai ki amilam. Sabuni chidvorim, do’achu k’esh kotzim, b’shem Adonai ki amilam. Dacho d’chitani linpol, va’Adonai azarani.",
  "כׇּל־גּוֹיִם סְבָבוּנִי בְּשֵׁם יְיָ כִּי אֲמִילַם. סַבּוּנִי גַם־סְבָבוּנִי בְּשֵׁם יְיָ כִּי אֲמִילַם. סַבּוּנִי כִדְבוֹרִים דֹּעֲכוּ כְּאֵשׁ קוֹצִים בְּשֵׁם יְיָ כִּי אֲמִילַם. דַּחֹה דְחִיתַנִי לִנְפֹּל וַיְיָ עֲזָרָנִי.")
#stanza("Ozi v’zimrat Yah, vayhi li lishu’a. Kol rina vishu’a b’oholei tzadikim, y’min Adonai osa chayil. Y’min Adonai romeima, y’min Adonai osa chayil. Lo amut ki echyeh, va’asapeir ma’asei Yah. Yasor yis’rani Yah, v’lamavet lo n’tanani.",
  "עׇזִּי וְזִמְרָת יָהּ וַיְהִי־לִי לִישׁוּעָה. קוֹל רִנָּה וִישׁוּעָה בְּאׇהֳלֵי צַדִּיקִים יְמִין יְיָ עֹשָׂה חָיִל. יְמִין יְיָ רוֹמֵמָה יְמִין יְיָ עֹשָׂה חָיִל. לֹא־אָמוּת כִּי־אֶחְיֶה וַאֲסַפֵּר מַעֲשֵׂי יָהּ. יַסֹּר יִסְּרַנִּי יָּהּ וְלַמָּוֶת לֹא נְתָנָנִי.")
// --- PITCHU LI: v.19. GOLD (SH-32). ---
#chatimah("Pitchu li sha’arei tzedek, avo vam odeh Yah.",  // GOLD refrain (SH-32)
  "פִּתְחוּ־לִי שַׁעֲרֵי־צֶדֶק אָבֹא־בָם אוֹדֶה יָהּ.")
#stanza("Zeh hasha’ar la’Adonai, tzadikim yavo’u vo. Od’cha ki anitani, vat’hi li lishu’a. Even ma’asu habonim, hay’ta l’rosh pina. Me’et Adonai hay’ta zot, hi niflat b’eineinu.",
  "זֶה־הַשַּׁעַר לַיְיָ צַדִּיקִים יָבֹאוּ בוֹ. אוֹדְךָ כִּי עֲנִיתָנִי וַתְּהִי־לִי לִישׁוּעָה. אֶבֶן מָאֲסוּ הַבּוֹנִים הָיְתָה לְרֹאשׁ פִּנָּה. מֵאֵת יְיָ הָיְתָה זֹּאת הִיא נִפְלָאת בְּעֵינֵינוּ.")
// --- ZEH HAYOM: v.24. GOLD (SH-32). ---
#chatimah("Zeh hayom asa Adonai, nagila v’nism’cha vo.",  // GOLD refrain (SH-32)
  "זֶה־הַיּוֹם עָשָׂה יְיָ נָגִילָה וְנִשְׂמְחָה בוֹ.")
// --- ANA ADONAI: v.25, doubled plea. GOLD (SH-32). ---
#chatimah("Ana Adonai hoshia na. Ana Adonai hatzlicha na.",  // GOLD refrain (SH-32) · often sung twice
  "אָנָּא יְיָ הוֹשִׁיעָה נָּא אָנָּא יְיָ הַצְלִיחָה נָּא.")
#stanza("Baruch haba b’shem Adonai, beirachnuchem mibeit Adonai. El Adonai vaya’er lanu, isru chag ba’avotim ad karnot hamizbei’ach. Eli ata v’odeka, Elohai aromemeka.",
  "בָּרוּךְ הַבָּא בְּשֵׁם יְיָ בֵּרַכְנוּכֶם מִבֵּית יְיָ. אֵל יְיָ וַיָּאֶר לָנוּ אִסְרוּ־חַג בַּעֲבֹתִים עַד־קַרְנוֹת הַמִּזְבֵּחַ. אֵלִי אַתָּה וְאוֹדֶךָּ אֱלֹהַי אֲרוֹמְמֶךָּ.")
// --- HODU inclusio: v.29 repeats v.1. GOLD (SH-32) — the room re-gathers to close as it opened. ---
#chatimah("Hodu la’Adonai ki tov, ki l’olam chasdo.",  // GOLD refrain (SH-32) · inclusio close
  "הוֹדוּ לַיְיָ כִּי־טוֹב כִּי לְעוֹלָם חַסְדּוֹ.")
#eng(translates: (1, 2), "Give thanks to the One, who is good — whose love is forever. Let Israel say it; let the house of Aaron say it; let all who revere the One say it: God’s love is forever.")  // voice-pass done · Hodu (vv.1–4)
#eng(translates: (3, 4), "From the narrow place I called to Yah, and Yah answered me with wide-open space. The One is with me — I will not be afraid; what can a mere mortal do to me? The One is with me, among those who help me; I will yet look my enemies in the face. Better to shelter in the One than to trust in mortals; better to shelter in the One than to trust in the powerful. All the nations surrounded me — in the name of the One I cut them down. They swarmed around me, closed in on every side — in the name of the One I cut them down. They swarmed round me like bees, and were snuffed out like a fire of thorns — in the name of the One I cut them down. You shoved me hard, to make me fall — but the One helped me.")  // voice-pass done · vv.5–13 (enemies verses rendered plainly)
#eng(translates: 5, "Yah is my strength and my song, and has become my rescue. Voices of joy and rescue ring out in the tents of the just: the right hand of the One does mighty things. The right hand of the One is lifted high; the right hand of the One does mighty things. I will not die but live, and tell what Yah has done. Yah disciplined me hard — but did not hand me over to death.")  // voice-pass done · vv.14–18 (v.18 rendered plainly)
#keeptail[
#eng(translates: (6, 7), "Open for me the gates of justice — I will enter through them and thank Yah. This is the gate of the One; the just enter through it. I thank You, for You answered me and became my rescue. The stone the builders rejected has become the cornerstone; this is the One's doing, a wonder in our eyes.")  // voice-pass done · Pitchu li, vv.19–23 (rejected-cornerstone rendered)
#eng(translates: 8, "This is the day the One has made — let us be glad and rejoice in it.")  // voice-pass done · Zeh hayom (v.24)
#engn-near(translates: (9, 11), "O One, please — save us! O One, please — let us thrive! Blessed is the one who comes in the name of the One; from the house of the One we bless you. The One is God, who has given us light; bind the festival offering with cords, up to the horns of the altar. You are my God, and I thank You; my God, I lift You high. Give thanks to the One, who is good — God's love is forever.",
  [Psalm 118 is the Hallel's summit, and its most sung. It moves from the "narrow place" (#emph[hameitzar]) to wide-open rescue, and gathers the whole assembly into refrains everyone knows by heart: #emph[Hodu] — give thanks; #emph[Pitchu li] — open the gates; #emph[Zeh hayom] — this is the day; #emph[Ana Adonai] — please, save us. It opens and closes on the same line, so the song comes home to where it began.])  // voice-pass done
]

#startprayer("Blessing after the Hallel", "יְהַלְלוּךָ", sec: "Hallel & Kiddush", newpage: false, id: "hallel.blessing-after-the-hallel@shabbat-shacharit")
#stanza("Y’hal’lucha Adonai Eloheinu kol ma’asecha, vachasidecha tzadikim osei r’tzonecha, v’chol am’cha beit Yisra’el b’rina yodu vivar’chu vishab’chu vifa’aru vishor’ru viromemu v’ya’aritzu v’yakdishu v’yamlichu et shimcha malkeinu tamid. Ki l’cha tov l’hodot ul’shimcha na’eh l’zamer, ki me’olam v’ad olam ata El.",  // ⚠ Name יְיָ verbatim (→ יְיָ at typeset); ⚠ Metsudah source
  "יְהַלְלֽוּךָ יְיָ אֱלֹהֵֽינוּ כָּל־מַעֲשֶֽׂיךָ וַחֲסִידֶֽיךָ צַדִּיקִים עוֹשֵׂי רְצוֹנֶֽךָ וְכָל עַמְּךָ בֵּית יִשְׂרָאֵל בְּרִנָּה יוֹדוּ וִיבָרְכוּ וִישַׁבְּחוּ וִיפָאֲרוּ וִישׁוֹרְרוּ וִירוֹמְמוּ וְיַעֲרִֽיצוּ וְיַקְדִּֽישׁוּ וְיַמְלִֽיכוּ אֶת שִׁמְךָ מַלְכֵּֽנוּ תָּמִיד. כִּי לְךָ טוֹב לְהוֹדוֹת וּלְשִׁמְךָ נָאֶה לְזַמֵּר. כִּי מֵעוֹלָם וְעַד עוֹלָם אַתָּה אֵל.")
#sealn("Baruch ata Adonai, melech m’hulal batishbachot.",  // ⚠ Name יְיָ verbatim (→ יְיָ at typeset)
  "בָּרוּךְ אַתָּה יְיָ מֶֽלֶךְ מְהֻלָּל בַּתִּשְׁבָּחוֹת:")
#engn(translates: 1, "All Your works shall praise You, Eternal our God; and Your faithful — the just who do Your will — and all Your people, the house of Israel, will joyfully give thanks, bless, praise, glorify, sing, exalt, revere, sanctify, and declare the oneness of Your name, always. For to You it is good to give thanks, and to Your name fitting to sing — for from world to world, You are God.",
  [The Hallel closes as it lives: with more verbs for praise than any one voice can hold — a pile-up of thanking, blessing, singing, exalting, as if praise, once started, cannot find a place to stop.])  // provenance note (NOT reader-facing): this closing blessing came back in the Metsudah version — confirm base text at typeset (see open item 3)
#eng(translates: 2, "Blessed are You, Eternal One, sung in praises.")  // chatimah English; "Adonai" dropped from English (never in English — evening bare "Blessed are You" precedent) (pairs with the sealing line above)


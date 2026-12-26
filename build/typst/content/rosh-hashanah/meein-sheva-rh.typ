#import "../../book.typ": *

// ============================================================================
// ME'EIN SHEVA · RH-on-Shabbat (HANDOFF-MACHZOR-DRAFTING Wave 5, RH-SHAB-4b).
// A BRACKETED ALTERNATE for the years when RH Day 1 falls on Friday night: the
// Reader's sevenfold echo of the evening Amidah. Carried VERBATIM from the sibling
// content/shabbat/amidah-meein-sheva.typ (this file tracks that source), with the
// ONE High-Holiday change Daniel ruled (RH-SHAB-4): the Magen Avot seal
// הָאֵל הַקָּדוֹשׁ → הַמֶּלֶךְ הַקָּדוֹשׁ (ha’El → haMelech), as through the Ten Days
// (the swapped word is pulled from havdalah-rh.typ, not hand-typed).
// R-0803-512 (2026-08-24) SUPERSEDES the two no-rail-unit sentences that stood here and
// at the Vayechulu note below: the complex is no longer an in-flow bracket after the
// Day-1 evening Amidah -- it is a BACK-MATTER unit with a real id and a rail entry, and
// the evening seat carries a one-line reference to it.
// >> Gate #3 (Wave 6): the adapted footnote calendar-note is freshly worded.
// ============================================================================

// ===================== VAYECHULU (R-0803-140 / K-3) =====================
// Communal Vayechulu BEFORE Me'ein Sheva on the Shabbat first night, standing
// together, GILDED — the treatment the print-locked evening book gives the same
// words (content/shabbat/amidah-vayechulu.typ, whose #ts bytes this is). No
// #startprayer while it stood in flow: a bracketed conditional insert added no rail unit
// (RH-SHAB-4a). SUPERSEDED by R-0803-512 -- see the header note above; the unit is now
// wired in the manifest and in the addendum's opener like any other.
// Rubric + footnote FRESHLY WORDED: the evening footnote's "three times" is false
// here — the festival Amidah carries no Vayechulu, so on a Shabbat RH it is twice.
// R-0803-192 (2026-08-11): section-style intro so the bracketed block reads as its
// own liturgical section for the Shabbat-coinciding years, clearly skippable
// otherwise. The seasonal-insertions idiom (conditional rubric, then #startprayer
// whose title was deliberately UNMATCHED in the units registry). R-0803-512: the title is
// now MATCHED -- it names the addendum's first unit -- so the rail reads it. Title strings
// copied verbatim from
// shabbat/amidah-vayechulu.typ:2 and shabbat/amidah-meein-sheva.typ:2 — WAVE-M1.
// R-0803-512 (Daniel, 2026-08-24, READ-WAVE-2): the whole conditional complex MOVES to
// the back-matter addendum. Wrapped in a function and CALLED from there -- not one byte
// of Hebrew, transliteration or English leaves this file. It gains a real unit id and a
// rail entry, which the in-flow bracket deliberately did not have (RH-SHAB-4a).
#let meein-sheva-rh() = [
#conditional([On Shabbat only.])
#startprayer("Vayechulu & Me’ein Sheva", "וַיְכֻלּוּ · מֵעֵין שֶׁבַע", sec: "Shabbat Additions",
  id: "addendum.vayechulu-meein-sheva@rh-shabbat")

#ts([Vay’chulu hashamayim v’ha’aretz v’chol tz’va’am. Vay’chal Elohim bayom hash’vi’i m’lachto asher asa, vayishbot bayom hash’vi’i mikol m’lachto asher asa. Vay’varech Elohim et yom hash’vi’i vay’kadesh oto, #text(fill:GOLDD)[ki vo shavat mikol m’lachto asher bara Elohim la’asot.]],
  [וַיְכֻלּ֛וּ הַשָּׁמַ֥יִם וְהָאָ֖רֶץ וְכׇל־צְבָאָֽם׃ וַיְכַ֤ל אֱלֹהִים֙ בַּיּ֣וֹם הַשְּׁבִיעִ֔י מְלַאכְתּ֖וֹ אֲשֶׁ֣ר עָשָׂ֑ה וַיִּשְׁבֹּת֙ בַּיּ֣וֹם הַשְּׁבִיעִ֔י מִכׇּל־מְלַאכְתּ֖וֹ אֲשֶׁ֥ר עָשָֽׂה׃ וַיְבָ֤רֶךְ אֱלֹהִים֙ אֶת־י֣וֹם הַשְּׁבִיעִ֔י וַיְקַדֵּ֖שׁ אֹת֑וֹ #text(fill:GOLDD)[כִּ֣י ב֤וֹ שָׁבַת֙ מִכׇּל־מְלַאכְתּ֔וֹ אֲשֶׁר־בָּרָ֥א אֱלֹהִ֖ים לַעֲשֽׂוֹת׃]], gold:true)
#engn(translates: 1, "The heavens and the earth were finished, and all their vast array. On the seventh day God completed the work that had been made, and rested on the seventh day from all the work. And God blessed the seventh day and made it holy, because on it God rested from all the work of creation.",
  [Vayechulu is the Torah’s own account of the first Shabbat (Genesis 2). We rise and say it together, standing as witnesses — testifying that the world was made, and that rest is what completes it. On a Shabbat Rosh Hashanah the room says these verses twice: here, standing, and again over the Kiddush cup. The festival Amidah has its own middle blessing, so unlike an ordinary Friday night they are not said inside it.])

#stanza("Baruch ata Adonai Eloheinu ve’lohei imoteinu va’avoteinu — Elohei Sara, Elohei Rivka, Elohei Le’a, ve’lohei Rachel, Elohei Bilha, ve’lohei Zilpa; Elohei Avraham, Elohei Yitzchak, ve’lohei Ya’akov — ha’El hagadol hagibor v’hanora, El elyon koneh shamayim va’aretz.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, אֱלֹהֵי שָׂרָה אֱלֹהֵי רִבְקָה אֱלֹהֵי לֵאָה וֵאלֹהֵי רָחֵל אֱלֹהֵי בִּלְהָה וֵאלֹהֵי זִלְפָּה, אֱלֹהֵי אַבְרָהָם אֱלֹהֵי יִצְחָק וֵאלֹהֵי יַעֲקֹב, הָאֵל הַגָּדוֹל הַגִּבּוֹר וְהַנּוֹרָא, אֵל עֶלְיוֹן קוֹנֵה שָׁמַיִם וָאָרֶץ.", label:"The Opening")
// R-0803-192 (2026-08-11): folios 30–32 ruling — the English translations moved
// underneath their Hebrew paragraphs (blocks moved verbatim, none retyped) — WAVE-M1.
#eng(translates: 2, "Blessed are You, Eternal our God, God of our ancestors — God of Sarah, Rebecca, Leah, Rachel, Bilhah, and Zilpah; God of Abraham, Isaac, and Jacob — the great, the mighty, the awesome; God Most High, maker of heaven and earth.")
#stanza("Magen imahot v’avot bidvaro, m’chayeh hakol/meitim b’ma’amaro, haMelech hakadosh she’ein kamohu, hameniach l’amo b’yom Shabbat kodsho, ki vam ratza l’haniach lahem. L’fanav na’avod b’yir’a vafachad, v’nodeh lishmo b’chol yom tamid me’ein hab’rachot. El hahoda’ot, Adon hashalom, m’kadesh haShabbat um’varech shvi’i, umeniach bikdusha l’am m’dushnei oneg, zecher l’ma’asei v’reshit.",
  "מָגֵן אִמָּהוֹת וְאָבוֹת בִּדְבָרוֹ, מְחַיֵּה הַכֹּל/מֵתִים בְּמַאֲמָרוֹ, הַמֶּלֶךְ הַקָּדוֹשׁ שֶׁאֵין כָּמוֹהוּ, הַמֵּנִיחַ לְעַמּוֹ בְּיוֹם שַׁבַּת קָדְשׁוֹ, כִּי בָם רָצָה לְהָנִיחַ לָהֶם. לְפָנָיו נַעֲבוֹד בְּיִרְאָה וָפַחַד, וְנוֹדֶה לִשְׁמוֹ בְּכָל יוֹם תָּמִיד מֵעֵין הַבְּרָכוֹת. אֵל הַהוֹדָאוֹת, אֲדוֹן הַשָּׁלוֹם, מְקַדֵּשׁ הַשַּׁבָּת וּמְבָרֵךְ שְׁבִיעִי, וּמֵנִיחַ בִּקְדֻשָּׁה לְעַם מְדֻשְּׁנֵי עֹנֶג, זֵכֶר לְמַעֲשֵׂה בְרֵאשִׁית.", label:"Magen Avot — the sevenfold blessing")
#eng(translates: 3, "Shield of our ancestors by a word; giving life to all / reviving the dead by a spoken promise. The holy Sovereign, beyond compare, settles the people into rest on the holy day of Shabbat, for in them God delighted, to give them rest. Before this Presence we serve in awe and trembling, giving thanks to the Name every day, always, an echo of all the blessings. God of all gratitude, Source of peace, who hallows Shabbat and blesses the seventh day, giving rest in holiness to a people brimming with delight — a remembrance of creation.")
#stanza("Eloheinu ve’lohei imoteinu va’avoteinu r’tzeh vimnuchateinu, kad’sheinu b’mitzvotecha v’ten chelkeinu b’toratecha, sab’einu mituvecha v’samcheinu bishu’atecha, v’taher libeinu l’ovd’cha be’emet, v’hanchileinu Adonai Eloheinu b’ahava uvratzon Shabbat kodshecha, v’yanuchu vah Yisra’el m’kad’shei sh’mecha.",
  "אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ רְצֵה בִמְנוּחָתֵנוּ, קַדְּשֵׁנוּ בְּמִצְוֹתֶיךָ וְתֵן חֶלְקֵנוּ בְּתוֹרָתֶךָ, שַׂבְּעֵנוּ מִטּוּבֶךָ וְשַׂמְּחֵנוּ בִּישׁוּעָתֶךָ, וְטַהֵר לִבֵּנוּ לְעָבְדְּךָ בֶּאֱמֶת, וְהַנְחִילֵנוּ יְיָ אֱלֹהֵינוּ בְּאַהֲבָה וּבְרָצוֹן שַׁבַּת קָדְשֶׁךָ, וְיָנוּחוּ בָהּ יִשְׂרָאֵל מְקַדְּשֵׁי שְׁמֶךָ.")
#chatimah("Baruch ata Adonai m’kadesh haShabbat.",
  "בָּרוּךְ אַתָּה יְיָ מְקַדֵּשׁ הַשַּׁבָּת.")
#engn(translates: (4, 5), "Our God and God of our ancestors — take pleasure in our rest. Make us holy through Your mitzvot and give us our portion in Your Torah; fill us with Your goodness, gladden us with Your saving help, and make our hearts pure to serve You in truth. In love and favor, grant us Your holy Shabbat as our inheritance, and let Israel, who make Your Name holy, find rest in her. Blessed are You, Eternal One, who makes Shabbat holy.",
  [Me’ein Sheva — "an echo of the seven" — folds the whole Shabbat Amidah into one blessing the community sings aloud. It began as a kindness, from talmudic times: where synagogues stood out in the fields beyond the town, it gave latecomers time to finish and walk home safely (Shabbat 24b). Many liberal congregations dropped it; here it is again. (On Rosh Hashanah and through the Ten Days of Awe — as here — “ha’El hakadosh,” the holy God, becomes “haMelech hakadosh,” the holy Sovereign.)])
#rubric([Return to Kaddish Shalem — p. #folio-of("econcluding.kaddish-shalem@rh1-maariv").])
]

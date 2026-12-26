#import "../../book.typ": *
// MEMO-1 W2: seven unit bodies of this file now live in shared/torah-service-body.typ
// and are called below with NO arguments — their defaults reproduce this file's
// previous output byte-for-byte (proven by an exact page-level render diff).
// RH-1CD-2 (2026-07-28) moved four more the same way — Ein Kamocha, Vay'hi Binso'a,
// Sh'ma · Procession Call, L'cha Adonai HaGedulah — so the machzor prints the
// ark-opening and procession from this text rather than a second copy. Same
// contract: no arguments here, byte-identical page.
#import "../shared/torah-service-body.typ": ein-kamocha, vayhi-binsoa, shma-procession-call, lcha-adonai-hagedulah, blessing-before-torah, blessing-after-torah, mi-shebeirach-healing, vzot-hatorah, blessing-before-haftarah, blessings-after-haftarah, yhalelu, eitz-chayim

// Movement V · Torah Service — from spec-torah-service.md. Israel/country/Hatikvah + Y'kum Purkan CUT (SH-18/21); Av HaRachamim & community prayer KEPT (SH-21); Mi Shebeirach placeholder (SH-30). GOLD only on V'zot HaTorah (SH-31).

#ein-kamocha()

#vayhi-binsoa()
// OMIT (seasonal): the El erech apayim ×3 (festivals/YK/Hoshana Rabbah), Ribono shel olam
// (Shalosh Regalim/Sh'mini Atzeret), and Va'ani t'filati (Ps 69:14) alternates bundled in
// this Daat node are NOT plain-Shabbat text — route to back-matter Seasonal Insertions.

#startprayer("Av HaRachamim", "אַב הָרַחֲמִים", sec: "Torah Service", id: "torah.av-harachamim@shabbat-shacharit")
#conditional([Some Shabbatot; often omitted.])
#stanza("Av harachamim shochen m’romim, b’rachamav ha’atzumim hu yifkod b’rachamim hachasidim v’hay’sharim v’hat’mimim, k’hilot hakodesh shemas’ru nafsham al k’dushat haShem, hane’ehavim v’han’imim b’chayeihem uvmotam lo nifradu.",
  "אַב הָרַחֲמִים שׁוֹכֵן מְרוֹמִים, בְּרַחֲמָיו הָעֲצוּמִים הוּא יִפְקֹד בְּרַחֲמִים הַחֲסִידִים וְהַיְשָׁרִים וְהַתְּמִימִים, קְהִלּוֹת הַקֹּדֶשׁ שֶׁמָּסְרוּ נַפְשָׁם עַל קְדֻשַּׁת הַשֵּׁם, הַנֶּאֱהָבִים וְהַנְּעִימִים בְּחַיֵּיהֶם וּבְמוֹתָם לֹא נִפְרָדוּ.")
#stanza("Min’sharim kalu me’arayot gaveru, la’asot r’tzon konam v’chefetz tzuram. Yizk’rem Eloheinu l’tova im sh’ar tzadikei olam, v’yikom nikmat dam avadav hashafuch.",
  "מִנְּשָׁרִים קַלּוּ מֵאֲרָיוֹת גָּבֵרוּ, לַעֲשׂוֹת רְצוֹן קוֹנָם וְחֵפֶץ צוּרָם. יִזְכְּרֵם אֱלֹהֵינוּ לְטוֹבָה עִם שְׁאָר צַדִּיקֵי עוֹלָם, וְיִקּוֹם נִקְמַת דַּם עֲבָדָיו הַשָּׁפוּךְ.")
#stanza("Kakatuv b’torat Moshe ish ha’Elohim: harninu goyim amo, ki dam avadav yikom, v’nakam yashiv l’tzarav, v’chiper admato amo. V’al y’dei avadecha han’vi’im katuv lemor: v’nikeiti damam lo nikeiti, v’Adonai shochen b’Tziyon.",
  "כַּכָּתוּב בְּתוֹרַת מֹשֶׁה אִישׁ הָאֱלֹהִים: הַרְנִינוּ גוֹיִם עַמּוֹ, כִּי דַם עֲבָדָיו יִקּוֹם, וְנָקָם יָשִׁיב לְצָרָיו, וְכִפֶּר אַדְמָתוֹ עַמּוֹ. וְעַל יְדֵי עֲבָדֶיךָ הַנְּבִיאִים כָּתוּב לֵאמֹר: וְנִקֵּיתִי דָּמָם לֹא נִקֵּיתִי, וַיְיָ שֹׁכֵן בְּצִיּוֹן.")
#stanza("Uvchitvei hakodesh ne’emar: lama yom’ru hagoyim ayeh Eloheihem, yivada bagoyim l’eineinu nikmat dam avadecha hashafuch. V’omer: ki doresh damim otam zachar, lo shachach tza’akat anavim.",
  "וּבְכִתְבֵי הַקֹּדֶשׁ נֶאֱמַר: לָמָּה יֹאמְרוּ הַגּוֹיִם אַיֵּה אֱלֹהֵיהֶם, יִוָּדַע בַּגּוֹיִם לְעֵינֵינוּ נִקְמַת דַּם עֲבָדֶיךָ הַשָּׁפוּךְ. וְאוֹמֵר: כִּי דֹרֵשׁ דָּמִים אוֹתָם זָכָר, לֹא שָׁכַח צַעֲקַת עֲנָוִים.")
#stanza("V’omer: yadin bagoyim malei g’viyot, machatz rosh al eretz raba. Minachal baderech yishteh, al ken yarim rosh.",  // Ps 110:6–7 — closing proof-text restored in full from source 5-01 (SH-21 KEEP); nikud transplanted verbatim, maqaf→space + atnach commas matching this unit's prose treatment
  "וְאוֹמֵר: יָדִין בַּגּוֹיִם מָלֵא גְוִיּוֹת, מָחַץ רֹאשׁ עַל אֶרֶץ רַבָּה. מִנַּחַל בַּדֶּרֶךְ יִשְׁתֶּה, עַל כֵּן יָרִים רֹאשׁ.")
#eng(translates: 1, "Source of compassion who dwells on high — in Your vast mercy, remember with mercy the faithful, the upright, and the whole-hearted: the holy communities who gave their lives for the sanctification of the Name — beloved and cherished in their lives, and in their death not parted.")
#eng(translates: 2, "Swifter than eagles, stronger than lions, they did the will of the One who made them. Remember them, our God, for good, together with all the world’s righteous — and avenge the spilled blood of Your servants.")
#eng(translates: 3, "As it is written in the Torah of Moses, man of God: “Sing out, O nations, for this people — for the blood of God’s servants will be avenged, and vengeance returned upon their foes, and God will wipe clean the land of this people.” And by the hand of Your servant-prophets it is written: “I will hold their blood guiltless — I have not held it guiltless — and the Eternal dwells in Zion.”")
#eng(translates: 4, "And in the holy writings it is said: “Why should the nations say, Where is their God? — let there be known among the nations, before our eyes, the vengeance for the spilled blood of Your servants.” And it says: “For the One who requires blood remembers them, and has not forgotten the cry of the lowly.”")
// R-0803-13x (MZ-203 class, option B2): the closing English carries the
// footnote marker, whose entry does not fit in this page's notes area and
// splits across the leaf (154/439 chars — 285 orphaned, the majority of the
// Crusade-martyrs note, marker-less). Send the English and its note to the
// next page together; the four English blocks above stay put.
// Layout-only, no text changed.
#pagebreak(weak: true)
#engn(translates: 5, "And it says: “God will judge among the nations, heaping high the dead, crushing the head over a vast land — drinking from the brook along the way, and so lifting up the head.”",
  [Av HaRachamim was written after the First Crusade (1096), when whole Rhineland communities were slaughtered — or took their own lives — rather than convert. It is a memorial that asks not only remembrance but vindication; its four proof-texts (Deuteronomy 32:43, Joel 4:21, Psalm 79:10, and this closing Psalm 110:6–7) are gathered precisely to name that demand. Many liberal communities omit it, or keep only its opening line of memory; some recite it precisely because forgetting would be its own violence. #emph[This book keeps Av HaRachamim as memory.]])
// ✓ SH-21 KEEP: the closing proof-text (Ps 110:6–7, "yadin bagoyim malei g'viyot…") is now
// restored in full from source 5-01 (Hebrew transplanted verbatim; English + translit authored).
// Three biblical proof-texts complete — Deut 32:43 (stanza 3), Ps 79:10 (stanza 4), Ps 110:6–7
// (stanza 5). Prose pointing stays verified (SH-10 sweep 2026-08-05, vs Daat Siddur Ashkenaz) per the global ⚠ CHECK.

#shma-procession-call()

#lcha-adonai-hagedulah()

// QS3 RESOLVED by R-0803-356 (Daniel, 2026-08-16; SUPERSEDES MM-9 -- the CRC-practice
//   decision was made by Daniel in person, so this is no longer a call to make with the
//   people who call aliyot; it is made). Three call forms and three relational forms,
//   both parents. Still open and NOT addressed here: haKohen/haLevi/Yisra'el, the number
//   of aliyot, and whether the formula is set in Hebrew rather than as an English rubric.
#rubric([Each is called up by name.#footnote([#emph[Ya’amod] (he), #emph[ta’amod] (she), or #emph[na la’amod] (any of us) — then #"[name]" #emph[ben] / #emph[bat] / #emph[mibeit] #"[parents’ names]". The third call follows the Conservative movement’s 2022 guidance (CJLS, Orach Chayim 139:3); the third form of #emph[ben] and #emph[bat] follows the Nonbinary Hebrew Project.])])

#blessing-before-torah()

#blessing-after-torah()

#startprayer("Birkat HaGomel", "בִּרְכַּת הַגּוֹמֵל", sec: "Torah Service", id: "torah.birkat-hagomel@shabbat-shacharit")
#conditional([After coming safely through danger.])
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, hagomel l’chayavim tovot, sheg’malani kol tov.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, הַגּוֹמֵל לְחַיָּבִים טוֹבוֹת, שֶׁגְּמָלַנִי כָּל טוֹב.")
#stanza("Mi sheg’mal’cha tov, hu yigmal’cha kol tov, sela.",
  "מִי שֶׁגְּמָלְךָ טוֹב, הוּא יִגְמָלְךָ כָּל טוֹב, סֶלָה.", label: "All")
#eng(translates: 1, "Blessed are You, Eternal our God, Source of the universe, who grants goodness even to those who fall short — for You have granted me every goodness.")  // SH-20: "Source of the universe" for melech ha'olam
#engn(translates: 2, "May the One who granted you goodness grant you every goodness, always.",
  [HaGomel is said after coming safely through danger — recovery from illness, childbirth, a hard journey, any deliverance (Berakhot 54b names four). Its striking phrase is #emph[hagomel l'chayavim tovot], "who grants good to those who fall short." The good is not owed, and comes anyway. The community answers with a blessing of its own.])

// Mi Shebeirach — Healing (SH-30): classical public-domain formula; the sung
// Friedman/Setel setting is under copyright (licensed-local, never committed).
// MOVED to shared/torah-service-body.typ (C3, 2026-07-26) so the machzor prints
// the same source instead of a third copy. The defaults reproduce this call
// byte-for-byte; the page must be pixel-identical, and that is proven.
#mi-shebeirach-healing()

#startprayer("El Na R’fa Na", "אֵל נָא רְפָא נָא", sec: "Torah Service", id: "torah.el-na-rfa-na@shabbat-shacharit")
#ts("Vayitz’ak Moshe el Adonai lemor: El na r’fa na lah.",
  "וַיִּצְעַ֣ק מֹשֶׁ֔ה אֶל־יְיָ֖ לֵאמֹ֑ר אֵ֕ל נָ֛א רְפָ֥א נָ֖א לָֽהּ׃")  // #ts = trope-stanza helper (Ezra SIL via hbt); file must define #let ts as maariv-after.typ does
#engn(translates: 1, "And Moses cried out to the Eternal: Please, God — heal her, please.",
  [Numbers 12:13 — Moses' prayer when his sister Miriam was struck with illness. Its bare, doubled #emph[na… na] ("please… please") has made it, for many communities, the congregation's own cry for anyone who is sick.])

#vzot-hatorah()

#blessing-before-haftarah()

#blessings-after-haftarah()

// Birkat HaChodesh (Shabbat M'varchim only) — SH-19 TRADITIONAL only; text from source 5-13
// (Daat/Ashkenaz base, plene per Torat Emet 357). Falk "Book of Blessings" DROPPED (SH-19, in copyright).
#startprayer("Blessing the New Month", "בִּרְכַּת הַחֹדֶשׁ", sec: "Torah Service", newpage: true, id: "torah.blessing-the-new-month@shabbat-shacharit")
#conditional([The Shabbat before a new moon.])

#stanza("Y’hi ratzon mil’fanecha Adonai Eloheinu v’Elohei imoteinu va’avoteinu, shet’chadesh aleinu et hachodesh hazeh l’tova v’livracha. V’titen lanu chayim arukim, chayim shel shalom, chayim shel tova, chayim shel b’racha, chayim shel parnasa, chayim shel chilutz atzamot, chayim sheyeish bahem yir’at shamayim v’yir’at cheit, chayim she’ein bahem busha uchlima, chayim shel osher v’chavod, chayim shet’hei vanu ahavat Torah v’yir’at shamayim, chayim sheyimal’u mishalot libeinu l’tova, amen sela.",
  "יְהִי רָצוֹן מִלְּפָנֶיךָ יְיָ אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, שֶׁתְּחַדֵּשׁ עָלֵינוּ אֶת הַחֹדֶשׁ הַזֶּה לְטוֹבָה וְלִבְרָכָה. וְתִתֶּן לָנוּ חַיִּים אֲרוּכִים, חַיִּים שֶׁל שָׁלוֹם, חַיִּים שֶׁל טוֹבָה, חַיִּים שֶׁל בְּרָכָה, חַיִּים שֶׁל פַּרְנָסָה, חַיִּים שֶׁל חִלּוּץ עֲצָמוֹת, חַיִּים שֶׁיֵשׁ בָּהֶם יִרְאַת שָׁמַיִם וְיִרְאַת חֵטְא, חַיִּים שֶׁאֵין בָּהֶם בּוּשָׁה וּכְלִמָּה, חַיִּים שֶׁל עֹשֶׁר וְכָבוֹד, חַיִּים שֶׁתְּהֵא בָנוּ אַהֲבַת תּוֹרָה וְיִרְאַת שָׁמַיִם, חַיִּים שֶׁיִּמָלְאוּ מִשְׁאֲלוֹת לִבֵּנוּ לְטוֹבָה, אָמֵן סֶלָה.")
#stanza("Mi she’asa nisim l’imoteinu va’avoteinu v’ga’al otam me’avdut l’cheirut, hu yig’al otanu b’karov vikabeitz nidacheinu me’arba kanfot ha’aretz, chaverim kol Yisra’el, v’nomar amen.",
  "מִי שֶׁעָשָׂה נִסִּים לְאִמּוֹתֵינוּ וַאֲבוֹתֵינוּ וְגָאַל אוֹתָם מֵעַבְדוּת לְחֵרוּת, הוּא יִגְאַל אוֹתָנוּ בְּקָרוֹב וִיקַבֵּץ נִדָּחֵינוּ מֵאַרְבַּע כַּנְפוֹת הָאָרֶץ, חֲבֵרִים כָּל יִשְׂרָאֵל, וְנֹאמַר אָמֵן.")
#stanza("Rosh chodesh [___] yihyeh b’yom [___] haba aleinu v’al kol Yisra’el l’tova.",
  "רֹאשׁ חֹדֶשׁ ___ יִהְיֶה בְּיוֹם ___ הַבָּא עָלֵינוּ וְעַל כָּל יִשְׂרָאֵל לְטוֹבָה.")  // TEMPLATE SLOTS: month name + day(s) filled per occasion; traditional print shows "פלוני" placeholders — layout pass owed (5-13 open note 3)
#stanza("Y’chad’sheihu haKadosh baruch hu aleinu v’al kol amo beit Yisra’el b’chol makom shehem, l’tova v’livracha, l’sason ulsimcha, lishua ulnechama, l’farnasa tova ulchalkala, l’chayim ulshalom, lishmuot tovot, v’livsorot tovot, v’lirfua sh’leima, v’ligula k’rova, v’nomar amen.",
  "יְחַדְּשֵׁהוּ הַקָּדוֹשׁ בָּרוּךְ הוּא עָלֵינוּ וְעַל כָּל עַמּוֹ בֵּית יִשְׂרָאֵל בְּכָל מָקוֹם שֶׁהֵם, לְטוֹבָה וְלִבְרָכָה, לְשָׂשׂוֹן וּלְשִׂמְחָה, לִישׁוּעָה וּלְנֶחָמָה, לְפַרְנָסָה טוֹבָה וּלְכַלְכָּלָה, לְחַיִּים וּלְשָׁלוֹם, לִשְׁמוּעוֹת טוֹבוֹת, וְלִבְשׂוֹרוֹת טוֹבוֹת, וְלִרְפוּאָה שְׁלֵמָה, וְלִגְאוּלָה קְרוֹבָה, וְנֹאמַר אָמֵן.")  // Daat base (l'chayim ulshalom, not Torat Emet's l'chayim tovim)
#seasonmark[In winter, add before "for full healing": v'lig'shamim b'itam — וְלִגְשָׁמִים בְּעִתָּם ("and for rains in their season")]
#eng(translates: 1, "May it be Your will, Eternal our God and God of our ancestors, to renew this month for us for goodness and blessing. Give us a long life — a life of peace, a life of goodness, a life of blessing, a life of sustenance, a life of vigor in our bones, a life that holds awe of heaven and a wariness of wrongdoing, a life free of shame and disgrace, a life of abundance and honor, a life in which the love of Torah and the awe of heaven live in us, a life in which the longings of our heart are filled toward the good. Amen, selah.")
#eng(translates: 2, "The One who made miracles for our ancestors and redeemed them from slavery to freedom — may that One redeem us soon, and gather our scattered ones from the four corners of the earth. All Israel are one fellowship. And let us say: Amen.")
#eng(translates: 3, "The new moon of [month] falls on [day] — coming to us, and to all Israel, for good.")
#engn(translates: 4, "May the Holy One of blessing renew it for us, and for all the people, the house of Israel, wherever they are — for goodness and blessing, for gladness and joy, for rescue and comfort, for good sustenance and support, for life and for peace, for good reports and good news, for full healing, and for a redemption drawing near. And let us say: Amen.",
  [Birkat HaChodesh is said only on the Shabbat before a new moon — Shabbat M'varchim, "the Shabbat that blesses" — and never before Rosh HaShanah, whose new moon the tradition says God blesses alone. The opening #emph[Y'hi ratzon] began as Rav's own private prayer at the close of the daily Amidah (Berakhot 16b), later borrowed by Ashkenazi communities as a blessing for the coming month. Announcing the day of the new moon aloud was once how a community set its calendar together; we keep the words even now that the date is fixed.])

// CUT (SH-21) — Y'kum Purkan (the two Aramaic communal prayers) is not in this book.

// PLACEHOLDER — bilingual Hebrew/Arabic peace prayer, "~ based on teaching of Rabbi Nachman
// of Bratzlav" (CRC 2019, pp. 91–92). Q9: confirm keep/cut + rights on the specific bilingual
// arrangement before setting. Attribution line required if kept.
// #startprayer("A Prayer for Peace", "תְּפִלָּה לַשָּׁלוֹם", sec: "Torah Service")

// CUT (SH-18) — no Prayer for the State of Israel in this book. Do NOT set.
// #startprayer("A Prayer for the State of Israel", "תְּפִלָּה לִשְׁלוֹם הַמְּדִינָה", sec: "Torah Service")

// CUT (SH-18) — no Hatikvah in this book. Do NOT set.
// #startprayer("Hatikvah · The Hope", "הַתִּקְוָה", sec: "Torah Service")

#yhalelu()

#startprayer("Psalm 29 · Mizmor l’David", "מִזְמוֹר לְדָוִד", sec: "Torah Service", id: "torah.psalm-29@shabbat-shacharit")
// Ps 29 reused VERBATIM from evening build/typst/content/shabbat/psalms-B.typ (protocol §2):
// Hebrew (maqafs + the evening's defective וְשִׂרְיֹן) AND the "Holy One" English — do not re-translate.
#stanza("Mizmor l’David. Havu la’Adonai b’nei elim, havu la’Adonai kavod va’oz. Havu la’Adonai k’vod sh’mo, hishtachavu la’Adonai b’hadrat kodesh.",
  "מִזְמוֹר לְדָוִד הָבוּ לַיְיָ בְּנֵי אֵלִים הָבוּ לַיְיָ כָּבוֹד וָעֹז. הָבוּ לַיְיָ כְּבוֹד שְׁמוֹ הִשְׁתַּחֲווּ לַיְיָ בְּהַדְרַת־קֹדֶשׁ.")
#stanza("Kol Adonai al hamayim, El hakavod hir’im, Adonai al mayim rabim. Kol Adonai bakoach, kol Adonai behadar. Kol Adonai shover arazim, vay’shaber Adonai et arzei haL’vanon. Vayarkidem k’mo egel, L’vanon v’Siryon k’mo ven r’emim.",
  "קוֹל יְיָ עַל־הַמָּיִם אֵל־הַכָּבוֹד הִרְעִים יְיָ עַל־מַיִם רַבִּים. קוֹל־יְיָ בַּכֹּחַ קוֹל יְיָ בֶּהָדָר. קוֹל יְיָ שֹׁבֵר אֲרָזִים וַיְשַׁבֵּר יְיָ אֶת־אַרְזֵי הַלְּבָנוֹן. וַיַּרְקִידֵם כְּמוֹ־עֵגֶל לְבָנוֹן וְשִׂרְיֹן כְּמוֹ בֶן־רְאֵמִים.")
#stanza("Kol Adonai chotzev lahavot esh. Kol Adonai yachil midbar, yachil Adonai midbar Kadesh. Kol Adonai y’cholel ayalot vayechesof y’arot, uvheichalo kulo omer kavod.",
  "קוֹל־יְיָ חֹצֵב לַהֲבוֹת אֵשׁ. קוֹל יְיָ יָחִיל מִדְבָּר יָחִיל יְיָ מִדְבַּר קָדֵשׁ. קוֹל יְיָ יְחוֹלֵל אַיָּלוֹת וַיֶּחֱשֹׂף יְעָרוֹת וּבְהֵיכָלוֹ כֻּלּוֹ אֹמֵר כָּבוֹד.")
#stanza("Adonai lamabul yashav, vayeshev Adonai melech l’olam. Adonai oz l’amo yiten, Adonai y’varech et amo vashalom.",
  "יְיָ לַמַּבּוּל יָשָׁב וַיֵּשֶׁב יְיָ מֶלֶךְ לְעוֹלָם. יְיָ עֹז לְעַמּוֹ יִתֵּן יְיָ יְבָרֵךְ אֶת־עַמּוֹ בַשָּׁלוֹם.")
#eng(translates: 1, "A song of David. Give to the Holy One, you children of the mighty — give glory and strength. Give the glory due to the Name; bow before the One in the beauty of holiness.")
#eng(translates: 2, "The voice of the Holy One over the waters — the God of glory thunders, over the vast waters. The voice, in power; the voice, in splendor. The voice shatters cedars, splinters the cedars of Lebanon, makes the mountains skip like a calf, Lebanon and Sirion like a young wild ox.")
#engn(translates: (3, 4), [The voice carves out flames of fire; the voice makes the wilderness shudder, shakes the wilderness of Kadesh; the voice sends the deer into labor and strips the forests bare — and in the sanctuary, everything cries out: #emph[kavod]. Above the flood the Holy One was enthroned, and reigns as sovereign of all, forever. May the Holy One give strength to this people; may the Holy One bless this people with peace.],
  [Psalm 29 counts the voice of HaShem seven times — a storm rolling in off the sea, over the mountains, into the desert. It ends where the storm cannot: in peace. The rabbis heard in its seven voices the seven blessings of the Shabbat Amidah.])

#eitz-chayim()

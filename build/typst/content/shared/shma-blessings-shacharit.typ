#import "../../book.typ": *
// RH-1B-14 (Daniel, Wave 1B): the machzor capitalizes the divine Name in all
// positions; the shipped volumes keep their bytes. Call sites wrap in #context.
// Default false → the evening and Shacharit are byte-identical.
#let nm() = if ss-edition.get().at("divine-caps", default: false) { "Name" } else { "name" }
#import "maariv-shma.typ": maariv-shma

// SH'MA & ITS BLESSINGS — the whole morning movement, shared (MEMO-1 W3, 2026-07-26).
// Every line below was MOVED from shacharit/shma-blessings.typ, not re-derived: MEMO-1
// is a promotion wave, not an authoring wave (MM-1). The DEFAULTS REPRODUCE THE
// SHACHARIT CALLER'S OUTPUT BYTE-FOR-BYTE; the machzor calls the same function with its
// own AR-3 ids, SA-4's gold seal grammar, and no separate Emet v'Yatziv rail unit.
//
// Parameters
//   sec:          the volume's section name (book.typ normalizes ’ → ' on lookup)
//   id-stem:      AR-3 occasion-service stem, e.g. "shabbat-shacharit" / "rh-shacharit"
//   yotzer:       "shabbat" — the only track set so far. MM-3 rules BOTH tracks for the
//                 machzor (weekday/Yom-Tov body + bracketed Shabbat); the weekday text and
//                 MM-3a's inline track device are W4, so this asserts rather than silently
//                 printing nothing — the ee7bd3b failure mode (see the caller's note).
//   gold-seals:   false = Shacharit's SH-40/SH-31 grammar (gold only on the Sh'ma Exodus
//                 close and Ga'al Yisra'el); true = SA-4, every chatimah gold (the machzor).
//                 The Yotzer K'dushah lines stay plain #stanza in BOTH volumes — SH-40
//                 reserves the gold K'dushah for the Amidah, and SA-4 gilds chatimot only.
//   emet-unit:    true = Emet v'Yatziv is its own rail unit (Shacharit, 7 morning units);
//                 false = its text sits inside Mi Chamocha, whose submark opens there
//                 instead (the machzor's six-unit morning list).
//   vahavta-name: the V'ahavta submark's name, so each volume's manifest resolves it
//                 ("V’ahavta & Tzitzit" / "V'ahavta").
//   vahavta-slug: that unit's AR-3 slug, so each volume keeps its shipped id.
//   interleave:   R-0803-189 (2026-08-11, WAVE-SH): true sets each English paragraph directly
//                 under the Hebrew paragraph it translates — for Ahavah Rabbah, the Sh'ma core
//                 (forwarded to maariv-shma's own interleave:, added in WAVE-M1), and Emet
//                 v'Yatziv / Mi Chamocha morning: exactly the units whose English shipped
//                 grouped. Yotzer Or is NOT restructured (parking-lot). Each English block is
//                 bound once and emitted in one of two orders, so no line is written twice; the
//                 default (false) reproduces the Shabbat SHACHARIT output byte-for-byte.
//
// The Sh'ma core (Sh'ma, V'ahavta, the second and third paragraphs, and the GOLD Exodus
// close) is NOT restated here: it is reused by reference from shared/maariv-shma.typ,
// per SH-24 (morning mirrors evening exactly).
#let morning-shma-blessings(
  sec: "Sh’ma & Its Blessings",
  id-stem: "shabbat-shacharit",
  declare-pairs: none,
  yotzer: "shabbat",
  gold-seals: false,
  gold-run: false,
  imahot: true,               // item 55 — v'imoteinu in Ahavah Rabbah (folio 61)
  emet-no-dash: false,        // item 60 — the dash after "True" dies in the ENGLISH ONLY
  shma-hide-markers: false,   // item 58 — folio 63's two footnote markers go invisible
  shma-second-par-note: true, // item 59 — folio 64 loses the "first paragraph, above" note
  emet-unit: true,
  // HANDOFF-CODE-LAYOUT §1 census item 6 (2026-08-20): the machzor's Mi Chamocha
  // shared a page with Emet v'Yatziv and is ruled to start fresh. Defaulted FALSE,
  // because shacharit/shma-blessings.typ takes this same emet-unit: true branch and
  // its Mi Chamocha already starts fresh — the order says do not touch it.
  mi-chamocha-newpage: false,
  mi-chamocha-at-song: false,
  shma-head-lift: 0pt,
  shma-pair-spacing: 13pt,
  shma-jps: false,
  vahavta-name: "V’ahavta & Tzitzit",
  vahavta-slug: "vahavta-tzitzit",
  interleave: false,

  // false takes MHN's cut -- Al avoteinu / Al harishonim / chok v'lo ya'avor (all three
  // inside one stanza), the whole Emet she'atah hu stanza, the whole Ezrat avoteinu stanza,
  // and the plague narrative inside Mimitzrayim g'altanu. Every English block that renders
  // dropped Hebrew is gated with it, so `interleave:` needs no separate handling: the
  // bindings themselves go empty, and BOTH emission orders inherit the gate.
  emet-central: true,

  // volumes stay byte-identical; the machzor passes an amended note. Our note read as
  // though Reform's settled instinct were to cut the line -- true of the Union Prayer Book
  // and Gates of Repentance, FALSE of the current CCAR machzor, whose selection this wave
  // has just adopted. A falsified note is a ruled defect class, and the string is shared by
  // three volumes, so it is gated rather than edited.
  or-chadash-note: none,
  kuma-note: none,
) = [
#let tp(sh, rh) = if declare-pairs == "shabbat" { sh } else if declare-pairs == "rh" { rh } else { none }
#assert(declare-pairs in (none, "shabbat", "rh"), message: "morning-shma-blessings(): declare-pairs names a caller's segmentation — none, \"shabbat\" or \"rh\"")
#assert(yotzer in ("shabbat", "weekday-yomtov", "both", "mhn"), message: "morning-shma-blessings(): unknown yotzer track \"" + yotzer + "\"")
#let seal = if gold-seals { chatimah } else { sealn }

#startprayer("Bar’chu", "בָּרְכוּ", sec: sec, id: "shma.barchu@" + id-stem)

#stanza("Barchu et Adonai ham’vorach.",
  "בָּרְכוּ אֶת יְיָ הַמְבֹרָךְ.")
#stanza("Baruch Adonai ham’vorach l’olam va’ed.",
  "בָּרוּךְ יְיָ הַמְבֹרָךְ לְעוֹלָם וָעֶד.", label: "All")
#eng(translates: tp(1, 1), "Bless the Eternal, Source of blessing.")
#engn(translates: tp(2, 2), "Blessed is the Eternal, Source of blessing, now and forever.",
  [Bar’chu is the formal call to public prayer — the moment the gathering becomes a community. The Talmud teaches that these words require a minyan — a person praying alone cannot say them (Mishnah Megillah 4:3 and Megillah 23b: ein por’sin al Sh’ma with fewer than ten); Berakhot 21b makes the same point about the individual and the K’dushah.])

#startprayer("Yotzer Or", "יוֹצֵר אוֹר", sec: sec, id: "shma.yotzer-or@" + id-stem)
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, yotzer or uvore choshech, oseh shalom uvore et hakol.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, יוֹצֵר אוֹר וּבוֹרֵא חֹשֶׁךְ, עֹשֶׂה שָׁלוֹם וּבוֹרֵא אֶת הַכֹּל.")
// ---- the Yotzer Or fork (MM-3): each run is bound once and placed once, so no
//      line of liturgy is written twice and each branch controls only ORDER ----
#let open-en = [   // the opening b’rachah’s English — common to both tracks
#eng(translates: tp(1, 1), "Blessed are You, Eternal our God, Source of the universe, who forms light and creates dark, who makes peace and creates all things.")
]
// MK-10 (K3): the weekday Hame'ir stanza's shipped literals, SPLIT after Psalms 104:24 --
// which is where MHN's cut lands, and (because our text sets Mah rabu ma'asecha inside the
// same stanza) is the clause the cut lands after. HM-A + " " + HM-B is the shipped string
// character for character. Bytes MOVED, never retyped.
#let HM-A-TR = "Hame’ir la’aretz v’ladarim aleha b’rachamim, uvtuvo m’chadesh b’chol yom tamid ma’aseh v’reishit. Mah rabu ma’asecha Adonai, kulam b’chochma asita, mal’ah ha’aretz kinyanecha."
#let HM-A-HE = "הַמֵּאִיר לָאָרֶץ וְלַדָּרִים עָלֶיהָ בְּרַחֲמִים, וּבְטוּבוֹ מְחַדֵּשׁ בְּכָל יוֹם תָּמִיד מַעֲשֵׂה בְרֵאשִׁית. מָה־רַבּוּ מַעֲשֶׂיךָ יְיָ, כֻּלָּם בְּחׇכְמָה עָשִׂיתָ, מָלְאָה הָאָרֶץ קִנְיָנֶךָ."
#let HM-B-TR = "Hamelech ham’romam l’vado me’az, ham’shubach v’hamfo’ar v’hamitnase mimot olam. Elohei olam, b’rachamecha harabim rachem aleinu, adon uzeinu, tzur misgabeinu, magen yish’einu, misgav ba’adeinu."
#let HM-B-HE = "הַמֶּלֶךְ הַמְרוֹמָם לְבַדּוֹ מֵאָז, הַמְשֻׁבָּח וְהַמְּפֹאָר וְהַמִּתְנַשֵּׂא מִימוֹת עוֹלָם. אֱלֹהֵי עוֹלָם, בְּרַחֲמֶיךָ הָרַבִּים רַחֵם עָלֵינוּ, אֲדוֹן עֻזֵּנוּ, צוּר מִשְׂגַּבֵּנוּ, מָגֵן יִשְׁעֵנוּ, מִשְׂגָּב בַּעֲדֵנוּ."
// MK-10 / payload §2.2·3: a SUFFIX TRIM of the same English, landing exactly where the
// Hebrew lands. No stitch -- the kept half already closes on a full stop.
#let HM-A-EN = "You light the earth and those who live upon it, in mercy, and in Your goodness renew, each day, always, the work of creation. How many are Your works, Eternal One — all of them made in wisdom; the earth is full of what You have made."
#let HM-B-EN = " You alone have been lifted high from of old — praised, glorified, exalted from days beyond memory. Be merciful with us, God of all time, out of Your great mercy — our strength, our sheltering rock, the shield that saves us, the fastness at our side."
// MK-12 (K3): sh-lael's third stanza, SPLIT three ways. TB-A + " " + TB-B + " " + TB-C is
// the shipped literal. R-0803-488(4) rules the machzor onto MHN's single stanza in the
// Titbarach moshi'einu form, with its מַעֲשֵׂי pointing -- so the machzor arm is TB-A + TB-C
// and the dropped middle is bashamayim mimaal. THE ONE STITCH IN THE HEBREW COLUMN is in
// the TRANSLITERATION: segment A ran on into the dropped clause with a comma, so the
// machzor arm closes it with a full stop. The Hebrew needs no stitch -- יִתְפָּאַר already ends
// the clause. The stitched string is derived from A's own bytes, so it cannot drift.
#let TB-A-TR = "Shimcha Adonai Eloheinu yitkadash, v’zichr’cha malkeinu yitpa’ar,"
#let TB-A-MHN-TR = "Shimcha Adonai Eloheinu yitkadash, v’zichr’cha malkeinu yitpa’ar."
#let TB-A-HE = "שִׁמְךָ יְיָ אֱלֹהֵינוּ יִתְקַדַּשׁ. וְזִכְרְךָ מַלְכֵּנוּ יִתְפָּאַר."
#let TB-B-TR = "bashamayim mima’al v’al ha’aretz mitachat."
#let TB-B-HE = "בַּשָּׁמַיִם מִמַּעַל וְעַל הָאָרֶץ מִתָּחַת:"
#let TB-C-TR = "Titbarach moshi’einu al shevach ma’asei yadecha, v’al m’orei or she’asita y’fa’arucha sela."
#let TB-C-HE = "תִּתְבָּרַךְ מוֹשִׁיעֶנּוּ עַל שֶׁבַח מַעֲשֵׂי יָדֶיךָ. וְעַל מְאוֹרֵי אוֹר שֶׁעָשִׂיתָ יְפָאֲרוּךָ סֶלָה."
// MK-12 / payload §2.3: an INTERIOR EXCISION of the same English. The sentence closes on
// its own full stop; one em-dash remains, so there is no pileup.
#let TB-EN-A = "May Your Name, our God, be hallowed, and the memory of You be glorified"
#let TB-EN-CUT = " — in the heavens above and on the earth below. "
#let TB-EN-B = "Be blessed, our Deliverer, for the splendor of the work of Your hands; and for the lights of light that You made — let them glorify You, Selah."
#let sh-he = [   // Shabbat track: Hakol yoducha + the Shabbat Hame’ir
#stanza("Hakol yoducha, v’hakol y’shab’chucha, v’hakol yom’ru ein kadosh k’Adonai. Hakol y’rom’mucha sela, yotzer hakol. Ha’El hapoteach b’chol yom daltot sha’arei mizrach, uvokea chalonei rakia, motzi chama mim’komah ulvana mim’chon shivtah, ume’ir la’olam kulo ulyosh’vav shebara b’midat harachamim.",
  "הַכֹּל יוֹדוּךָ, וְהַכֹּל יְשַׁבְּחוּךָ, וְהַכֹּל יֹאמְרוּ אֵין קָדוֹשׁ כַּיְיָ. הַכֹּל יְרוֹמְמוּךָ סֶּלָה, יוֹצֵר הַכֹּל. הָאֵל הַפּוֹתֵחַ בְּכָל יוֹם דַּלְתוֹת שַׁעֲרֵי מִזְרָח, וּבוֹקֵעַ חַלּוֹנֵי רָקִיעַ, מוֹצִיא חַמָּה מִמְּקוֹמָהּ וּלְבָנָה מִמְּכוֹן שִׁבְתָּהּ, וּמֵאִיר לָעוֹלָם כֻּלּוֹ וּלְיוֹשְׁבָיו שֶׁבָּרָא בְּמִדַּת הָרַחֲמִים.")
#stanza("Hame’ir la’aretz v’ladarim aleha b’rachamim, uvtuvo m’chadesh b’chol yom tamid ma’aseh v’reishit. Hamelech ham’romam l’vado me’az, ham’shubach v’hamfo’ar v’hamitnase mimot olam. Elohei olam, b’rachamecha harabim rachem aleinu, adon uzeinu, tzur misgabeinu, magen yish’einu, misgav ba’adeinu.",
  "הַמֵּאִיר לָאָרֶץ וְלַדָּרִים עָלֶיהָ בְּרַחֲמִים, וּבְטוּבוֹ מְחַדֵּשׁ בְּכָל יוֹם תָּמִיד מַעֲשֵׂה בְרֵאשִׁית. הַמֶּלֶךְ הַמְרוֹמָם לְבַדּוֹ מֵאָז, הַמְשֻׁבָּח וְהַמְּפֹאָר וְהַמִּתְנַשֵּׂא מִימוֹת עוֹלָם. אֱלֹהֵי עוֹלָם, בְּרַחֲמֶיךָ הָרַבִּים רַחֵם עָלֵינוּ, אֲדוֹן עֻזֵּנוּ, צוּר מִשְׂגַּבֵּנוּ, מָגֵן יִשְׁעֵנוּ, מִשְׂגָּב בַּעֲדֵנוּ.")
]
#let sh-en = [
#eng(translates: tp(2, none), "All things thank You, all things praise You, all things say: nothing is holy like the Eternal. All things lift You up, Selah — Maker of it all. Every single day the gates of the east open, the windows of the sky split wide; the sun is drawn from its place and the moon from its resting-station, and light comes to the whole world and all who dwell in it, in mercy.")
#eng(translates: tp(3, none), "You light the earth and those who live upon it, in mercy, and in Your goodness renew, each day, always, the work of creation. You alone have been lifted high from of old — praised, glorified, exalted from days beyond memory. Be merciful with us, God of all time, out of Your great mercy — our strength, our sheltering rock, the shield that saves us, the fastness at our side.")
]
#let sh-el-adon = [   // the aleph-to-tav acrostic — SUNG, hence MM-3a’s inline device
#submark("El Adon", id: "shma.el-adon@" + id-stem, sec: sec)  // resolves via the "el adon" -> "Yotzer Or" alias, present in BOTH manifests
#stanza("El adon al kol hama’asim, baruch umvorach b’fi kol n’shama. Godlo v’tuvo lifnei olam, da’at utvuna sov’vim oto.",
  "אֵל אָדוֹן עַל כָּל הַמַּעֲשִׂים, בָּרוּךְ וּמְבֹרָךְ בְּפִי כָּל נְשָׁמָה. גָּדְלוֹ וְטוּבוֹ לִפְנֵי עוֹלָם, דַּעַת וּתְבוּנָה סוֹבְבִים אוֹתוֹ.", label: "א–ד")
#stanza("Hamitga’eh al chayot hakodesh, v’nehdar b’chavod al hamerkava. Z’chut umishor lifnei chis’o, chesed v’rachamim male ch’vodo.",
  "הַמִּתְגָּאֶה עַל חַיּוֹת הַקֹּדֶשׁ, וְנֶהְדָּר בְּכָבוֹד עַל הַמֶּרְכָּבָה. זְכוּת וּמִישׁוֹר לִפְנֵי כִסְאוֹ, חֶסֶד וְרַחֲמִים מָלֵא כְבוֹדוֹ.", label: "ה–ח")
#stanza("Tovim m’orot shebara Eloheinu, y’tzaram b’da’at b’vina uvhaskel. Koach ugvura natan bahem, lihyot mosh’lim b’kerev tevel.",
  "טוֹבִים מְאוֹרוֹת שֶׁבָּרָא אֱלֹהֵינוּ, יְצָרָם בְּדַעַת בְּבִינָה וּבְהַשְׂכֵּל. כֹּחַ וּגְבוּרָה נָתַן בָּהֶם, לִהְיוֹת מוֹשְׁלִים בְּקֶרֶב תֵּבֵל.", label: "ט–ל")
#stanza("M’le’im ziv umfikim nogah, na’eh zivam b’chol ha’olam. S’mechim b’tzeitam v’sasim b’vo’am, osim b’eima r’tzon konam.",
  "מְלֵאִים זִיו וּמְפִיקִים נֹגַהּ, נָאֶה זִיוָם בְּכָל הָעוֹלָם. שְׂמֵחִים בְּצֵאתָם וְשָׂשִׂים בְּבוֹאָם, עוֹשִׂים בְּאֵימָה רְצוֹן קוֹנָם.", label: "מ–ע")
#stanza("P’er v’chavod not’nim lishmo, tzohola v’rina l’zecher malchuto. Kara lashemesh vayizrach or, ra’a v’hitkin tzurat hal’vana.",
  "פְּאֵר וְכָבוֹד נוֹתְנִים לִשְׁמוֹ, צָהֳלָה וְרִנָּה לְזֵכֶר מַלְכוּתוֹ. קָרָא לַשֶּׁמֶשׁ וַיִּזְרַח אוֹר, רָאָה וְהִתְקִין צוּרַת הַלְּבָנָה.", label: "פ–ר")
#stanza("Shevach not’nim lo kol tz’va marom, tif’eret ugdula s’rafim v’ofanim v’chayot hakodesh.",
  "שֶׁבַח נוֹתְנִים לוֹ כָּל צְבָא מָרוֹם, תִּפְאֶרֶת וּגְדֻלָּה שְׂרָפִים וְאוֹפַנִּים וְחַיּוֹת הַקֹּדֶשׁ.", label: "ש–ת")
#eng(translates: tp(4, none), "God, over all that is made, blessed and praised by every breathing mouth: greatness and goodness were before the world; knowledge and understanding surround the One.")
#eng(translates: tp(5, none), "Exalted above the holy creatures, glorious upon the chariot of splendor; merit and fairness before the throne, love and mercy filling that glory.")
#eng(translates: tp(6, none), "Good are the lights our God created — formed with knowledge, wisdom, and care; strength and power set within them, to govern within the heart of the world.")
#eng(translates: tp(7, none), "Full of glow and giving off light, their radiance lovely across all the world; glad as they rise, joyful as they set — doing, in awe, the will of the One who made them.")
#eng(translates: tp(8, none), "Beauty and honor they give to the Name, gladness and song in memory of that greatness. God called to the sun, and it blazed with light; looked, and shaped the face of the moon.")
#engn(translates: tp(9, none), "All the host of the heights gives praise — glory and grandeur, seraphim and ofanim and the holy creatures.",

  // this is the corrected form. MEASURED, in the one volume that prints it: the
  // acrostic labels sit at x=90.0 — the left edge of the TEXT BLOCK, where the body
  // text also starts — while the rail sits at x 12–45, and each label heads the line
  // whose four letters it names. WHICH VOLUME: El Adon is on the SHABBAT track
  // (`sh-el-adon` below), so it prints in the Shabbat morning book alone. The machzor
  // includes this file but not this block, and the evening volume does not include
  // the file at all — so of the four call sites of this shared source, exactly one
  // renders this footnote. Measured rather than reasoned: the note's text appears in
  // the Shabbat morning feed golden and in NEITHER of the other two.
  // Four true forms and the outright deletion were measured on the Hallel pattern

  // sentence and not the measure. This one states where the letters actually are
  // without repeating "each line ... four letters" from the clause before it.
  [El Adon is an alphabetical acrostic: each line takes four letters of the aleph-bet in turn, one to open each of its four phrases — the four are marked above each line — so that the whole of language, from _aleph_ to _tav_, is spent describing a sky full of light. Ancient and beloved, it is one of the oldest sung poems in the morning service.])
]
#let sh-lael = [   // La’El asher shavat — names the seventh day, so weekday-only books must not print it
#stanza("La’El asher shavat mikol hama’asim, bayom hash’vi’i hit’ala v’yashav al kise ch’vodo. Tif’eret ata l’yom ham’nucha, oneg kara l’yom haShabbat. Zeh shevach shel yom hash’vi’i, shebo shavat El mikol m’lachto.",
  "לָאֵל אֲשֶׁר שָׁבַת מִכָּל הַמַּעֲשִׂים, בַּיּוֹם הַשְּׁבִיעִי הִתְעַלָּה וְיָשַׁב עַל כִּסֵּא כְבוֹדוֹ. תִּפְאֶרֶת עָטָה לְיוֹם הַמְּנוּחָה, עֹנֶג קָרָא לְיוֹם הַשַּׁבָּת. זֶה שֶׁבַח שֶׁל יוֹם הַשְּׁבִיעִי, שֶׁבּוֹ שָׁבַת אֵל מִכָּל מְלַאכְתּוֹ.")
#stanza("V’yom hash’vi’i m’shabeach v’omer: mizmor shir l’yom haShabbat, tov l’hodot la’Adonai. L’fichach y’fa’aru vivar’chu la’El kol y’tzurav, shevach y’kar ugdula yit’nu la’El melech yotzer kol, hamanchil m’nucha l’amo Yisra’el bikdushato b’yom Shabbat kodesh.",
  "וְיוֹם הַשְּׁבִיעִי מְשַׁבֵּחַ וְאוֹמֵר: מִזְמוֹר שִׁיר לְיוֹם הַשַּׁבָּת, טוֹב לְהוֹדוֹת לַיְיָ. לְפִיכָךְ יְפָאֲרוּ וִיבָרְכוּ לָאֵל כָּל יְצוּרָיו, שֶׁבַח יְקָר וּגְדֻלָּה יִתְּנוּ לָאֵל מֶלֶךְ יוֹצֵר כֹּל, הַמַּנְחִיל מְנוּחָה לְעַמּוֹ יִשְׂרָאֵל בִּקְדֻשָּׁתוֹ בְּיוֹם שַׁבַּת קֹדֶשׁ.")
#stanza(TB-A-TR + " " + TB-B-TR + " " + TB-C-TR, TB-A-HE + " " + TB-B-HE + " " + TB-C-HE)  // W5 (MEMO-1): pointing reconciled (ma'asei, she'asita) against Metsudah and this book's own weekday close. The Shabbat track keeps the RECEIVED skeleton per MM-7 — Metsudah's ma'aseh is the weekday track's reading and stays there.
#eng(translates: tp(10, none), "To You, God who rested from all the work of making: on the seventh day You rose above it all and were still. You wrapped the day of rest in beauty and called Shabbat a delight. This is the praise of the seventh day — the day You rested from all the work.")
#eng(translates: tp(11, none), "And the seventh day itself gives praise, and says: a song for the day of Shabbat — how good it is to give thanks to the Eternal. And so all Your creatures glorify and bless You, offering praise, honor, and greatness to the God who forms all things and hands rest to the people Israel, in holiness, on the holy day of Shabbat.")
#eng(translates: tp(12, none), TB-EN-A + TB-EN-CUT + TB-EN-B)
]
// MK-13 (K3): or-olam's stanza literals hoisted so the taught arm reads THE SAME BYTES
// -- one identity, two footnote registers, so the line cannot drift into two wordings.
#let OO-HE-TR = "Or olam b’otzar chayim, orot me’ofel amar vayehi."
#let OO-HE-HE = "אוֹר עוֹלָם בְּאוֹצַר חַיִּים, אוֹרוֹת מֵאֹפֶל אָמַר וַיֶּהִי."
#let or-olam = [
// ---- OR OLAM, hoisted ABOVE the fork (R-0803-143 / K-2) ----
// Witness: Machzor Rosh Hashanah Ashkenaz, The Morning Prayers, First Day of Rosh
// Hashana, Yishtabach — seg 17 the blessing opening, seg 18 THIS LINE, seg 22 the
// weekday HaMe’ir, seg 27 the Shabbat HaKol yoducha. Or olam precedes the fork and
// is said on either track; the Yom Kippur machzor agrees. Formerly the first line of
// #weekday, which meant an RH-on-Shabbat year (5787: Day 1 is Shabbat) never said it.
// AMENDS MM-3 — the two track lists below are untouched. Bytes MOVED, not retyped.
#stanza(OO-HE-TR, OO-HE-HE)
#eng(translates: tp(none, 2), "Light everlasting, held in the storehouse of life: out of the dark God said “light” — and there was.")
]
// MK-13 (K2): the SAME stanza call and the SAME English string as or-olam above, with
// eng promoted to engn and §2.4's composed note attached. P5: the teaching lands in the
// FOOTNOTE register, never in the body and never in the section-prose channel that
// R-0803-472(3) RETIRED. `or-olam` itself is untouched and is what the "weekday-yomtov"
// and "both" branches still emit.
#let or-olam-taught = [
#stanza(OO-HE-TR, OO-HE-HE)
#engn(translates: tp(none, 2), "Light everlasting, held in the storehouse of life: out of the dark God said “light” — and there was.",
  [#emph[Or olam b’otzar chayim] is the High Holy Day insertion in this blessing, and one of
  the oldest lines in it — a fragment of Yose ben Yose, the earliest liturgical poet whose
  name the tradition kept. Its image is rabbinic: the light of the first day was gathered
  up and stored away rather than spent (Chagigah 12a). So the line sets this morning's new
  light beside a light that was never used.])
]
#let weekday = [
// The weekday / Yom-Tov track (MM-3), as ruled, MINUS Or olam: R-0803-143 (K-2)
// hoisted that one line above the fork, where the witness puts it — see or-olam
// just above. The track itself is unchanged: the weekday Hame’ir (which carries
// Psalms 104:24 where the Shabbat form does not), El baruch g’dol de’a, Titbarech.
// Pointing: Metsudah RH Day 1 Yishtabach §17/§21/§22/§23 (MM-7), verified word-for-word
// against the live witness; the embedded verse is MAM Psalms 104:24, nikud-only per
// the house rule for a recited biblical verse. The Hame’ir line, translit and English
// are this book’s own shipped Shabbat strings with only that verse inserted — the two
// tracks must not print the same clause two ways inches apart.
#stanza(HM-A-TR + " " + HM-B-TR, HM-A-HE + " " + HM-B-HE)
#eng(HM-A-EN + HM-B-EN)
#submark("El Baruch G’dol De’a", id: "shma.el-baruch@" + id-stem, sec: sec)  // resolves via the "el baruch g’dol de’a" -> "Yotzer Or" alias
#stanza("El baruch g’dol de’a, hechin ufa’al zahorei chama, tov yatzar kavod lishmo, m’orot natan s’vivot uzo, pinot tz’va’av k’doshim rom’mei Shaddai, tamid m’sap’rim k’vod El uk’dushato.",
  "אֵל בָּרוּךְ גְּדוֹל דֵּעָה, הֵכִין וּפָעַל זָהֳרֵי חַמָּה, טוֹב יָצַר כָּבוֹד לִשְׁמוֹ, מְאוֹרוֹת נָתַן סְבִיבוֹת עֻזּוֹ, פִּנּוֹת צְבָאָיו קְדוֹשִׁים רוֹמְמֵי שַׁדַּי, תָּמִיד מְסַפְּרִים כְּבוֹד אֵל וּקְדֻשָּׁתוֹ.")
#stanza("Titbarech Adonai Eloheinu al shevach ma’aseh yadecha, v’al m’orei or she’asita y’fa’arucha sela.",
  "תִּתְבָּרֵךְ יְיָ אֱלֹהֵינוּ עַל שֶׁבַח מַעֲשֵׂה יָדֶיךָ, וְעַל מְאוֹרֵי אוֹר שֶׁעָשִׂיתָ יְפָאֲרוּךָ סֶּלָה.")
#engn("Blessed God, great in knowing — who fixed and forged the brightness of the sun; who in goodness shaped honor for the Name; who set lights all around that strength; whose holy ones, chiefs of the hosts, lift up Shaddai and tell always of God’s glory and God’s holiness.",  // MM-3b: Shaddai left untranslated, on this book’s own kavod precedent
  [On Shabbat this blessing opens out into #emph[El Adon], a full aleph-to-tav acrostic, four letters to a line. On a weekday festival morning the same idea arrives compressed: #emph[El baruch g’dol de’a] runs the alphabet too, but one word per letter — the whole of language spent on a sky full of light, in a single breath instead of six verses. Both are ancient; the short one is the older habit of ordinary mornings.])
#eng("Be blessed, Eternal our God, for the splendor of the work of Your hands; and for the lights of light that You made — let them glorify You, Selah.")
]

// MK-10 (K2): MHN's Yotzer Or body. In the file's own shipped idiom -- one bound block,
// emitted by one branch -- so the construction is the one the Shabbat output already goes
// through. Hamei'ir stops at Psalms 104:24; Titbarach is MHN's single four-line stanza in
// the moshi'einu form. #track() is not called here, so the two #track sites in the "both"
// branch keep their source seats and simply stop firing for this volume (P6 unchanged).
#let mhn-body = [
#stanza(HM-A-TR, HM-A-HE)
#eng(translates: tp(none, 3), HM-A-EN)
#stanza(TB-A-MHN-TR + " " + TB-C-TR, TB-A-HE + " " + TB-C-HE)
#eng(translates: tp(none, 4), TB-EN-A + ". " + TB-EN-B)
]

#if yotzer == "shabbat" [
  // the shipped Shabbat-morning order, preserved exactly
  #sh-he
  #open-en
  #sh-en
  #sh-el-adon
  #sh-lael
]
#if yotzer == "weekday-yomtov" [
  #open-en
  #or-olam
  #weekday
]
#if yotzer == "mhn" [

  // (P5); Hamei'ir is cut after Psalms 104:24; Titbarach is the four-line stanza; and there
  // is NO El Adon, no Shabbat track, no weekday acrostic and no Yotzer K'dushah. With El
  // Adon and the K'dushah both gone there is no Shabbat-only material left in the blessing,
  // so the "both" track pair, its two #track boundaries and the El-Adon-vs-El-baruch
  // footnote all stop firing for this volume. Machzor-only by construction.
  #open-en
  #or-olam-taught
  #mhn-body
]
#if yotzer == "both" [
  // MM-3: the weekday track is the body (the common case), the Shabbat track is the
  // bracketed alternate — both inline, each inside MM-3a’s labelled boundary.
  #open-en
  #or-olam

  // Tuesday Yom Tov to classify the day. The label now resolves it. Machzor-only by
  // construction: this branch is `yotzer: "both"`, which only the machzor selects.
  #track("When Rosh Hashanah falls on a weekday", weekday, short: "On a weekday")
  #track("On Shabbat", sh-he + sh-en + sh-el-adon + sh-lael)
]

// MK-11 (K3+K2): everything MHN cuts from after the fork, hoisted into bound blocks and
// emitted under ONE condition, in THREE spans that preserve the shipped print order (the
// Or chadash stanza and the seal fall between the Ham'chadesh stanza and the L'El baruch
// English, so a single block would reorder them and fail the byte compare). Cut here:
// Titbarach tzureinu · Kulam ahuvim · Et shem ha'El · THE ENTIRE YOTZER K'DUSHAH with the
// rise-on-the-toes mark that rides Kadosh · their four English blocks including the
// first-K'dushah footnote · L'El baruch n'imot · and Ham'chadesh b'tuvo, which cuts WITH it
// by R-0803-488(2) (one paragraph in the received text; MHN's element list omits it; a
// one-line revert if Daniel objects). Or chadash, the seal and their two English blocks
// stay UNCONDITIONAL -- every track lands on the seal.
#let yotzer-choir = [
#stanza("Titbarach tzureinu malkeinu v’go’aleinu borei k’doshim. Yishtabach shimcha la’ad malkeinu, yotzer m’shar’tim, va’asher m’shar’tav kulam om’dim b’rum olam umashmi’im b’yir’a yachad b’kol divrei Elohim chayim umelech olam.",
  "תִּתְבָּרַךְ צוּרֵנוּ מַלְכֵּנוּ וְגוֹאֲלֵנוּ בּוֹרֵא קְדוֹשִׁים. יִשְׁתַּבַּח שִׁמְךָ לָעַד מַלְכֵּנוּ, יוֹצֵר מְשָׁרְתִים, וַאֲשֶׁר מְשָׁרְתָיו כֻּלָּם עוֹמְדִים בְּרוּם עוֹלָם וּמַשְׁמִיעִים בְּיִרְאָה יַחַד בְּקוֹל דִּבְרֵי אֱלֹהִים חַיִּים וּמֶלֶךְ עוֹלָם.")
#stanza("Kulam ahuvim, kulam b’rurim, kulam giborim, v’chulam osim b’eima uvyir’a r’tzon konam. V’chulam pot’chim et pihem bikdusha uvtahora, b’shira uvzimra, umvar’chim umshab’chim umfa’arim uma’aritzim umakdishim umamlichim.",
  "כֻּלָּם אֲהוּבִים, כֻּלָּם בְּרוּרִים, כֻּלָּם גִּבּוֹרִים, וְכֻלָּם עוֹשִׂים בְּאֵימָה וּבְיִרְאָה רְצוֹן קוֹנָם. וְכֻלָּם פּוֹתְחִים אֶת פִּיהֶם בִּקְדֻשָּׁה וּבְטָהֳרָה, בְּשִׁירָה וּבְזִמְרָה, וּמְבָרְכִים וּמְשַׁבְּחִים וּמְפָאֲרִים וּמַעֲרִיצִים וּמַקְדִּישִׁים וּמַמְלִיכִים.")
#stanza("Et shem ha’El, hamelech hagadol hagibor v’hanora, kadosh hu. V’chulam m’kab’lim aleihem ol malchut shamayim zeh mizeh, v’not’nim r’shut zeh lazeh l’hakdish l’yotz’ram b’nachat ruach, b’safa v’rura uvin’ima, k’dusha kulam k’echad onim v’om’rim b’yir’a:",
  "אֶת שֵׁם הָאֵל, הַמֶּלֶךְ הַגָּדוֹל הַגִּבּוֹר וְהַנּוֹרָא, קָדוֹשׁ הוּא. וְכֻלָּם מְקַבְּלִים עֲלֵיהֶם עֹל מַלְכוּת שָׁמַיִם זֶה מִזֶּה, וְנוֹתְנִים רְשׁוּת זֶה לָזֶה לְהַקְדִּישׁ לְיוֹצְרָם בְּנַחַת רוּחַ, בְּשָׂפָה בְרוּרָה וּבִנְעִימָה, קְדֻשָּׁה כֻּלָּם כְּאֶחָד עוֹנִים וְאוֹמְרִים בְּיִרְאָה:")
#stanza(ritual: [some rise on the toes at each "kadosh"], "Kadosh, kadosh, kadosh Adonai tz’va’ot, m’lo chol ha’aretz k’vodo.",  // SH-40: NON-gold — regular stanza (de-gilded from #chatimah); the gold K'dushah convergence is the Amidah K'dushah only
  "קָדוֹשׁ קָדוֹשׁ קָדוֹשׁ יְיָ צְבָאוֹת, מְלֹא כָל הָאָרֶץ כְּבוֹדוֹ.")
#stanza("V’ha’ofanim v’chayot hakodesh b’ra’ash gadol mitnas’im l’umat s’rafim. L’umatam m’shab’chim v’om’rim:",
  "וְהָאוֹפַנִּים וְחַיּוֹת הַקֹּדֶשׁ בְּרַעַשׁ גָּדוֹל מִתְנַשְּׂאִים לְעֻמַּת שְׂרָפִים. לְעֻמָּתָם מְשַׁבְּחִים וְאוֹמְרִים:")  // W5 (MEMO-1): pointing reconciled (v'ha'ofanim, gadol) against Siddur Ashkenaz/Sefard/Edot HaMizrach. MM-2 corrected mitnas'im here in W0 — dagesh on a shin with no sin/shin dot.
#stanza("Baruch k’vod Adonai mim’komo.",  // SH-40: NON-gold — regular stanza (de-gilded from #chatimah); gold reserved for the Amidah K'dushah
  "בָּרוּךְ כְּבוֹד יְיָ מִמְּקוֹמוֹ.")
#context eng(translates: tp(13, none), "Be blessed, our rock, our redeemer, maker of holy beings; may Your " + nm() + " be praised forever — You who form the ministering ones, all of whom stand at the height of the world and sound out together, in awe, in one voice, the words of the living God, unchanging through all time.")
#eng(translates: tp(14, none), "All of them beloved, all of them clear, all of them mighty — all of them doing, in awe and reverence, the will of the One who made them; opening their mouths in holiness and purity, in song and melody, blessing and praising, glorifying, revering, hallowing, and declaring the oneness of —")
#eng(translates: tp(15, none), "the Name of God — the great, the mighty, the awesome — holy is the One. And they take upon themselves, each from the other, the obligation of that Oneness; and they give permission, one to another, to hallow their Maker, calmly, in clear and sweet speech, all as one answering the Kedushah in awe and saying:")
#engn(translates: tp((16, 18), none), "Holy, holy, holy is the Source of all being; the fullness of the whole earth is that glory. And the ofanim and the holy creatures, in a great rushing sound, rise toward the seraphim; facing them they give praise and say: Blessed is the glory of the Eternal, from its place.",
  [This is the first _Kedushah_ — the sanctification the angels are imagined to sing (Isaiah 6:3; Ezekiel 3:12). It returns, in the standing Amidah, as our own. Isaiah’s angels say kadosh, kadosh, kadosh in a vision (Isaiah 6:3); Ezekiel’s creatures answer baruch k’vod (Ezekiel 3:12). In this blessing the room quotes them. In the Amidah’s K’dushah the same words are said in our own voice — the borrowed song becomes the room’s own.])

]
#let lel-baruch-he = [
#stanza("L’El baruch n’imot yitenu, l’melech El chai v’kayam z’mirot yomeru v’tishbachot yashmi’u, ki hu l’vado po’el g’vurot, oseh chadashot, ba’al milchamot, zorea tz’dakot, matzmiach y’shu’ot, borei r’fu’ot, nora t’hilot, adon hanifla’ot.",
  "לְאֵל בָּרוּךְ נְעִימוֹת יִתֵּנוּ, לְמֶלֶךְ אֵל חַי וְקַיָּם זְמִירוֹת יֹאמֵרוּ וְתִשְׁבָּחוֹת יַשְׁמִיעוּ, כִּי הוּא לְבַדּוֹ פּוֹעֵל גְּבוּרוֹת, עֹשֶׂה חֲדָשׁוֹת, בַּעַל מִלְחָמוֹת, זוֹרֵעַ צְדָקוֹת, מַצְמִיחַ יְשׁוּעוֹת, בּוֹרֵא רְפוּאוֹת, נוֹרָא תְהִלּוֹת, אֲדוֹן הַנִּפְלָאוֹת.")
#stanza("Ham’chadesh b’tuvo b’chol yom tamid ma’aseh v’reishit, ka’amur: l’oseh orim g’dolim, ki l’olam chasdo.",
  "הַמְחַדֵּשׁ בְּטוּבוֹ בְּכָל יוֹם תָּמִיד מַעֲשֵׂה בְרֵאשִׁית, כָּאָמוּר: לְעֹשֵׂה אוֹרִים גְּדֹלִים, כִּי לְעוֹלָם חַסְדּוֹ.")
]
#let lel-baruch-en = [
#engn(translates: tp(19, none), "To the blessed God they offer sweet music; to the living and enduring One they raise up songs and let their praises be heard — for the One alone does mighty things, makes new things, is master of wars, sows justice, brings rescue into bloom, creates healing, awesome in praises, source of wonders,",  // SH-28's Yotzer softening REVERSED by RH-1B2-7 (QS4 house ruling, 2026-07-27): print the liturgy whole, teach it in the footnote. ba'al milchamot RESTORED as "is master of wars", in the Hebrew's own slot between oseh chadashot and zorea tz'dakot. Do NOT re-soften. ("Master" already prints in this book's English: shacharit/concluding.typ:21, Ein Keloheinu, for adoneinu.)
  [The Hebrew’s list of what God alone does includes _ba’al milchamot_ — "master of wars" — and this book prints it rather than let it fall away. Exodus 15:3 calls God _ish milchama_, and we print that too. Heard whole, the list does not bless war; it refuses to hand war to some other god, naming it in the same breath as justice and healing.])
#eng(translates: tp(20, none), "who in goodness renews, each day, always, the work of creation — as it is written: to the One who makes great lights, whose love is forever.")
]
#if yotzer != "mhn" [
#yotzer-choir
#lel-baruch-he
]
#stanza("Or chadash al Tziyon ta’ir, v’nizkeh chulanu m’hera l’oro.",  // SH-23 (RULED, QS4 Q3): Or Chadash KEPT
  "אוֹר חָדָשׁ עַל צִיּוֹן תָּאִיר, וְנִזְכֶּה כֻלָּנוּ מְהֵרָה לְאוֹרוֹ.")
#seal("Baruch ata Adonai, yotzer ham’orot.",
  "בָּרוּךְ אַתָּה יְיָ, יוֹצֵר הַמְּאוֹרוֹת.")
#if yotzer != "mhn" [
#lel-baruch-en
]
#eng(translates: tp(21, 5), "May You shine a new light upon Zion, and may we all soon be worthy of its light.")  // SH-23 (RULED, QS4 Q3): kept
#let oc-note-shipped = [_Or chadash_ — "a new light upon Zion" — is a later insertion, and prayer books have split over it. Read one way it is messianic and particular: a new light kindled for a rebuilt Zion, the reading that led classical Reform to bracket or remove the line. Read another way the "renewed light" is universal — a longing for a dawn not yet arrived, a light promised to the whole world. We keep the line, and let both hearings stand.]
// MK-26 (K2): `none` -> the shipped note, byte-for-byte, for both Shabbat volumes.
#engn(translates: tp(22, 6), "Blessed are You, Eternal One, who forms the lights.",
  if or-chadash-note == none { oc-note-shipped } else { or-chadash-note })

#startprayer("Ahavah Rabbah", "אַהֲבָה רַבָּה", sec: sec, id: "shma.ahavah-rabbah@" + id-stem)
// R-0803-189 (2026-08-11): translations interleaved under their stanzas when interleave: true.
// The four English blocks are bound once (strings moved verbatim from the former end-of-unit
// group) and emitted below in grouped or interleaved order per `interleave`; the fused last
// English covers the Vahavi'einu paragraph + the seal together, so it stays under the seal in
// BOTH orders — WAVE-SH.
#let AR_EN1 = eng(translates: tp(1, 1), "With abundant love You have loved us, Eternal our God; with great and overflowing tenderness You have cared for us. Avinu Malkeinu — for the sake of our ancestors who trusted in You, and whom You taught the laws of life, be gracious to us, too, and teach us.")
#let AR_EN2 = eng(translates: tp(2, 2), "Merciful One, source of mercy, have mercy on us: put into our hearts the will to understand and discern, to listen, to learn and to teach, to keep and to do and to fulfill all the teachings of Your Torah, in love — bound to those who came before us, to those beside us, and most of all to those still to come.")
#let AR_EN3 = eng(translates: tp(3, 3), "Light up our eyes with Your Torah, hold our hearts close to Your mitzvot, and make our whole heart one — to love and to hold in awe Your Name — so we are never ashamed. For in Your great and awesome holy Name we have trusted; let us celebrate and rejoice in Your saving help.")
#stanza("Ahava raba ahavtanu Adonai Eloheinu, chemla g’dola vitera chamalta aleinu. Avinu malkeinu, ba’avur " + (if imahot { "imoteinu va’avoteinu" } else { "avoteinu" }) + " shebat’chu v’cha vat’lam’dem chukei chayim, ken t’choneinu utlam’deinu.",
  "אַהֲבָה רַבָּה אֲהַבְתָּנוּ יְיָ אֱלֹהֵינוּ, חֶמְלָה גְּדוֹלָה וִיתֵרָה חָמַלְתָּ עָלֵינוּ. אָבִינוּ מַלְכֵּנוּ, בַּעֲבוּר " + (if imahot { "אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ" } else { "אֲבוֹתֵינוּ" }) + " שֶׁבָּטְחוּ בְךָ וַתְּלַמְּדֵם חֻקֵּי חַיִּים, כֵּן תְּחָנֵּנוּ וּתְלַמְּדֵנוּ.")
#if interleave [
#AR_EN1
]
#stanza("Avinu ha’av harachaman, hamrachem, rachem aleinu, v’ten b’libeinu l’havin ulhaskil, lishmo’a, lilmod ullamed, lishmor v’la’asot ulkayem et kol divrei talmud Toratecha b’ahava.",
  "אָבִינוּ הָאָב הָרַחֲמָן, הַמְרַחֵם, רַחֵם עָלֵינוּ, וְתֵן בְּלִבֵּנוּ לְהָבִין וּלְהַשְׂכִּיל, לִשְׁמֹעַ, לִלְמֹד וּלְלַמֵּד, לִשְׁמֹר וְלַעֲשׂוֹת וּלְקַיֵּם אֶת כָּל דִּבְרֵי תַלְמוּד תּוֹרָתֶךָ בְּאַהֲבָה.")
#if interleave [
#AR_EN2
]
#stanza("V’ha’er eineinu b’Toratecha, v’dabek libeinu b’mitzvotecha, v’yached l’vaveinu l’ahava ulyir’a et sh’mecha, v’lo nevosh l’olam va’ed. Ki v’shem kodsh’cha hagadol v’hanora batachnu, nagila v’nism’cha bishu’atecha.",
  "וְהָאֵר עֵינֵינוּ בְּתוֹרָתֶךָ, וְדַבֵּק לִבֵּנוּ בְּמִצְוֹתֶיךָ, וְיַחֵד לְבָבֵנוּ לְאַהֲבָה וּלְיִרְאָה אֶת שְׁמֶךָ, וְלֹא נֵבוֹשׁ לְעוֹלָם וָעֶד. כִּי בְשֵׁם קָדְשְׁךָ הַגָּדוֹל וְהַנּוֹרָא בָּטָחְנוּ, נָגִילָה וְנִשְׂמְחָה בִּישׁוּעָתֶךָ.")
#if interleave [
#AR_EN3
]
#stanza("Vahavi’einu l’shalom me’arba kanfot ha’aretz, v’tolicheinu kom’miyut l’artzeinu, ki El po’el y’shu’ot ata, uvanu vacharta mikol am v’lashon, v’kerav’tanu l’shimcha hagadol sela be’emet, l’hodot l’cha ulyachedcha b’ahava.",
  "וַהֲבִיאֵנוּ לְשָׁלוֹם מֵאַרְבַּע כַּנְפוֹת הָאָרֶץ, וְתוֹלִיכֵנוּ קוֹמְמִיּוּת לְאַרְצֵנוּ, כִּי אֵל פּוֹעֵל יְשׁוּעוֹת אָתָּה, וּבָנוּ בָחַרְתָּ מִכָּל עַם וְלָשׁוֹן, וְקֵרַבְתָּנוּ לְשִׁמְךָ הַגָּדוֹל סֶלָה בֶּאֱמֶת, לְהוֹדוֹת לְךָ וּלְיַחֶדְךָ בְּאַהֲבָה.")
// R-0803-458(2): mark re-seated onto the line it governs (was a standalone gutter call).
#seal(ritual: [some gather the four tzitzit here, to hold through the Sh’ma], "Baruch ata Adonai, habocher b’amo Yisra’el b’ahava.",
  "בָּרוּךְ אַתָּה יְיָ, הַבּוֹחֵר בְּעַמּוֹ יִשְׂרָאֵל בְּאַהֲבָה.")
#if not interleave [
#AR_EN1
#AR_EN2
#AR_EN3
]
#engn(translates: tp((4, 5), (4, 5)), "Bring us home in peace from the four corners of the earth, and lead us upright to our land — for You are the God who brings rescue, and You chose us from every people and tongue, and You have drawn us near to Your great Name, in truth, to give thanks to You and to make You one, in love. Blessed are You, Eternal One, who chooses the people Israel, in love.",  // SH-29 (RULED, QS4 stance-b): chosenness rendered plainly; vocation/calling footnote below
  [Just before the Sh’ma commands us to love God “with all your heart,” this blessing insists the love runs both ways first: revelation itself — Torah — is described as an act of love (an idea the tradition draws from the closeness of these two prayers, Berakhot 11b). The blessing also says God “chose us from every people and tongue,” and we keep that language as it stands (as we keep the traditional _mikol ha’amim_ in the Torah blessing). We hear it not as favoritism but as vocation: to be chosen is to be called to a task — the work of Torah and covenant — not lifted above anyone else.])

// --- The Sh'ma core (Shema/V'ahavta/paragraphs/tzitzit + the GOLD Exodus close,
//     Pillar 1) reused VERBATIM from the shipped evening book (SH-24, mirror exactly) ---
// REGRESSION FIX 2026-07-24: ee7bd3b wrapped this file in `#let maariv-shma(...) = [...]`
// and updated only the evening caller, so the bare `#include` that used to live here
// evaluated the binding and emitted NOTHING — the Shabbat-morning volume printed Ahavah
// Rabbah straight into Emet v'Yatziv with no Sh'ma, V'ahavta, second paragraph, tzitzit,
// or gold Exodus close. Call the function, with this volume's own AR-3 ids.
#maariv-shma(
  sec: sec,
  shma-id: "shma.the-shma@" + id-stem,
  vahavta-id: "shma." + vahavta-slug + "@" + id-stem,
  vahavta-name: vahavta-name,
  interleave: interleave,
  head-lift: shma-head-lift,      // SN-9
  pair-spacing: shma-pair-spacing, // SN-9
  jps: shma-jps,
  hide-markers: shma-hide-markers,
  second-par-note: shma-second-par-note,
)

// Emet v'Yatziv opens either its own rail unit (Shacharit) or the Mi Chamocha unit
// this text sits inside (the machzor). Written as two separate #ifs rather than an
// if/else so that the startprayer is never immediately followed by another unit
// marker — scaffold_scan.py reads a unit's body as "everything up to the next
// marker", and an if/else here made it report a false Hebrew-free unit.
#if not emet-unit [
#submark("Mi Chamocha", id: "shma.mi-chamocha@" + id-stem, sec: sec)  // resolves via existing UNITS; morning frame differs from evening
]
#if emet-unit [
#startprayer("Emet v’Yatziv", "אֱמֶת וְיַצִּיב", sec: sec, id: "shma.emet-vyatziv@" + id-stem)
]
// R-0803-189 (2026-08-11): translations interleaved under their stanzas when interleave: true.
// The four English blocks are bound once (strings moved verbatim from the former end-of-unit
// group) and emitted below in grouped or interleaved order per `interleave` — WAVE-SH.
#let EV_EN1 = engn(translates: tp(1, 1), "True" + (if emet-no-dash { " and firm" } else { " — and firm" }) + ", and settled, and enduring; upright, faithful, beloved and dear, delightful and sweet, awesome and mighty, well-ordered and welcome, good and beautiful is this word for us, forever.",
  [The Sh’ma’s last word and this blessing’s first are the same word, emet — the liturgy runs them together so that the watchword is not finished until the blessing has said it is true (Mishnah B’rachot 2:2 preserves the seam).])
#let EV_EN2 = eng(translates: tp(2, 2), "True: the God of all time, the rock of Jacob, the shield that saves us. From generation to generation the Eternal endures, and that Name endures; unchanging, that oneness and that faithfulness stand fast, forever.")
// MK-14 / payload §2.6·1: a SUFFIX TRIM at the em-dash. Al avoteinu v'aleinu, Al
// harishonim and chok v'lo ya'avor are precisely the clauses it drops. No stitch -- the
// kept half closes on its own full stop.
#let EV_EN3_KEEP = "And the words of the Eternal are living and enduring, faithful and cherished, forever and to all eternity"
#let EV_EN3_DROP = " — for our ancestors and for us, for our children and for our generations, and for every generation of the seed of Israel, Your servants; for the first and for the last, a word good and enduring, forever: true and faithful, a law that will not pass away."
#let EV_EN3 = eng(translates: tp(3, 3), EV_EN3_KEEP + (if emet-central { EV_EN3_DROP } else { "." }))
#let EV_EN4 = if emet-central { context eng(translates: tp(4, none), "True: You are our God and the God of our ancestors, our redeemer and theirs, our Maker, the rock of our rescue; the One who frees us and delivers us — from of old, that is Your " + nm() + ". There is no God but You.") }
#stanza("Emet — v’yatziv v’nachon v’kayam v’yashar v’ne’eman v’ahuv v’chaviv v’nechmad v’na’im v’nora v’adir umtukan umkubal v’tov v’yafeh hadavar hazeh aleinu l’olam va’ed.",
  "אֱמֶת — וְיַצִּיב וְנָכוֹן וְקַיָּם וְיָשָׁר וְנֶאֱמָן וְאָהוּב וְחָבִיב וְנֶחְמָד וְנָעִים וְנוֹרָא וְאַדִּיר וּמְתֻקָּן וּמְקֻבָּל וְטוֹב וְיָפֶה הַדָּבָר הַזֶּה עָלֵינוּ לְעוֹלָם וָעֶד.")
#if interleave [
#EV_EN1
]
#stanza("Emet, Elohei olam malkeinu, tzur Ya’akov magen yish’einu. L’dor vador hu kayam ushmo kayam, v’chis’o nachon, umalchuto ve’emunato la’ad kayemet.",
  "אֱמֶת, אֱלֹהֵי עוֹלָם מַלְכֵּנוּ, צוּר יַעֲקֹב מָגֵן יִשְׁעֵנוּ. לְדֹר וָדֹר הוּא קַיָּם וּשְׁמוֹ קַיָּם, וְכִסְאוֹ נָכוֹן, וּמַלְכוּתוֹ וֶאֱמוּנָתוֹ לָעַד קַיָּמֶת.")
#if interleave [
#EV_EN2
]
// MK-14 (K3): Emet v'Yatziv stanza 3, SPLIT. EV3A + " " + EV3B is the shipped literal;
// the machzor arm emits EV3A alone. No stitch -- EV3A ends in a full stop in both columns.
#let EV3A-TR = "Ud’varav chayim v’kayamim, ne’emanim v’nechemadim la’ad ul’olmei olamim."
#let EV3A-HE = "וּדְבָרָיו חָיִים וְקַיָּמִים. נֶאֱמָנִים וְנֶחֱמָדִים לָעַד וּלְעוֹלְמֵי עוֹלָמִים."
#let EV3B-TR = "Al imoteinu va’avoteinu v’aleinu, al baneinu v’al doroteinu, v’al kol dorot zera Yisra’el avadecha. Al harishonim v’al ha’acharonim, davar tov v’kayam l’olam va’ed. Emet ve’emuna, chok v’lo ya’avor."
#let EV3B-HE = "עַל אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ וְעָלֵינוּ. עַל בָּנֵינוּ וְעַל דּוֹרוֹתֵינוּ. וְעַל כָּל דּוֹרוֹת זֶרַע יִשְׂרָאֵל עֲבָדֶיךָ: עַל הָרִאשׁוֹנִים וְעַל הָאַחֲרוֹנִים. דָּבָר טוֹב וְקַיָּם לְעוֹלָם וָעֶד. אֱמֶת וֶאֱמוּנָה. חֹק וְלֹא יַעֲבֹר."
#if emet-central [
#stanza(EV3A-TR + " " + EV3B-TR, EV3A-HE + " " + EV3B-HE)
] else [
#stanza(EV3A-TR, EV3A-HE)
]  // W5 (MEMO-1): pointing reconciled against Metsudah (Machzor RH Ashkenaz, Recitation of Shema 15). chayim (qamats) is the received liturgical pointing and is deliberately left as-is; chok and ya'avor take the holam only — SH-10 censused 2026-08-05: Metsudah Weekday Ashkenaz prints חֹק וְלֹא יַעֲבֹר (defective); the received form IS the standard siddur form and stands.
#if interleave [
#EV_EN3
]
#if emet-central [
#stanza("Emet sha’ata hu Adonai Eloheinu ve’lohei imoteinu va’avoteinu, malkeinu melech imoteinu va’avoteinu, go’aleinu go’el imoteinu va’avoteinu, yotz’reinu tzur y’shu’ateinu, podeinu umatzileinu me’olam sh’mecha, ein Elohim zulatecha.",
  "אֱמֶת שָׁאַתָּה הוּא יְיָ אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, מַלְכֵּנוּ מֶלֶךְ אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, גּוֹאֲלֵנוּ גּוֹאֵל אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, יוֹצְרֵנוּ צוּר יְשׁוּעָתֵנוּ, פּוֹדֵנוּ וּמַצִּילֵנוּ מֵעוֹלָם שְׁמֶךָ, אֵין אֱלֹהִים זוּלָתֶךָ.")]

#if interleave [
#EV_EN4
] else [
#EV_EN1
#EV_EN2
#EV_EN3
#EV_EN4
]

#if emet-unit and not mi-chamocha-at-song [
#submark("Mi Chamocha", id: "shma.mi-chamocha@" + id-stem, sec: sec, newpage: mi-chamocha-newpage)  // resolves via existing UNITS; morning frame differs from evening
]
#if emet-unit and mi-chamocha-at-song and mi-chamocha-newpage [
#pagebreak(weak: true)
]
// R-0803-189 (2026-08-11): translations interleaved under their stanzas when interleave: true.
// The nine English blocks are bound once (strings moved verbatim from the former end-of-unit
// group, inline comments kept with their lines) and emitted below in grouped or interleaved
// order per `interleave`. Two are fused: MC_EN8 covers Shira chadasha + Adonai yimloch together
// (kept under the later, the Adonai yimloch verse) and MC_EN9 covers Tzur Yisra'el + the
// chatimah together (kept under the chatimah, its shipped seat in both orders) — WAVE-SH.
#let MC_EN1 = if emet-central { eng(translates: tp(1, none), "You were the help of our ancestors from of old — shield and rescue for their children after them, in every generation. Your dwelling is the height of the world, and Your justice and Your fairness reach the ends of the earth.") }
#let MC_EN2 = eng(translates: tp(2, 4), "Happy is the one who listens to Your mitzvot, and takes Your Torah and Your word to heart.")
#let MC_EN3 = eng(translates: tp(3, 5), "True: You are the guide of Your people, mighty to take up their cause. True: You are the first and You are the last; besides You we have no one who redeems and saves.")
// MK-14 / payload §2.6·2: an INTERIOR EXCISION of the drowning clause, matching segment
// 6's cut. HaShem is KEPT -- a credal declaration about the Name (R-0803-410's seat rule),
// and the string is SH-24-adjacent. THE FOOTNOTE IS REPLACED, not kept: the shipped note
// explains that "the Hebrew here is stark, and we soften it" and quotes three clauses the
// machzor no longer prints, which would be a body-vs-footnote contradiction. Resolved in
// the body's favour with a disclosed note. THE SHIPPED STRING AND THE SHIPPED NOTE STAY
// EXACTLY AS THEY ARE for shirei-shabbat-SHACHARIT -- byte-locked under SH-24 -- so this is
// a DECLARED CROSS-VOLUME DIVERGENCE, recorded for Daniel, never silently harmonised.
#let MC_EN4_A = "From Egypt You redeemed us, HaShem our God, and from the house of bondage You set us free. You brought us through the Sea of Reeds, carrying the beloved across"
#let MC_EN4_CUT = " while the waters closed over those who pursued them"
#let MC_EN4_B = " — and we came out singing."
#let MC_EN4 = engn(translates: tp(4, 6), MC_EN4_A + (if emet-central { MC_EN4_CUT } else { "" }) + MC_EN4_B,
  if emet-central { [The Hebrew here is stark, and we soften it. It says God struck down all the firstborn of Egypt (_kol b’choreihem haragta_), drowned the arrogant pursuers in the sea (_v’zeidim tibata_), and that "not one of them remained" (_echad mehem lo notar_) — the plain violence of the Exodus and the drowning at the Reed Sea (Exodus 14–15). We render the English toward the redemption and the song rather than the count of the dead — the same choice we make in the second paragraph of the Sh’ma — while naming here, plainly, what the words themselves carry. The choice is deliberate in both halves: God's voice remains in the commanding, and the giving — like the withholding — speaks as consequence.] } else { [The Hebrew of this blessing traditionally counts the cost of the crossing — the firstborn
  of Egypt, the pursuers closed over by the sea, "not one of them remained" (Exodus 14–15).
  Following the selection this morning takes from #emph[Mishkan HaNefesh], those clauses
  are not printed here. What is left is the redemption, the crossing, and the song on the
  far side.] })

#let MC_EN5 = eng(translates: tp(5, 7), "For this the beloved praised and exalted God, offering songs and praises and thanksgiving to the living and enduring One — high and lifted up, great and awesome, who brings down the proud and lifts up the lowly, frees the captive and redeems the humble, helps the poor and answers the people in the hour of their cry.")
#let MC_EN6 = eng(translates: tp(6, 8), "Praises to the Most High, blessed and praised. Moses and Miriam and the children of Israel sang to You, in great joy, and all of them said:")
#let MC_EN7 = eng(translates: tp(7, 1), "Who is like You among the mighty, O Source of freedom? Who is like You — glorious in holiness, awesome in praises, working wonders!")  // verbatim reuse of the evening rendering (maariv-after.typ:33) — shared Shirat HaYam verse must not diverge
#let MC_EN8 = context eng(translates: tp((8, 9), (2, 3)), "A new song the redeemed sang to Your " + nm() + " at the edge of the sea; together they gave thanks, called You One, and said: The Eternal will reign forever and ever.")  // Adonai yimloch verbatim from evening (maariv-after.typ:35); morning connective is morning-specific
#let MC_EN9 = engn(translates: tp((10, 11), (4, 5)), "Rock of Israel — rise up to Israel’s help; make good on Your promise, and set Judah and Israel free. Our redeemer — Source of all being is that name — the Holy One of Israel. Blessed are You, Eternal One, who redeemed Israel.",
  [The blessing after the Sh’ma is the blessing of redemption (_ge’ulah_): it takes the Exodus, sung at the sea, and makes it a present tense. The chatimah is in the past — “who redeemed Israel” — but the whole prayer leans toward a redemption still unfinished, which is why we rise from it straight into the Amidah, without pause (Berakhot 9b, on joining redemption to prayer).])
#if emet-central [
#stanza("Ezrat imoteinu va’avoteinu ata hu me’olam, magen umoshia livneihem achareihem b’chol dor vador. B’rum olam moshavecha, umishpatecha v’tzidkat’cha ad afsei aretz.",
  "עֶזְרַת אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ אַתָּה הוּא מֵעוֹלָם, מָגֵן וּמוֹשִׁיעַ לִבְנֵיהֶם אַחֲרֵיהֶם בְּכָל דּוֹר וָדוֹר. בְּרוּם עוֹלָם מוֹשָׁבֶךָ, וּמִשְׁפָּטֶיךָ וְצִדְקָתְךָ עַד אַפְסֵי אָרֶץ.")]

#if interleave [
#MC_EN1
]
#stanza("Ashrei ish sheyishma l’mitzvotecha, v’torat’cha ud’var’cha yasim al libo.",
  "אַשְׁרֵי אִישׁ שֶׁיִּשְׁמַע לְמִצְוֹתֶיךָ, וְתוֹרָתְךָ וּדְבָרְךָ יָשִׂים עַל לִבּוֹ.")  // W5 (MEMO-1): pointing reconciled against Siddur Ashkenaz (Weekday), Siddur Sefard and Siddur Edot HaMizrach — all three agree on all four words.
#if interleave [
#MC_EN2
]
#stanza("Emet, ata hu adon l’amecha umelech gibor lariv rivam. Emet, ata hu rishon v’ata hu acharon, umibal’adecha ein lanu melech go’el umoshia.",
  "אֱמֶת, אַתָּה הוּא אָדוֹן לְעַמֶּךָ וּמֶלֶךְ גִּבּוֹר לָרִיב רִיבָם. אֱמֶת, אַתָּה הוּא רִאשׁוֹן וְאַתָּה הוּא אַחֲרוֹן, וּמִבַּלְעָדֶיךָ אֵין לָנוּ מֶלֶךְ גּוֹאֵל וּמוֹשִׁיעַ.")
#if interleave [
#MC_EN3
]
// MK-14 (K3): the plague narrative, SPLIT SIX WAYS. seg1..seg6 joined by single spaces is
// the shipped literal, in both columns. The machzor arm is 1 + 3 + 5 -- R-0803-488(3) rules
// that uvchor'cha ga'alta CUTS WITH ITS SEGMENT: MHN's block cut is taken whole and the
// redemption clause is not carved back out. TWO STITCHES, both punctuation or capital:
// segment 5's trailing comma becomes a full stop (it ended mid-list) in both columns, and
// v'yam takes a capital at the head of a new sentence. Both derived from the sliced bytes.
#let MC4-S1-TR = "Mimitzrayim g’altanu Adonai Eloheinu, umibeit avadim p’ditanu."
#let MC4-S1-HE = "מִמִּצְרַיִם גְּאַלְתָּנוּ יְיָ אֱלֹהֵינוּ, וּמִבֵּית עֲבָדִים פְּדִיתָנוּ."
#let MC4-S2-TR = "Kol b’choreihem haragta, uvchor’cha ga’alta,"
#let MC4-S2-HE = "כָּל בְּכוֹרֵיהֶם הָרָגְתָּ, וּבְכוֹרְךָ גָּאָלְתָּ,"
#let MC4-S3-TR = "v’yam suf bakata,"
#let MC4-S3-HE = "וְיַם סוּף בָּקַעְתָּ,"
#let MC4-S4-TR = "v’zeidim tibata,"
#let MC4-S4-HE = "וְזֵדִים טִבַּעְתָּ,"
#let MC4-S5-TR = "vididim he’evarta,"
#let MC4-S5-HE = "וִידִידִים הֶעֱבַרְתָּ,"
#let MC4-S6-TR = "vaychasu mayim tzareihem, echad mehem lo notar."
#let MC4-S6-HE = "וַיְכַסּוּ מַיִם צָרֵיהֶם, אֶחָד מֵהֶם לֹא נוֹתָר."
#let MC4-MHN-TR = "Mimitzrayim g’altanu Adonai Eloheinu, umibeit avadim p’ditanu. V’yam suf bakata, vididim he’evarta."
#let MC4-MHN-HE = "מִמִּצְרַיִם גְּאַלְתָּנוּ יְיָ אֱלֹהֵינוּ, וּמִבֵּית עֲבָדִים פְּדִיתָנוּ. וְיַם סוּף בָּקַעְתָּ, וִידִידִים הֶעֱבַרְתָּ."
#if emet-central [
#stanza(MC4-S1-TR + " " + MC4-S2-TR + " " + MC4-S3-TR + " " + MC4-S4-TR + " " + MC4-S5-TR + " " + MC4-S6-TR,
  MC4-S1-HE + " " + MC4-S2-HE + " " + MC4-S3-HE + " " + MC4-S4-HE + " " + MC4-S5-HE + " " + MC4-S6-HE)
] else [
#stanza(MC4-MHN-TR, MC4-MHN-HE)
]

#if interleave [
#MC_EN4
]
// R-0803-492(3) (Daniel, 2026-08-20) — THE PAIR IS BOUND. Al zot ended a page and
// its interleaved English began the next, stranding 317 characters past the turn.
// `keeptail` is book.typ's own keep-together primitive; not one character of text
// changes, and MEASURED at this tree the bind costs NOTHING — machzor 206pp EVEN,
// evening 75, morning 151, all unmoved. The bind wraps the `if interleave` guard
// with the stanza, so the grouped (non-interleaved) path is untouched.
#keeptail[
#stanza("Al zot shib’chu ahuvim v’rom’mu El, v’nat’nu y’didim z’mirot shirot v’tishbachot, b’rachot v’hoda’ot l’melech El chai v’kayam. Ram v’nisa, gadol v’nora, mashpil ge’im umagbiah sh’falim, motzi asirim ufodeh anavim, v’ozer dalim v’oneh l’amo b’et shav’am elav.",
  "עַל זֹאת שִׁבְּחוּ אֲהוּבִים וְרוֹמְמוּ אֵל, וְנָתְנוּ יְדִידִים זְמִירוֹת שִׁירוֹת וְתִשְׁבָּחוֹת, בְּרָכוֹת וְהוֹדָאוֹת לְמֶלֶךְ אֵל חַי וְקַיָּם. רָם וְנִשָּׂא, גָּדוֹל וְנוֹרָא, מַשְׁפִּיל גֵּאִים וּמַגְבִּיהַּ שְׁפָלִים, מוֹצִיא אֲסִירִים וּפוֹדֶה עֲנָוִים, וְעוֹזֵר דַּלִּים וְעוֹנֶה לְעַמּוֹ בְּעֵת שַׁוְּעָם אֵלָיו.")
#if interleave [
#MC_EN5
]
]

#if gold-run [
#stanza([#text(fill:GOLDD)[T’hilot l’El elyon, baruch hu umvorach. Moshe uMiryam uvnei Yisra’el l’cha anu shira b’simcha raba, v’amru chulam:]],
  [תְּהִלּוֹת לְאֵל עֶלְיוֹן, בָּרוּךְ הוּא וּמְבֹרָךְ. מֹשֶׁה וּמִרְיָם וּבְנֵי יִשְׂרָאֵל לְךָ עָנוּ שִׁירָה בְּשִׂמְחָה רַבָּה, וְאָמְרוּ כֻלָּם:], gold: true)
] else [
#stanza("T’hilot l’El elyon, baruch hu umvorach. Moshe uMiryam uvnei Yisra’el l’cha anu shira b’simcha raba, v’amru chulam:",
  "תְּהִלּוֹת לְאֵל עֶלְיוֹן, בָּרוּךְ הוּא וּמְבֹרָךְ. מֹשֶׁה וּמִרְיָם וּבְנֵי יִשְׂרָאֵל לְךָ עָנוּ שִׁירָה בְּשִׂמְחָה רַבָּה, וְאָמְרוּ כֻלָּם:")
]
#if interleave [
#MC_EN6
]
#if emet-unit and mi-chamocha-at-song [
#submark("Mi Chamocha", id: "shma.mi-chamocha@" + id-stem, sec: sec, newpage: mi-chamocha-newpage)
]
#ts("Mi chamocha ba’elim Adonai, mi kamocha nedar bakodesh, nora t’hilot oseh fele.",
  "מִֽי־כָמֹ֤כָה בָּֽאֵלִם֙ יְיָ֔ מִ֥י כָּמֹ֖כָה נֶאְדָּ֣ר בַּקֹּ֑דֶשׁ נוֹרָ֥א תְהִלֹּ֖ת עֹ֥שֵׂה פֶֽלֶא׃", label: "The Song at the Sea")
#if interleave [
#MC_EN7
]
#ts("Shira chadasha shib’chu g’ulim l’shimcha al s’fat hayam, yachad kulam hodu v’himlichu v’amru:",
  "שִׁירָה חֲדָשָׁה שִׁבְּחוּ גְאוּלִים לְשִׁמְךָ עַל שְׂפַת הַיָּם, יַחַד כֻּלָּם הוֹדוּ וְהִמְלִיכוּ וְאָמְרוּ:")
#ts("Adonai yimloch l’olam va’ed.",
  "יְיָ֥ ׀ יִמְלֹ֖ךְ לְעֹלָ֥ם וָעֶֽד׃")
#if interleave [
// R-0803-189: MC_EN8 covers Shira chadasha + Adonai yimloch together — kept under the later verse.
#MC_EN8
]
#stanza("Tzur Yisra’el, kuma b’ezrat Yisra’el, ufdeh chin’umecha Y’huda v’Yisra’el. Go’aleinu Adonai tz’va’ot sh’mo, k’dosh Yisra’el.",
  "צוּר יִשְׂרָאֵל, קוּמָה בְּעֶזְרַת יִשְׂרָאֵל, וּפְדֵה כִנְאֻמֶךָ יְהוּדָה וְיִשְׂרָאֵל. גֹּאֲלֵנוּ יְיָ צְבָאוֹת שְׁמוֹ, קְדוֹשׁ יִשְׂרָאֵל.", note: kuma-note)
#chatimah("Baruch ata Adonai, ga’al Yisra’el.",
  "בָּרוּךְ אַתָּה יְיָ, גָּאַל יִשְׂרָאֵל.")
#if not interleave [
#MC_EN1
#MC_EN2
#MC_EN3
#MC_EN4
#MC_EN5
#MC_EN6
#MC_EN7
#MC_EN8
]
// R-0803-189: MC_EN9 covers Tzur Yisra'el + the chatimah together — kept under the chatimah in both orders.
#MC_EN9
]

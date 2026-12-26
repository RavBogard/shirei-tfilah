#import "../../book.typ": *
// RH-1B-14 (Daniel, Wave 1B): the machzor capitalizes the divine Name in all
// positions; the shipped volumes keep their bytes. Call sites wrap in #context.
// Default false → the evening and Shacharit are byte-identical.
#let nm() = if ss-edition.get().at("divine-caps", default: false) { "Name" } else { "name" }

// Movement I · Awakening — from planning/shacharit/spec-awakening.md (SH-26 talit-first, SH-41 positive triad, SH-27; all seals non-gold per GOLD DISCIPLINE SH-16/31).

#startprayer("Modah / Modeh Ani", "מוֹדָה / מוֹדֶה אֲנִי", sec: "Morning Blessings", id: "awakening.modeh-ani@shabbat-shacharit")
#stanza("Modeh / Modah / Modet ani l’fanecha, melech chai v’kayam, shehechezarta bi nishmati b’chemla — raba emunatecha.",
  "מוֹדֶה / מוֹדָה / מוֹדֶת אֲנִי לְפָנֶיךָ, מֶלֶךְ חַי וְקַיָּם, שֶׁהֶחֱזַרְתָּ בִּי נִשְׁמָתִי בְּחֶמְלָה, רַבָּה אֱמוּנָתֶךָ.")
#engn(translates: 1, "I am grateful before You, living and enduring, unchanging through all time — You have returned my soul to me in mercy. How great is Your faithfulness.",
  [Modah / Modeh Ani is the first prayer of the day, said the instant we wake, still lying down. Because the hands are not yet washed, it deliberately contains no divine Name and no blessing formula — only thanks that the soul, lent back each night, has been returned. The phrase _raba emunatecha_, "great is Your faithfulness," is borrowed from Lamentations 3:23, where it describes mercies renewed every morning. The three forms — #emph[modeh], #emph[modah], #emph[modet] — let every mouth say it truly; the third follows the Nonbinary Hebrew Project’s grammar.])

#startprayer("Mah Tovu", "מַה טֹּבוּ", sec: "Morning Blessings", id: "awakening.mah-tovu@shabbat-shacharit")
#stanza("Mah tovu ohalecha Ya’akov, mishk’notecha Yisra’el.",
  "מַה טֹּבוּ אֹהָלֶיךָ יַעֲקֹב, מִשְׁכְּנֹתֶיךָ יִשְׂרָאֵל.")
#stanza("Va’ani b’rov chasd’cha avo veitecha, eshtachaveh el heichal kodsh’cha b’yir’atecha.",
  "וַאֲנִי בְּרֹב חַסְדְּךָ אָבֹא בֵיתֶךָ, אֶשְׁתַּחֲוֶה אֶל הֵיכַל קָדְשְׁךָ בְּיִרְאָתֶךָ.")
#stanza("Adonai, ahavti m’on beitecha, umkom mishkan k’vodecha.",
  "יְיָ, אָהַבְתִּי מְעוֹן בֵּיתֶךָ, וּמְקוֹם מִשְׁכַּן כְּבוֹדֶךָ.")
// HANDOFF-CODE-LAYOUT §2d census item 13 / R-0803-492(4) (Daniel, 2026-08-20) — K10:
// THE MARK UNIFIES SHORT. This mark carried a transliterated Hebrew tail and its twin in
// the machzor fork (rosh-hashanah/awakening-rh.typ) already printed the short form, so the
// register said two things about one gesture. The tail DROPS: it was never a unique
// locator anyway -- eshtachaveh occurs twice in Mah Tovu and va'ani four times -- and with
// it gone NO Hebrew-bearing mark remains in the register. The tail is REMOVED, not
// converted: F-19 is untouched, no apostrophe is rewritten. The `°` device the drafts doc
// offered as option (c) is NOT built -- R-0803-492(4) ruled DROP, not drop-plus-glyph.
#stanza(ritual: [some bow slightly here], "Va’ani eshtachaveh v’echra’a, evr’cha lifnei Adonai osi.",
  "וַאֲנִי אֶשְׁתַּחֲוֶה וְאֶכְרָעָה אֶבְרְכָה לִפְנֵי יְיָ עֹשִׂי.")
#stanza("Va’ani t’filati l’cha Adonai et ratzon, Elohim b’rov chasdecha, aneni be’emet yish’echa.",
  "וַאֲנִי תְפִלָּתִי לְךָ יְיָ עֵת רָצוֹן, אֱלֹהִים בְּרָב חַסְדֶּךָ, עֲנֵנִי בֶּאֱמֶת יִשְׁעֶךָ.")
#eng(translates: 1, "How good are your tents, Jacob — your dwelling-places, Israel!")
#eng(translates: 2, "As for me: in Your abundant love I enter Your house; I bow toward Your holy sanctuary, in awe of You.")
#eng(translates: 3, "Eternal One, I love the house where You dwell, the place where Your glory rests.")
#eng(translates: 4, "And I — I bow, I bend low, I kneel before the Eternal, my Maker.")
#engn(translates: 5, "As for me — let my prayer come to You, Eternal One, in a time of favor. God, in Your abundant love, answer me with the truth of Your rescue.",
  [The opening line is Balaam’s (Numbers 24:5) — sent to curse Israel, he looked down at their tents and blessed them instead; the tradition made his blessing our own words of entering. The verses that follow are stitched from the Psalms (5:8, 26:8, 95:6, 69:14): a small liturgy of arrival, spoken crossing the threshold into prayer.])

#startprayer("Asher Yatzar", "אֲשֶׁר יָצַר", sec: "Morning Blessings", id: "awakening.asher-yatzar@shabbat-shacharit")  // candidate — QS1
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, asher yatzar et ha’adam b’chochma, uvara vo n’kavim n’kavim, chalulim chalulim.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר יָצַר אֶת הָאָדָם בְּחָכְמָה, וּבָרָא בוֹ נְקָבִים נְקָבִים, חֲלוּלִים חֲלוּלִים.")
#stanza("Galuy v’yadua lifnei chise ch’vodecha, she’im yipateach echad mehem o yisatem echad mehem, i efshar l’hitkayem v’la’amod l’fanecha afilu sha’a echat.",
  "גָּלוּי וְיָדוּעַ לִפְנֵי כִסֵּא כְבוֹדֶךָ, שֶׁאִם יִפָּתֵחַ אֶחָד מֵהֶם אוֹ יִסָּתֵם אֶחָד מֵהֶם, אִי אֶפְשַׁר לְהִתְקַיֵּם וְלַעֲמוֹד לְפָנֶיךָ אֲפִילוּ שָׁעָה אֶחָת.")
#sealn("Baruch ata Adonai, rofe chol basar umafli la’asot.",
  "בָּרוּךְ אַתָּה יְיָ, רוֹפֵא כָל בָּשָׂר וּמַפְלִיא לַעֲשׂוֹת.")
#eng(translates: 1, "Blessed are You, Eternal our God, Source of the universe, who formed the human being with wisdom and created in the body openings upon openings, hollows upon hollows.")
#eng(translates: 2, "It is revealed and known before You that if one of them were to open, or one of them to close, it would be impossible to endure and to stand before You even a single hour.")
#engn(translates: 3, "Blessed are You, Eternal One, healer of all flesh, who works wonders.",
  [Asher Yatzar is traditionally said after using the bathroom — a blessing over the plain fact of a working body. Its wonder is anatomical and unabashed: that the passages that must open, open, and the ones that must close, close, and that the whole improbable arrangement holds long enough to stand and pray.])

#startprayer("Elohai N’shamah", "אֱלֹהַי נְשָׁמָה", sec: "Morning Blessings", id: "awakening.elohai-nshamah@shabbat-shacharit")
#stanza("Elohai, n’shama shenatata bi t’hora hi. Ata v’ratah, ata y’tzartah, ata n’fachtah bi, v’ata m’sham’rah b’kirbi, v’ata atid lit’lah mimeni ulhachazirah bi le’atid lavo.",
  "אֱלֹהַי, נְשָׁמָה שֶׁנָּתַתָּ בִּי טְהוֹרָה הִיא. אַתָּה בְרָאתָהּ. אַתָּה יְצַרְתָּהּ. אַתָּה נְפַחְתָּהּ בִּי. וְאַתָּה מְשַׁמְּרָהּ בְּקִרְבִּי. וְאַתָּה עָתִיד לִטְּלָהּ מִמֶּנִּי. וּלְהַחֲזִירָהּ בִּי לֶעָתִיד לָבוֹא.")
#stanza("Kol z’man shehan’shama b’kirbi, modeh / modah / modet ani l’fanecha, Adonai Elohai ve’lohei imotai va’avotai, ribon kol hama’asim, adon kol han’shamot.",
  "כָּל זְמַן שֶׁהַנְּשָׁמָה בְּקִרְבִּי, מוֹדֶה / מוֹדָה / מוֹדֶת אֲנִי לְפָנֶיךָ, יְיָ אֱלֹהַי וֵאלֹהֵי אִמּוֹתַי וַאֲבוֹתַי, רִבּוֹן כָּל הַמַּעֲשִׂים, אֲדוֹן כָּל הַנְּשָׁמוֹת.")
#sealn("Baruch ata Adonai, hamachazir n’shamot lifgarim meitim.",
  "בָּרוּךְ אַתָּה יְיָ, הַמַּחֲזִיר נְשָׁמוֹת לִפְגָרִים מֵתִים.")
#eng(translates: 1, "My God, the soul You placed within me is pure. You created it, You formed it, You breathed it into me; You keep it safe within me, and one day You will take it from me and restore it to me in the time to come.")
#eng(translates: 2, "As long as the soul is within me, I am grateful before You, Eternal my God and God of my ancestors, Source of all works, Source of all souls.")
#engn(translates: 3, "Blessed are You, Eternal One, who restores souls to lifeless bodies.",  // SH-13: m'chayeih / resurrection stance governs this line (matches G'vurot; do not settle in isolation)
  [The prayer imagines sleep as a nightly loan of the soul and waking as its return — which is why its closing blessing speaks of restoring life to the dead: every morning is a small resurrection.])
// note (not printed): the chatimah rendering follows the m'chayeih stance the book carries into G'vurot — SH-13

#startprayer("Birchot HaShachar", "בִּרְכוֹת הַשַּׁחַר", sec: "Morning Blessings", id: "awakening.birchot-hashachar@shabbat-shacharit")
// HANDOFF-CODE-LAYOUT §2c census item 8 (2026-08-20), plan rows 56-58 — PER-VERSE
// ENGLISH. This unit printed fifteen Hebrew blessings and then six English blocks at
// the end, three of them carrying several blessings apiece behind a "  ·  " separator,
// so a reader met the whole litany in Hebrew before meeting any of it in English. The
// English is now bound once here and emitted under the line it renders — the same idiom
// as S-14, S-27, S-29, S-30 and R-0803-189, and the same operation: split at the
// SHIPPED punctuation, every byte moved verbatim, nothing retyped and nothing reworded.
// The triad's teaching note rides the LAST of its three clauses (its shipped seat, the
// way R-0803-189's MC_EN9 rides the chatimah); the seal's note rides the seal.
//
// SHARED FILE: this feeds shabbat-shacharit AND the machzor, so BOTH morning volumes
// move here, by design and by ruling. The evening volume does not include this file and
// must come out byte-untouched — verified by closure at every boundary, never asserted.
#let BH-E1 = engn(translates: 1, "Blessed are You, Eternal our God, Source of the universe, who gave the rooster the sense to tell day from night.",
  [Birchot HaShachar are a litany — fifteen short blessings the Talmud (B’rachot 60b) attaches to the ordinary motions of waking: opening the eyes, sitting up, dressing, standing, walking out. They bless the plain body before a single great word is spoken.])
#let BH-E2A = eng(translates: 2, "…who has made me in the image of the Eternal.")
#let BH-E2B = eng(translates: 3, "…who made me free.")
#let BH-E2C = engn(translates: 4, "…who made me a Jew.",
  [The oldest form of these three said what we are not — "who did not make me a gentile… a woman… a boor" (Menachot 43b; the printed rites read "…a slave"). A positive version is old too: printed siddurim, the Rosh, and the Tur read #emph[she’asani Yisra’el], "who made me a Jew" — a reading the codes both record and argue with (Shulchan Arukh, Orach Chayim 46:4). We say all three as gifts, and we borrow their words rather than invent them: #emph[b’tzelem Elohim], "in the image of God," is Genesis (1:27, 9:6), and #emph[ben/bat chorin], "a free person," is the Mishnah’s own phrase and the Haggadah’s — #emph[l’shanah haba’ah b’nei chorin], next year, free people. And #emph[bet chorin], the third form, is borrowed too — from the Nonbinary Hebrew Project’s grammar, our own generation’s contribution to the words. The tradition frames these three as negations — who did not make me a gentile, a slave, a woman. This book says them as gifts. Two of the three carry gendered forms; each of us says the one that fits, and the third form follows the Nonbinary Hebrew Project for those for whom neither #emph[ben] nor #emph[bat] does.])
#let BH-E3A = eng(translates: 5, "…who opens the eyes of the blind.")
#let BH-E3B = eng(translates: 6, "…who clothes the naked.")
#let BH-E3C = eng(translates: 7, "…who frees the bound.")
#let BH-E3D = eng(translates: 8, "…who lifts up the bent.")
#let BH-E3E = eng(translates: 9, "…who spreads the earth over the waters.")
#let BH-E3F = eng(translates: 10, "…who steadies a person’s steps.")
#let BH-E3G = eng(translates: 11, "…who has provided me all I need.")
#let BH-E3H = eng(translates: 12, "…who girds Israel with strength.")
#let BH-E3I = eng(translates: 13, "…who crowns Israel with beauty.")
#let BH-E3J = eng(translates: 14, "…who gives strength to the weary.")
#let BH-E4 = eng(translates: 15, "…who lifts sleep from my eyes and slumber from my eyelids.")
#let BH-E5 = eng(translates: 16, "May it be Your will, Eternal our God and God of our ancestors, to make us at home in Your Torah and to hold us close to Your mitzvot; keep us from wrongdoing, from transgression and guilt, from trial and from disgrace; let no harmful urge rule over us; keep us far from a bad person and a bad companion, and turn us toward the good — toward good deeds — and bend our own will to serve You. Grant us today and every day grace, kindness, and mercy in Your eyes and in the eyes of all who see us, and deal us kindness upon kindness.")
#let BH-E6 = engn(translates: 17, "Blessed are You, Eternal One, who deals kindness upon kindness to the people Israel.",
  [Each of these blessings answers a line in the Talmud’s map of waking (Berakhot 60b): as the eyes open, one blesses the One who opens the eyes of the blind; as the body straightens from bed, the One who lifts the bent. They turn the plainest facts of a working morning — sight, clothing, standing, walking — into a string of gratitudes said before the day has asked anything of us.])
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, asher natan lasechvi vina l’havchin bein yom uvein laila.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר נָתַן לַשֶּׂכְוִי בִינָה לְהַבְחִין בֵּין יוֹם וּבֵין לָיְלָה.")
#BH-E1
// SH-41 / RH-MORN-2a / MM-8 — positive triad replacing the three negations. Nikud composed from
// attested pointed words only; per-word derivation in research/MEMO1-PACKET-B-SH41-TRIAD.md
// and logged in liturgy-map/DECISIONS-LOG.md. Do NOT re-point by eye.
//   she'asani   ← Shulchan Arukh HaRav, Orach Chayim 46:4 (Kehot vocalized); Metsudah siddur 1981
//   b'tzelem Elohim ← Genesis 1:27 + 9:6 (MAM; ta'amim stripped per style guide)
//   ben chorin  ← Mishnah Gittin 4:4 · bat chorin ← Mishnah Gittin 4:5 · chorin ← Haggadah, Ha Lachma Anya
//   Yisra'el    ← this litany's own ozer/oter lines; phrase attested Beur HaGra on SA OC 46:4:1
//   MM-8: (a) ben with dagesh — citation form; (b) PLENE frame (this file, line 109) even though the
//   surrounding litany was witness-checked by the SH-10 sweep 2026-08-05 (Metsudah Weekday
//   Ashkenaz: matches, incl. עֲרֻמִּים kubutz and כֹּחַ) — no longer a pending island; (c) "ben / bat" as SH-41 was written.
// R-0803-471(3): individual practice -> footnote, never an instruction on the page.
#stanza(condnote: [Say the form that is yours.], "Baruch ata Adonai Eloheinu melech ha’olam, she’asani b’tzelem Elohim.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, שֶׁעָשַׂנִי בְּצֶלֶם אֱלֹהִים.")
#BH-E2A
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, she’asani ben / bat / bet chorin.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, שֶׁעָשַׂנִי בֶּן / בַּת / בֶּת חוֹרִין.")
#BH-E2B
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, she’asani Yisra’el.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, שֶׁעָשַׂנִי יִשְׂרָאֵל.")
#BH-E2C
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, pokeach ivrim.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, פּוֹקֵחַ עִוְרִים.")
#BH-E3A
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, malbish arumim.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, מַלְבִּישׁ עֲרֻמִּים.")
#BH-E3B
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, matir asurim.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, מַתִּיר אֲסוּרִים.")
#BH-E3C
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, zokef k’fufim.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, זוֹקֵף כְּפוּפִים.")
#BH-E3D
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, roka ha’aretz al hamayim.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, רוֹקַע הָאָרֶץ עַל הַמָּיִם.")
#BH-E3E
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, hamechin mitz’adei gaver.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, הַמֵּכִין מִצְעֲדֵי גָבֶר.")
#BH-E3F
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, she’asa li kol tzorki.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, שֶׁעָשָׂה לִּי כָּל צָרְכִּי.")
#BH-E3G
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, ozer Yisra’el bigvura.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אוֹזֵר יִשְׂרָאֵל בִּגְבוּרָה.")
#BH-E3H
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, oter Yisra’el b’tif’ara.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, עוֹטֵר יִשְׂרָאֵל בְּתִפְאָרָה.")
#BH-E3I
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, hanoten laya’ef koach.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, הַנּוֹתֵן לַיָּעֵף כֹּחַ.")
#BH-E3J
// OMIT (halachic apparatus, not prayer text): the source line
//   "אין לענות אמן אחר ותנומה מעפעפי כי הכל ברכה אחת עד לעמו ישראל <em><small>דה\"ח</small></em>"
//   is an editorial rubric ("do not answer amen mid-series; it is all one blessing…", attr. דה"ח).
//   Dropped from prayer text per INDEX flag; if wanted, relocate to a footnote — do NOT set inline.
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, hama’avir shena me’einai utnuma me’af’apai.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, הַמַּעֲבִיר שֵׁנָה מֵעֵינָי וּתְנוּמָה מֵעַפְעַפָּי.")
#BH-E4
#stanza("Vihi ratzon mil’fanecha Adonai Eloheinu ve’lohei imoteinu va’avoteinu, shetargileinu b’Toratecha v’dab’keinu b’mitzvotecha, v’al t’vi’einu lo lidei chet, v’lo lidei avera v’avon, v’lo lidei nisayon, v’lo lidei vizayon, v’al yishlot banu yetzer hara, v’harchikeinu me’adam ra umechaver ra, v’dab’keinu b’yetzer hatov uvma’asim tovim, v’chof et yitzreinu l’hishtabed lach, utneinu hayom uvchol yom l’chein ulchesed ulrachamim b’einecha uv’einei chol ro’einu, v’tigm’leinu chasadim tovim.",
  "וִיהִי רָצוֹן מִלְּפָנֶיךָ יְיָ אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, שֶׁתַּרְגִּילֵנוּ בְּתוֹרָתֶךָ, וְדַבְּקֵנוּ בְּמִצְוֹתֶיךָ, וְאַל תְּבִיאֵנוּ לֹא לִידֵי חֵטְא, וְלֹא לִידֵי עֲבֵרָה וְעָוֹן, וְלֹא לִידֵי נִסָּיוֹן, וְלֹא לִידֵי בִזָּיוֹן, וְאַל יִשְׁלֹט בָּנוּ יֵצֶר הָרָע, וְהַרְחִיקֵנוּ מֵאָדָם רָע וּמֵחָבֵר רָע, וְדַבְּקֵנוּ בְּיֵצֶר הַטּוֹב וּבְמַעֲשִׂים טוֹבִים, וְכוֹף אֶת יִצְרֵנוּ לְהִשְׁתַּעְבֶּד לָךְ, וּתְנֵנוּ הַיּוֹם וּבְכָל יוֹם לְחֵן וּלְחֶסֶד וּלְרַחֲמִים בְּעֵינֶיךָ וּבְעֵינֵי כָל רוֹאֵינוּ, וְתִגְמְלֵנוּ חֲסָדִים טוֹבִים.")
#BH-E5
#sealn("Baruch ata Adonai, hagomel chasadim tovim l’amo Yisra’el.",
  "בָּרוּךְ אַתָּה יְיָ, הַגּוֹמֵל חֲסָדִים טוֹבִים לְעַמּוֹ יִשְׂרָאֵל.")
#BH-E6
// note (not printed): the positive triad above is RULED — SH-41 (formulation) + RH-MORN-2a (nikud method) + MM-8 (presentation).
//   Q14 is closed. Derivation: research/MEMO1-PACKET-B-SH41-TRIAD.md; rulings: liturgy-map/DECISIONS-LOG.md.
// ⚠ CHECK (RESTORED) — appended "yehi ratzon" protective paragraph (source 1-05 line 31).
//   The panel flagged this as a silent drop (MAJOR, panel Panel 1 #1); restored here verbatim.
//   Whether it prints at all is a QS1 service-order gate (like the vihi ratzon above).
//   Hebrew pointing restored (RH-1A-1) and witness-checked by the SH-10 sweep 2026-08-05
//   (Siddur Sefard long form, Metsudah 1981: matches; m'shunah kubutz+dagesh kept — attested; cf. Sefard מְשׁוּנָה).
//   Translit + English are first-pass, house voice. ⚠ CHECK inclusion + pointing before typesetting.
#stanza("Y’hi ratzon mil’fanecha Adonai Elohai ve’lohei imotai va’avotai, shetatzileini hayom uvchol yom me’azei fanim ume’azut panim, me’adam ra, miyetzer ra, umechaver ra, umishachen ra, umipega ra, me’ayin hara, milashon hara, mimalshinut, me’edut sheker, misinat hab’riyot, me’alila, mimita m’shuna, mecholayim ra’im, mimikrim ra’im umisatan hamashchit, midin kasheh umiba’al din kasheh, bein shehu ven b’rit uvein she’eino ven b’rit, umidinah shel geihinam.",
  "יְהִי רָצוֹן מִלְּפָנֶיךָ יְיָ אֱלֹהַי וֵאלֹהֵי אִמּוֹתַי וַאֲבוֹתַי, שֶׁתַּצִּילֵנִי הַיּוֹם וּבְכָל יוֹם מֵעַזֵּי פָנִים וּמֵעַזּוּת פָּנִים. מֵאָדָם רָע. מִיֵּצֶר רָע. וּמֵחָבֵר רָע. וּמִשָּׁכֵן רָע. וּמִפֶּגַע רָע. מֵעַיִן הָרָע. מִלָּשׁוֹן הָרָע. מִמַּלְשִׁינוּת. מֵעֵדוּת שֶׁקֶר. מִשִּׂנְאַת הַבְּרִיּוֹת. מֵעֲלִילָה. מִמִּיתָה מְשֻׁנָּה. מֵחֳלָיִם רָעִים. מִמִּקְרִים רָעִים וּמִשָּׂטָן הַמַּשְׁחִית. מִדִּין קָשֶׁה וּמִבַּעַל דִּין קָשֶׁה. בֵּין שֶׁהוּא בֶן בְּרִית וּבֵין שֶׁאֵינוֹ בֶן בְּרִית. וּמִדִּינָהּ שֶׁל גֵּיהִנָּם:")
#eng(translates: 18, "May it be Your will, Eternal my God and God of my ancestors, to save me today and every day from the insolent and from insolence; from a bad person, a bad impulse, a bad companion, a bad neighbor, and bad mishap; from the evil eye, an evil tongue, slander, false testimony, the hatred of others, and false accusation; from an unnatural death, from grievous illnesses, from evil happenings, and from the destroying adversary; from a harsh judgment and a harsh opponent-at-law — whether that opponent is a child of the covenant or not — and from the judgment of Gehinnom.")  // first-pass; translation-provisional

#startprayer("Birkot HaTorah", "בִּרְכוֹת הַתּוֹרָה", sec: "Morning Blessings", id: "awakening.birkot-hatorah@shabbat-shacharit")  // candidate — QS1
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’tzivanu la’asok b’divrei Torah.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְצִוָּנוּ לַעֲסֹק בְּדִבְרֵי תוֹרָה.")
#stanza("V’ha’arev na Adonai Eloheinu et divrei Toratcha b’finu uvfi am’cha beit Yisra’el, v’nihyeh anachnu v’tze’etza’einu v’tze’etza’ei am’cha beit Yisra’el kulanu yod’ei sh’mecha v’lom’dei Toratecha lishmah. Baruch ata Adonai, hamlamed Torah l’amo Yisra’el.",
  "וְהַעֲרֶב נָא יְיָ אֱלֹהֵינוּ אֶת דִּבְרֵי תוֹרָתְךָ בְּפִינוּ וּבְפִי עַמְּךָ בֵּית יִשְׂרָאֵל. וְנִהְיֶה אֲנַחְנוּ וְצֶאֱצָאֵינוּ וְצֶאֱצָאֵי עַמְּךָ בֵּית יִשְׂרָאֵל כֻּלָּנוּ יוֹדְעֵי שְׁמֶךָ וְלוֹמְדֵי תוֹרָתֶךָ [יֵשׁ אוֹמְרִים: תוֹרָתְךָ] לִשְׁמָהּ. בָּרוּךְ אַתָּה יְיָ הַמְלַמֵּד תּוֹרָה לְעַמּוֹ יִשְׂרָאֵל.")
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, asher bachar banu mikol ha’amim v’natan lanu et Torato. Baruch ata Adonai, noten haTorah.",  // SH-17: traditional mikol ha'amim kept (text conforms)
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר בָּחַר בָּנוּ מִכָּל הָעַמִּים וְנָתַן לָנוּ אֶת תּוֹרָתוֹ. בָּרוּךְ אַתָּה יְיָ נוֹתֵן הַתּוֹרָה.")  // SH-17: traditional mikol ha'amim kept
#rubric([A first word of Torah to study — the priestly blessing:])
// REUSE: Birkat Kohanim (Num 6:24–26) — copy Hebrew (ta'amim) + house English VERBATIM
//   from the verified evening set in content/concluding-body.typ. Byte-copied below; do NOT re-point.
#ts("Y’varech’cha Adonai v’yishm’recha.",
  "יְבָרֶכְךָ֥ יְיָ֖ וְיִשְׁמְרֶֽךָ׃")
#ts("Ya’er Adonai panav eilecha vichuneka.",
  "יָאֵ֨ר יְיָ֧ ׀ פָּנָ֛יו אֵלֶ֖יךָ וִֽיחֻנֶּֽךָּ׃")
#ts("Yisa Adonai panav eilecha v’yasem l’cha shalom.",
  "יִשָּׂ֨א יְיָ֤ ׀ פָּנָיו֙ אֵלֶ֔יךָ וְיָשֵׂ֥ם לְךָ֖ שָׁלֽוֹם׃")
#eng(translates: 1, "Blessed are You, Eternal our God, Source of the universe, who calls us toward holiness as we immerse ourselves in the words of Torah.")
#eng(translates: 2, "Make the words of Your Torah sweet, Eternal our God, in our mouths and in the mouths of Your people, the house of Israel — so that we, and our children, and the children of Your people the house of Israel, may all come to know Your Name and to study Your Torah for its own sake. Blessed are You, Eternal One, who teaches Torah to the people Israel.")
#eng(translates: 3, "Blessed are You, Eternal our God, Source of the universe, who chose us from among all the peoples and gave us the Torah. Blessed are You, Eternal One, giver of the Torah.")  // SH-17: traditional mikol ha'amim kept
#engn(translates: (4, 6), "May the Eternal bless you and keep you. May the Eternal’s face shine upon you and be gracious to you. May the Eternal’s face turn toward you and grant you peace.",  // English byte-copied from concluding-body.typ — evening reads "the Eternal", NOT "HaShem"
  [The blessings over Torah study are followed at once by a little Torah to study — so that a blessing over learning is never spoken without something learned right after it. The tradition chose the priestly blessing (Numbers 6:24–26) for that first study: the day’s learning begins with a blessing of peace.])

#startprayer("Eilu D’varim", "אֵלּוּ דְבָרִים", sec: "Morning Blessings", id: "awakening.eilu-dvarim@shabbat-shacharit")
// --- Mishnah Peah 1:1 (verbatim) ---
#stanza("Eilu d’varim she’ein lahem shi’ur: hapea, v’habikurim, v’hare’ayon, ugmilut chasadim, v’talmud Torah. Eilu d’varim she’adam ochel peiroteihen ba’olam hazeh v’hakeren kayemet lo la’olam haba: kibud av va’em, ugmilut chasadim, vahava’at shalom bein adam lachavero, v’talmud Torah k’neged kulam.",
  "אֵלּוּ דְבָרִים שֶׁאֵין לָהֶם שִׁעוּר. הַפֵּאָה, וְהַבִּכּוּרִים, וְהָרֵאָיוֹן, וּגְמִילוּת חֲסָדִים, וְתַלְמוּד תּוֹרָה. אֵלּוּ דְבָרִים שֶׁאָדָם אוֹכֵל פֵּרוֹתֵיהֶן בָּעוֹלָם הַזֶּה וְהַקֶּרֶן קַיֶּמֶת לוֹ לָעוֹלָם הַבָּא. כִּבּוּד אָב וָאֵם, וּגְמִילוּת חֲסָדִים, וַהֲבָאַת שָׁלוֹם בֵּין אָדָם לַחֲבֵרוֹ, וְתַלְמוּד תּוֹרָה כְּנֶגֶד כֻּלָּם.")
// OMIT (unrelated sugya): Shabbat 127a segments 1–12 (storeroom/baskets on Shabbat) — not liturgical.
// OMIT (Gemara apparatus): the follow-up objection "איני?! והא אנן תנן…" quoting the mishnah back.
// --- Shabbat 127a closing passage (verbatim; attribution chain kept as source gives it) ---
#stanza("Amar Rav Y’huda bar Sheila amar Rabi Asi amar Rabi Yochanan: shisha d’varim adam ochel peiroteihen ba’olam hazeh v’hakeren kayemet lo la’olam haba, v’eilu hen: hachnasat or’chin, uvikur cholim, v’iyun t’fila, v’hashkamat beit hamidrash, v’hamgadel banav l’talmud Torah, v’hadan et chavero l’chaf z’chut.",
  "אָמַר רַב יְהוּדָה בַּר שֵׁילָא אָמַר רַבִּי אַסִּי אָמַר רַבִּי יוֹחָנָן: שִׁשָּׁה דְּבָרִים אָדָם אוֹכֵל פֵּירוֹתֵיהֶן בָּעוֹלָם הַזֶּה וְהַקֶּרֶן קַיֶּימֶת לוֹ לָעוֹלָם הַבָּא, וְאֵלּוּ הֵן: הַכְנָסַת אוֹרְחִין, וּבִיקּוּר חוֹלִים, וְעִיּוּן תְּפִלָּה, וְהַשְׁכָּמַת בֵּית הַמִּדְרָשׁ, וְהַמְגַדֵּל בָּנָיו לְתַלְמוּד תּוֹרָה, וְהַדָּן אֶת חֲבֵרוֹ לְכַף זְכוּת.")
#eng(translates: 1, "These are the things that have no fixed measure: the corner of the field left for the poor, the first-fruits, the pilgrim’s appearance at the Temple, acts of loving-kindness, and the study of Torah. And these are the things whose fruit a person enjoys in this world while the principal endures for the world to come: honoring father and mother, acts of loving-kindness, and making peace between one person and another — and the study of Torah, which equals them all.")
#engn(translates: 2, "Rav Y'huda bar Sheila taught in the name of Rabbi Assi, in the name of Rabbi Yochanan: There are six things whose fruit a person enjoys in this world while the principal endures for the world to come: welcoming guests, visiting the sick, giving heart to one’s prayer, rising early to the house of study, raising one’s children toward the study of Torah, and judging another person favorably.",
  [Placed right after the blessings over Torah, this is the first study of the day. The image is financial: some deeds pay dividends now — kindness, peace, hospitality — while the principal itself is never spent (Mishnah Peah 1:1; the six-item list from Shabbat 127a). The two lists were long ago braided into a single sung passage.])
// Q9 carry-forward placeholders — do NOT reproduce copyrighted text:
// [[ HESCHEL QUOTE — rights item, Q9. CRC's page carries a Heschel quotation here. Insert only if cleared. ]]
// [[ CRC RACIAL-JUSTICE PARAGRAPH — carry-forward, Q9. CRC-authored; insert verbatim from CRC source only if Daniel keeps it. ]]

// R-0803-493 (Daniel, 2026-08-20) as AMENDED by R-0803-498 and RE-AMENDED FINAL by
// R-0803-499 — HAREINI PRINTS. This KNOWINGLY REVERSES R-0803-360's "No Hebrew added",
// which the comment below records; the reversal is Daniel's, on the record, not quiet.
//
// THE HEBREW IS THE RE-PULLED WITNESS, NEVER A TRANSCRIPTION. Sefaria, Siddur Sefard,
// Upon Arising, Upon Entering Synagogue 2, version "The Metsudah siddur, 1981" — pulled
// at landing, markup stripped, the witness's terminal sof-pasuq colon dropped as this
// book's liturgical register drops it, and the combining marks re-ordered to the HOUSE
// convention (this book puts the VOWEL before the dagesh and before the shin/sin dot,
// measured 6979:4, 1736:0 and 628:0 across content/ — which is NOT the Unicode-canonical
// order Sefaria serves, so every Hebrew import needs exactly that normalisation). The
// result is BYTE-FOR-BYTE EQUAL to R-0803-499's own identification line, meteg included.
// R-0803-498's et-form is SUPERSEDED and does not print; nothing ever built it.
//
// THE SLASH IS R-0803-356's DEVICE: the fork sits on the participle only, spaced slash,
// Hebrew and transliteration mirrored, one ungendered English line, NO RUBRIC — a slashed
// line needs no announcer, in Daniel's own words. The feminine is the standard pi'el
// participle. NO THIRD FORM IS INVENTED: there is no published NHP m'kabeil, and
// constructing one is what R-0803-356 forbade. Filed as an NHP research item.
//
// THE TRANSLITERATION carries CURLY apostrophes (charter §VI, and the house bytes the
// drafts doc observed). Tzere spells `ei`, per Daniel's dictation; the manifest's
// `Hashkivenu` drift is NOTED and NOT fixed here. No apostrophe-normalising pass, ever.
//
// THE ENGLISH is R-0803-493(2)'s Candidate 2 with "neighbor" — the RULING's wording, not
// the drafts doc's Candidate-2 bytes, which read "the person beside me" precisely so as
// not to pre-empt the rei'a ruling. Rendering rei'a as "neighbor" is a DISCLOSED
// DEPARTURE from R-0803-414: here the verse is the object of a vow, not Torah read as
// Torah. Disclosed, not silent.
//
// THE FOOTNOTE is the VERIFIED Me'or Einayim version, byte-exact from the drafts doc.
// THE ARI ATTRIBUTION DOES NOT PRINT (R-0803-493(3)) — unverified on the corpus we can
// check; the drafts doc's Ari alternative is NEEDS-SEFARIA-CHECK material and is not built.
#startprayer("Hareini", "הֲרֵינִי", sec: "Morning Blessings", id: "awakening.hareini@shabbat-shacharit", newpage: true)  // candidate — QS1
#stanza("Hareini m’kabeil / m’kabelet alai mitzvat aseih shel v’ahavta l’reiacha kamocha.",
  "הֲרֵינִי מְקַבֵּל / מְקַבֶּלֶת עָלַי מִצְוַת עֲשֵׂה שֶׁל וְאָהַבְתָּ לְרֵעֲךָ כָּמֽוֹךָ")
#engn(translates: 1, "Before I say a word, I take this on: to love my neighbor as myself. Nothing I am about to pray, I pray alone.",
  [Chasidic prayerbooks put this at the door of the morning. The Me'or Einayim explains why: Torah is whole only when every letter is joined, and so are we — 'and this is why we say before every prayer, hareini m'kabeil alai.'])
// R-0803-360 (P12) CLOSES the ⚠ MISSING note that stood here: the "Hareini m'kabel alai"
//   declaration is NOT in the Ashkenaz corpus and is NOT added. The heading keeps the name and
//   the rail keeps its caption; the FOOTNOTE now owns the word, so the title is no longer a
//   term the page never explains. No Hebrew added, no rename.
#ts("Lo tikom v’lo titor et b’nei amecha, v’ahavta l’re’acha kamocha — ani Adonai.",
  "לֹא־תִקֹּם וְלֹא־תִטֹּר אֶת־בְּנֵי עַמֶּךָ וְאָהַבְתָּ לְרֵעֲךָ כָּמוֹךָ, אֲנִי יְיָ.", label: "Leviticus 19:18")
#engn(translates: 2, "Do not take revenge, and do not hold a grudge against the children of your people — love your fellow as yourself: I am HaShem.",

  // page merely NAMES the old intention-formula and lets the verse carry it -- false
  // now that the formula itself prints above, in the stanza. It also carried the
  // corpus's only printed `m’kabel`, so this deletion IS the tzere-drift closure:
  // every printed spelling left is `m’kabeil` or the feminine `m’kabelet`, which
  // is a different word and correctly segol. The rest of the footnote stands
  // byte-exact, and both Hareini sites stay byte-identical to each other.
  [Before the fixed prayers begin, many take on a single intention: to accept the mitzvah of "love your fellow as yourself" (Leviticus 19:18) — so that turning toward God is entered under the sign of how we turn toward one another. Rabbi Akiva called this verse "a great principle of the Torah" (Sifra, Kedoshim).])

#startprayer("Hineh Mah Tov", "הִנֵּה מַה טּוֹב", sec: "Morning Blessings", id: "awakening.hineh-mah-tov@shabbat-shacharit")
#stanza("Shir hama’alot l’David. Hineh mah tov uma na’im, shevet achim gam yachad.",
  "שִׁיר הַמַּעֲלוֹת לְדָוִד הִנֵּה מַה־טּוֹב וּמַה־נָּעִים, שֶׁבֶת אַחִים גַּם־יָחַד.")
#stanza("Kashemen hatov al harosh, yored al hazakan z’kan Aharon, sheyored al pi midotav.",
  "כַּשֶּׁמֶן הַטּוֹב עַל־הָרֹאשׁ יֹרֵד עַל־הַזָּקָן זְקַן־אַהֲרֹן, שֶׁיֹּרֵד עַל־פִּי מִדּוֹתָיו.")
#sealn("K’tal Chermon sheyored al har’rei Tziyon, ki sham tziva Adonai et hab’racha, chayim ad ha’olam.",
  "כְּטַל־חֶרְמוֹן שֶׁיֹּרֵד עַל־הַרְרֵי צִיּוֹן כִּי שָׁם צִוָּה יְיָ אֶת־הַבְּרָכָה, חַיִּים עַד־הָעוֹלָם.")
#eng(translates: 1, "A song of ascents, of David. Look — how good, how sweet it is, when kin sit together as one.")
#eng(translates: 2, "Like fine oil on the head, running down over the beard, the beard of Aaron, running down to the collar of his robes;")
#engn(translates: 3, "like the dew of Hermon falling on the mountains of Zion. For there the Eternal commanded the blessing — life, for all time.",
  [Psalm 133, one of the Songs of Ascents pilgrims sang climbing to Yerushalayim. Its subject is almost unbearably plain — people together — which the tradition treats as the setting for blessing itself: where kin gather, the blessing is already commanded.])

#startprayer("Lev Tahor", "לֵב טָהוֹר", sec: "Morning Blessings", id: "awakening.tahor-lev@shabbat-shacharit")
#sealn("Lev tahor b’ra li Elohim, v’ruach nachon chadesh b’kirbi.",
  "לֵב טָהוֹר בְּרָא־לִי אֱלֹהִים, וְרוּחַ נָכוֹן חַדֵּשׁ בְּקִרְבִּי.")
#engn(translates: 1, "Create in me a pure heart, God, and renew a steadfast spirit within me.",
  [A single verse from Psalm 51, the psalm of turning back. Its verb is not "cleanse" but _b’ra_, "create" — the same word as in Genesis: the request is not to be scrubbed but to be made new, from scratch, inside.])

#startprayer("Hodu", "הוֹדוּ", sec: "Morning Blessings", id: "awakening.hodu@shabbat-shacharit")
#sealn("Hodu la’Adonai ki tov, ki l’olam chasdo.",
  "הוֹדוּ לַיְיָ כִּי־טוֹב, כִּי לְעוֹלָם חַסְדּוֹ.")
#engn(translates: 1, "Give thanks to the Eternal, who is good — whose love is forever.",
  [Psalm 107:1 — a refrain so central it opens and closes whole stretches of Tehillim (and recurs in Psalm 118 and 136). Standing alone, it is the smallest complete prayer: a reason to give thanks, and a promise about how long the love lasts.])

// Chatzi Kaddish — parameterized (approach A, 2026-07-22 Wave 3) so the RH Mincha
// reuses the SAME text under its own section + id, with a placement-specific
// teaching note (the ONE context-dependent line). Called inline below with the
// defaults, so every current #include (Shacharit + machzor morning) is byte-identical.
#let chatzi-kaddish(
  sec: "Morning Blessings",
  id: "awakening.chatzi-kaddish@shabbat-shacharit",
  note: [The Chatzi (Half) Kaddish marks a seam in the service; here it closes the morning blessings before P'sukei D'zimra, the psalms of praise, begin. Though famous as a mourner’s prayer, the Kaddish names no death: it is everyday Aramaic, at heart a communal yearning for a world made whole.],
) = [
#startprayer("Chatzi Kaddish", "חֲצִי קַדִּישׁ", sec: sec, newpage: true, id: id)  // sec: changed from evening

#stanza("Yitgadal v’yitkadash sh’meh raba. (Amen.) B’alma di v’ra chir’uteh, v’yamlich malchuteh b’chayeichon uvyomeichon uvchayei d’chol beit Yisra’el, ba’agala uvizman kariv, v’imru: Amen.",
  "יִתְגַּדַּל וְיִתְקַדַּשׁ שְׁמֵהּ רַבָּא. (אָמֵן.) בְּעָלְמָא דִּי־בְרָא כִרְעוּתֵהּ וְיַמְלִיךְ מַלְכוּתֵהּ בְּחַיֵּיכוֹן וּבְיוֹמֵיכוֹן וּבְחַיֵּי דְכָל־בֵּית יִשְׂרָאֵל בַּעֲגָלָא וּבִזְמַן קָרִיב וְאִמְרוּ אָמֵן.")
#stanza("Y’he sh’meh raba m’varach l’alam ulalmei almaya.",
  "יְהֵא שְׁמֵהּ רַבָּא מְבָרַךְ לְעָלַם וּלְעָלְמֵי עָלְמַיָּא.", label: "All")
#context {
  if ss-edition.get().at("kaddish-doubled", default: false) [
  #stanza("Yitbarach v’yishtabach v’yitpa’ar v’yitromam v’yitnase v’yit’hadar v’yit’aleh v’yit’halal sh’meh d’kudsha b’rich hu, l’eila ul’eila mikol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma, v’imru: Amen.",
    "יִתְבָּרַךְ וְיִשְׁתַּבַּח וְיִתְפָּאַר וְיִתְרוֹמַם וְיִתְנַשֵּׂא וְיִתְהַדָּר וְיִתְעַלֶּה וְיִתְהַלָּל שְׁמֵהּ דְקוּדְשָׁא בְּרִיךְ הוּא, לְעֵלָּא וּלְעֵלָּא מִכָּל בִּרְכָתָא וְשִׁירָתָא, תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא, וְאִמְרוּ אָמֵן.")
  ] else [
  #seasonmark[Ten Days: "l’eila ul’eila"]
  #stanza("Yitbarach v’yishtabach v’yitpa’ar v’yitromam v’yitnase v’yit’hadar v’yit’aleh v’yit’halal sh’meh d’kudsha b’rich hu, l’eila min kol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma, v’imru: Amen.",
    "יִתְבָּרַךְ וְיִשְׁתַּבַּח וְיִתְפָּאַר וְיִתְרוֹמַם וְיִתְנַשֵּׂא וְיִתְהַדָּר וְיִתְעַלֶּה וְיִתְהַלָּל שְׁמֵהּ דְקוּדְשָׁא בְּרִיךְ הוּא לְעֵלָּא מִן־כָּל־בִּרְכָתָא וְשִׁירָתָא תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא וְאִמְרוּ אָמֵן.")
  ]
}
#context eng(translates: 1, "May the great " + nm() + " be made great and holy in the world that was created by divine will. May a world made whole take hold in your lifetime and in your days and in the life of all the house of Israel, swiftly and soon — and say: Amen.")
// RH-1B-12: where the Hebrew doubles (l'eila ul'eila), the English doubles too.
#context engn(translates: (2, 3), "May the great " + nm() + " be blessed forever and to all eternity. Blessed and praised, glorified and exalted, raised and honored, uplifted and celebrated be the " + nm() + " of the Holy One of blessing — far" + (if ss-edition.get().at("kaddish-doubled", default: false) { ", far" } else { "" }) + " beyond any blessing or song, any praise or consolation that can be spoken in the world — and say: Amen.",
  note)
]

#import "../../book.typ": *
// RH-1B-14 (Daniel, Wave 1B): the machzor capitalizes the divine Name in all
// positions; the shipped volumes keep their bytes. Call sites wrap in #context.
// Default false → the evening and Shacharit are byte-identical.
#let nm() = if ss-edition.get().at("divine-caps", default: false) { "Name" } else { "name" }
#let _tp(id, sh, rh) = if id == none { none } else if id.ends-with("@shabbat-shacharit") { sh } else if id.ends-with("@rh-shacharit") { rh } else { none }

#let yr() = if ss-edition.get().at("yerushalayim", default: false) { "Yerushalayim" } else { "Jerusalem" }

// This file is a MODULE of per-unit functions (MEMO-1 W2, 2026-07-25), on the
// shared/concluding-body.typ pattern: one function per unit, and the DEFAULTS
// REPRODUCE THE SHACHARIT CALLER'S OUTPUT BYTE-FOR-BYTE. Every body below was
// MOVED from shacharit/torah-service.typ, not re-derived — MEMO-1 is a promotion
// wave, not an authoring wave (MM-1). The machzor calls the same functions with
// sec: "The Torah Service", its own AR-3 ids, and seal: "rh".
//
// RH-1CD-2 (Daniel 2026-07-27, on RH-COVERAGE-001) promoted the ark-opening and
// procession set — Ein Kamocha, Vay'hi Binso'a, Sh'ma · Procession Call, L'cha
// Adonai HaGedulah — which this note used to list as deliberately-not-here. The
// finding established that that line recorded a WAVE BOUNDARY, not a liturgical
// omission: the machzor was opening the ark straight onto the Thirteen Attributes,
// so on the most-attended morning of the year the room had nothing to sing as the
// scroll came out and moved through it.
//
// STILL NOT here — now for reasons, not wave boundaries: Birkat HaGomel, El Na
// R'fa Na, Psalm 29 (the return psalm is MM-6's open sub-question), Blessing the
// New Month (never said before Rosh Hashanah), and Av HaRachamim. That last one
// needs saying plainly, because RH-1CD-2 asks for "all five": the Av HaRachamim at
// shacharit/torah-service.typ:43 is the CRUSADE MARTYROLOGY (Av harachamim
// shochein m'romim), which no machzor prints on Rosh Hashanah — Metsudah's RH
// "Reading of the Torah" has no such node. It stays a Shacharit-only unit with a
// single caller, so there is nothing to share: the same class as Blessing the New
// Month. The *Av harachamim heitiva virtzoncha* that RH-1CD-2 names in parentheses
// is a DIFFERENT text — a stanza inside Ein Kamocha — and it does reach the
// machzor, in that unit.
//
// MI SHEBEIRACH IS NOW HERE (2026-07-26, C3/RH-CMP-COV-002), which reverses the
// note this line used to carry ("a swappable caller-placed include"). The swap
// that reasoning protected is the EVENING book's: content/shared/mi-shebeirach.typ
// is a generated selector that prefers the licensed, gitignored local setting over
// the public placeholder, and that pair is untouched and stays a caller-placed
// include. What moved here is only the CLASSICAL PUBLIC-DOMAIN formula that the
// morning volumes print — which existed as two byte-identical copies (asserted
// before the move) and was about to become three when the machzor gained its own.
// B'rich Sh'meih and the calling-up formula are NOT here either. The first is a later
// wave. The second WAS deferred by MM-9 and is now RESOLVED by R-0803-356 (Daniel,
// 2026-08-16; supersedes MM-9, decided in person) -- but it stays a per-volume unit and is
// deliberately not promoted here, because the two call-formula rubrics are not yet
// byte-identical between volumes. See each volume's own calling-up line.


// ===================== EIN KAMOCHA =====================
// Psalm-mosaic that opens the Torah service, with the *Av harachamim heitiva
// virtzoncha* petition as its closing stanza — Metsudah keeps that petition as its
// own paragraph inside the same "Va'yehi Binsoa" node; this book's granularity
// (one unit) is Shacharit's and is kept, so both volumes read alike.
// `title`: R-0803-202a (2026-08-11). The machzor relabels this unit functionally
// ("Ein Kamocha · Opening the Ark" — see the call-site comment for why not
// "Taking Out the Torah"); the default is Shacharit's exact string, so shipped
// output is byte-identical. The stem before "·" must stay "Ein Kamocha" — that
// is what unit-lookup resolves against the manifests — WAVE-SH.
#let ein-kamocha(sec: "Torah Service", id: "torah.ein-kamocha@shabbat-shacharit",
                 title: "Ein Kamocha", sub: false, merge: false, no-dash: false) = [
#startprayer(title, "אֵין כָּמוֹךָ", sec: sec, id: id, sub: sub)
#if merge {
  stanza("Ein kamocha va’elohim Adonai, v’ein k’ma’asecha. Malchut’cha malchut kol olamim, umemshalt’cha b’chol dor vador. Adonai melech, Adonai malach, Adonai yimloch l’olam va’ed. Adonai oz l’amo yiten, Adonai y’varech et amo vashalom.",
    "אֵין כָּמוֹךָ בָאֱלֹהִים אֲדֹנָי, וְאֵין כְּמַעֲשֶׂיךָ. מַלְכוּתְךָ מַלְכוּת כָּל עוֹלָמִים, וּמֶמְשַׁלְתְּךָ בְּכָל דּוֹר וָדוֹר. יְיָ מֶלֶךְ, יְיָ מָלָךְ, יְיָ יִמְלֹךְ לְעוֹלָם וָעֶד. יְיָ עֹז לְעַמּוֹ יִתֵּן, יְיָ יְבָרֵךְ אֶת־עַמּוֹ בַשָּׁלוֹם.")
} else {
  stanza("Ein kamocha va’elohim Adonai, v’ein k’ma’asecha.",
    "אֵין כָּמוֹךָ בָאֱלֹהִים אֲדֹנָי, וְאֵין כְּמַעֲשֶׂיךָ.")
  stanza("Malchut’cha malchut kol olamim, umemshalt’cha b’chol dor vador.",
    "מַלְכוּתְךָ מַלְכוּת כָּל עוֹלָמִים, וּמֶמְשַׁלְתְּךָ בְּכָל דּוֹר וָדוֹר.")
  stanza("Adonai melech, Adonai malach, Adonai yimloch l’olam va’ed.",
    "יְיָ מֶלֶךְ, יְיָ מָלָךְ, יְיָ יִמְלֹךְ לְעוֹלָם וָעֶד.")
  stanza("Adonai oz l’amo yiten, Adonai y’varech et amo vashalom.",
    "יְיָ עֹז לְעַמּוֹ יִתֵּן, יְיָ יְבָרֵךְ אֶת־עַמּוֹ בַשָּׁלוֹם.")  // Ps 29:11 — maqaf + English reconciled to evening psalms-B.typ (protocol §2)
}
#stanza("Av harachamim, heitiva virtzon’cha et Tziyon, tivneh chomot Y’rushalayim. Ki v’cha l’vad batachnu, melech El ram v’nisa adon olamim.",
  "אַב הָרַחֲמִים, הֵיטִיבָה בִרְצוֹנְךָ אֶת צִיּוֹן, תִּבְנֶה חוֹמוֹת יְרוּשָׁלָיִם. כִּי בְךָ לְבַד בָּטָחְנוּ, מֶלֶךְ אֵל רָם וְנִשָּׂא אֲדוֹן עוֹלָמִים.")
#if merge {
  eng(translates: _tp(id, none, 1), "There is none like You among all powers, Eternal One — nothing like the things You make. Your reign is a reign over all worlds; Your rule holds through every generation. The Eternal rules; the Eternal has ruled; the Eternal will rule forever and ever. May the Holy One give strength to this people; may the Holy One bless this people with peace.")
} else {
  eng(translates: _tp(id, 1, none), "There is none like You among all powers, Eternal One — nothing like the things You make.")
  eng(translates: _tp(id, 2, none), "Your reign is a reign over all worlds; Your rule holds through every generation.")
  eng(translates: _tp(id, (3, 4), none), "The Eternal rules; the Eternal has ruled; the Eternal will rule forever and ever. May the Holy One give strength to this people; may the Holy One bless this people with peace.")  // Ps 29:11 reconciled to evening psalms-B.typ (protocol §2)
}
#context engn(translates: _tp(id, 5, 2), "Source of compassion — in Your goodwill, be good to Zion; rebuild the walls of " + yr() + ". For in You alone we have trusted" + (if no-dash { ", " } else { " — " }) + "exalted, uplifted, God everlasting.",
  if ss-edition.get().at("yerushalayim", default: false) {
    [Ein Kamocha is a mosaic of psalm-verses (Psalms 86, 145, 29, 51) gathered to open the Torah service — praise first, then a single petition for a wounded Yerushalayim, borrowed from Psalm 51. The three-fold *HaShem rules / has ruled / will rule* is not one verse but three crownings stitched together — Psalm 10, Psalm 93, and the song at the sea — an old declaration that time itself is held in one hand.]
  } else {
    [Ein Kamocha is a mosaic of psalm-verses (Psalms 86, 145, 29, 51) gathered to open the Torah service — praise first, then a single petition for a wounded Jerusalem, borrowed from Psalm 51. The three-fold *HaShem rules / has ruled / will rule* is not one verse but three crownings stitched together — Psalm 10, Psalm 93, and the song at the sea — an old declaration that time itself is held in one hand.]
  })
]

// ===================== VAY'HI BINSO'A — the ark opens =====================
// The repository's ONLY printing of *Baruch shenatan Torah* (RULINGS-QUEUE item 4).
// rise: the embodied mark. BOTH volumes now take this default. The machzor used to pass
// `all rise` — the only bare imperative in the repository, neither "some" nor a
// description — and that override was DROPPED 2026-07-30 (§B ritual-marks sitting): the
// marks describe inherited practice, and the whole room's rising on the Days of Awe is
// the rabbi's live announcement, not the margin's. One wording now serves both books.
// The parameter is kept as the seam a future volume would use, not because anyone passes
// it. This unit — not the Thirteen Attributes that follow it — is where the ark opens,
// in both the received rubric and this book's Shacharit volume.
#let vayhi-binsoa(sec: "Torah Service", id: "torah.vayhi-binsoa@shabbat-shacharit", sub: false) = [
#startprayer("Vay’hi Binso’a", "וַיְהִי בִּנְסֹעַ הָאָרֹן", sec: sec, id: id, sub: sub)

#stanza("Vay’hi binso’a ha’aron vayomer Moshe: Kuma Adonai v’yafutzu oyvecha, v’yanusu m’san’echa mipanecha.",
  "וַיְהִי בִּנְסֹעַ הָאָרֹן וַיֹּאמֶר מֹשֶׁה: קוּמָה יְיָ וְיָפֻצוּ אֹיְבֶיךָ, וְיָנֻסוּ מְשַׂנְאֶיךָ מִפָּנֶיךָ.")
#stanza("Ki miTziyon tetze Torah, udvar Adonai miY’rushalayim.",
  "כִּי מִצִּיּוֹן תֵּצֵא תוֹרָה, וּדְבַר יְיָ מִירוּשָׁלָיִם.")
#sealn("Baruch shenatan Torah l’amo Yisra’el bikdushato.",
  "בָּרוּךְ שֶׁנָּתַן תּוֹרָה לְעַמּוֹ יִשְׂרָאֵל בִּקְדֻשָּׁתוֹ.")
#eng(translates: _tp(id, 1, 1), "When the ark would set out, Moses would say: Rise up, Eternal One — let Your enemies scatter, let those who hate You flee before You.")
#context eng(translates: _tp(id, 2, 2), "For Torah goes forth from Zion, and the word of the Eternal from " + yr() + ".")
#engn(translates: _tp(id, 3, 3), "Blessed is the One who gave Torah to the people Israel, in holiness.",
  [Numbers 10:35 — the ark's marching-cry in the wilderness — joined to Isaiah's vision of Torah flowing out from Zion (Isaiah 2:3). What was said to move the ark through the desert now moves it across the room.])
]

// ===================== SH'MA · THE PROCESSION CALL =====================
// vnora: the Ten-Days addition *kadosh v'nora sh'mo*. Default false prints the
// Shacharit line plus the seasonmark that names the addition. The machzor passes
// true: Metsudah prints קָדוֹשׁ וְנוֹרָא שְׁמוֹ in the text ("Berich Shemei" 5), and a
// machzor used only inside the Ten Days must not carry a conditional that is
// always true — so there the addition prints and the seasonmark does not.
#let shma-procession-call(sec: "Torah Service", id: "torah.shma-procession-call@shabbat-shacharit",
                          vnora: false, sub: false, merge: false) = [
#startprayer("Sh’ma", "שְׁמַע יִשְׂרָאֵל", sec: sec, id: id, sub: sub)

#if merge {
  stanza("Sh’ma Yisra’el, Adonai Eloheinu, Adonai echad. Echad Eloheinu, gadol adoneinu, kadosh " + (if vnora {"v’nora "} else {""}) + "sh’mo.",
    "שְׁמַע יִשְׂרָאֵל, יְיָ אֱלֹהֵינוּ, יְיָ אֶחָד. אֶחָד אֱלֹהֵינוּ, גָּדוֹל אֲדוֹנֵינוּ, קָדוֹשׁ " + (if vnora {"וְנוֹרָא "} else {""}) + "שְׁמוֹ.")
} else {
  stanza("Sh’ma Yisra’el, Adonai Eloheinu, Adonai echad.",
    "שְׁמַע יִשְׂרָאֵל, יְיָ אֱלֹהֵינוּ, יְיָ אֶחָד.")
  stanza("Echad Eloheinu, gadol adoneinu, kadosh " + (if vnora {"v’nora "} else {""}) + "sh’mo.",
    "אֶחָד אֱלֹהֵינוּ, גָּדוֹל אֲדוֹנֵינוּ, קָדוֹשׁ " + (if vnora {"וְנוֹרָא "} else {""}) + "שְׁמוֹ.")
}
#if not vnora [#seasonmark[Ten Days / Hoshana Rabbah: add "v'nora" — kadosh v'nora sh'mo]]
#stanza("Gad’lu la’Adonai iti, unrom’ma sh’mo yachdav.",
  "גַּדְּלוּ לַיְיָ אִתִּי, וּנְרוֹמְמָה שְׁמוֹ יַחְדָּו.", label: "Leader")
#eng(translates: _tp(id, 1, 1), "Listen, Israel: the Eternal is our God, the Eternal is One.")
#eng(translates: _tp(id, 2, none), "One is our God; great beyond measure; holy " + (if vnora {"and awesome "} else {""}) + "is that Name.")
#engn(translates: _tp(id, 3, 2), "Magnify the Eternal with me — let us lift up that Name together.",
  [The Torah-service Sh'ma is the same verse we say twice a day (Deuteronomy 6:4), lifted out of private prayer and turned into a public shout to the raised scroll. The leader's line is Psalm 34:4 — an invitation: don't praise alone, magnify with me.])
]

// ===================== L'CHA ADONAI HAGEDULAH — the procession =====================
#let lcha-adonai-hagedulah(sec: "Torah Service", id: "torah.lcha-adonai-hagedulah@shabbat-shacharit",
                           sub: false, no-dash: false) = [
#startprayer("L’cha Adonai HaGedulah", "לְךָ יְיָ הַגְּדֻלָּה", sec: sec, id: id, sub: sub)

#stanza("L’cha Adonai hag’dula v’hag’vura v’hatif’eret v’hanetzach v’hahod, ki chol bashamayim uva’aretz, l’cha Adonai hamamlacha v’hamitnase l’chol l’rosh.",
  "לְךָ יְיָ הַגְּדֻלָּה וְהַגְּבוּרָה וְהַתִּפְאֶרֶת וְהַנֵּצַח וְהַהוֹד, כִּי־כֹל בַּשָּׁמַיִם וּבָאָרֶץ, לְךָ יְיָ הַמַּמְלָכָה וְהַמִּתְנַשֵּׂא לְכֹל לְרֹאשׁ.")  // SH-36: comma at the atnach (וּבָאָרֶץ) — 1 Chr 29:11 is one verse; period→comma per source ta'amim (5-03)
#stanza("Rom’mu Adonai Eloheinu v’hishtachavu lahadom raglav, kadosh hu.",
  "רוֹמְמוּ יְיָ אֱלֹהֵינוּ וְהִשְׁתַּחֲווּ לַהֲדֹם רַגְלָיו, קָדוֹשׁ הוּא.")
#stanza("Rom’mu Adonai Eloheinu v’hishtachavu l’har kodsho, ki kadosh Adonai Eloheinu.",
  "רוֹמְמוּ יְיָ אֱלֹהֵינוּ וְהִשְׁתַּחֲווּ לְהַר קׇדְשׁוֹ, כִּי־קָדוֹשׁ יְיָ אֱלֹהֵינוּ.")
#eng(translates: _tp(id, 1, 1), "Yours, Eternal One, is the greatness, the power, the beauty, the endurance, the majesty — yes, all that is in the heavens and on the earth. Yours, Eternal One, is the sovereignty, lifted up as head over all.")
#eng(translates: _tp(id, 2, 2), "Lift up the Eternal our God, and bow down toward that footstool — the Holy One.")
#engn(translates: _tp(id, 3, 3), "Lift up the Eternal our God, and bow toward that holy mountain — for the Eternal our God is holy.",
  (if no-dash { [David spoke the first verse (1 Chronicles 29:11) as he gave his son the plans for the Temple; the two *Romemu* verses are Psalm 99. Together they turn the walk from ark to table into a small pilgrimage, the sacred moving through the people, close enough to reach.] } else { [David spoke the first verse (1 Chronicles 29:11) as he gave his son the plans for the Temple; the two *Romemu* verses are Psalm 99. Together they turn the walk from ark to table into a small pilgrimage — the sacred moving through the people, close enough to reach.] }))

]

// ===================== BLESSING BEFORE THE TORAH =====================
#let blessing-before-torah(sec: "Torah Service", id: "torah.blessing-before-the-torah@shabbat-shacharit",
                           teaching-note: true) = [
#startprayer("Blessing Before the Torah", "בִּרְכוֹת הַתּוֹרָה", sec: sec, id: id)

#stanza("Barchu et Adonai ham’vorach.",
  "בָּרְכוּ אֶת יְיָ הַמְבֹרָךְ.", label: "Leader")
#stanza("Baruch Adonai ham’vorach l’olam va’ed.",
  "בָּרוּךְ יְיָ הַמְבֹרָךְ לְעוֹלָם וָעֶד.", label: "All")
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, asher bachar banu mikol ha’amim v’natan lanu et Torato. Baruch ata Adonai, noten haTorah.",  // SH-17: keep traditional mikol ha'amim (chose us FROM all peoples)
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר בָּחַר בָּנוּ מִכָּל הָעַמִּים וְנָתַן לָנוּ אֶת תּוֹרָתוֹ. בָּרוּךְ אַתָּה יְיָ, נוֹתֵן הַתּוֹרָה.")
#eng(translates: _tp(id, 1, 1), "Bless the Eternal, Source of blessing.")
#eng(translates: _tp(id, 2, 2), "Blessed is the Eternal, Source of blessing, now and forever.")  // reuse verbatim from maariv-before.typ
#{ let s = "Blessed are You, Eternal our God, Source of the universe, who called us from among all the peoples and gave us the Torah. Blessed are You, Eternal One, giver of the Torah."
   if teaching-note { engn(translates: _tp(id, 3, 3), s,
     [The blessing before the reading opens with #emph[Bar'chu] — the same summons that opened the whole service — now a threshold into Torah itself. The traditional text reads "who chose us from among all peoples"; some communities read "with all peoples" (#emph[im kol ha'amim]) to hear election as belonging, not ranking. This book keeps the traditional Hebrew and translates the choosing as a calling; the alternative is offered as teaching.]) } else { eng(translates: _tp(id, 3, 3), s) } }
]

// ===================== BLESSING AFTER THE TORAH =====================
#let blessing-after-torah(sec: "Torah Service", id: "torah.blessing-after-the-torah@shabbat-shacharit") = [
#startprayer("Blessing After the Torah", "תּוֹרַת אֱמֶת", sec: sec, id: id)
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, asher natan lanu torat emet, v’chayei olam nata b’tocheinu. Baruch ata Adonai, noten haTorah.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר נָתַן לָנוּ תּוֹרַת אֱמֶת, וְחַיֵּי עוֹלָם נָטַע בְּתוֹכֵנוּ. בָּרוּךְ אַתָּה יְיָ, נוֹתֵן הַתּוֹרָה.")
#engn(translates: _tp(id, 1, 1), "Blessed are You, Eternal our God, Source of the universe, who gave us a Torah of truth and planted eternity within us. Blessed are You, Eternal One, giver of the Torah.",  // SH-20: "Source of the universe" for melech ha'olam
  [The closing verb is present tense — #emph[noten], "gives," not "gave." The tradition insists the giving of Torah is not a one-time event at Sinai but something happening in the reading itself, right now (Berakhot 21a on blessing Torah "before and after").])
]

// ===================== MI SHEBEIRACH · HEALING (the public formula) =====================
// The classical public-domain formula, NOT the Friedman/Setel setting (© 1988,
// licensed to CRC only, never committed — see mi-shebeirach-local.typ and
// FORK-YOUR-OWN.md §6). Body MOVED verbatim from shacharit/torah-service.typ; the
// defaults reproduce that caller byte-for-byte, per this module's contract.
#let mi-shebeirach-healing(
  en: "Mi Shebeirach — Healing",
  sec: "Torah Service",
  id: "torah.mi-shebeirach-healing@shabbat-shacharit",
  newpage: false,
) = [
#startprayer(en, "מִי שֶׁבֵּרַךְ", sec: sec, id: id, newpage: newpage)
#include "mi-shebeirach-verses.typ"
]

// ===================== V’ZOT HATORAH — hagbahah (the one GOLD unit, SH-31/MM-5) =====================
#let vzot-hatorah(sec: "Torah Service", id: "torah.vzot-hatorah@shabbat-shacharit",
                  title: "V’zot HaTorah", no-dash: false, gold: true) = [
#startprayer(title, "וְזֹאת הַתּוֹרָה", sec: sec, id: id)

#if gold {
stanza([#text(fill:GOLDD)[V’zot haTorah asher sam Moshe lifnei b’nei Yisra’el, al pi Adonai b’yad Moshe.]], [וְזֹאת הַתּוֹרָה אֲשֶׁר־שָׂם מֹשֶׁה לִפְנֵי בְּנֵי יִשְׂרָאֵל, עַל פִּי יְיָ בְּיַד מֹשֶׁה.], gold: true)
} else {
stanza("V’zot haTorah asher sam Moshe lifnei b’nei Yisra’el, al pi Adonai b’yad Moshe.", "וְזֹאת הַתּוֹרָה אֲשֶׁר־שָׂם מֹשֶׁה לִפְנֵי בְּנֵי יִשְׂרָאֵל, עַל פִּי יְיָ בְּיַד מֹשֶׁה.")
}  // אֲשֶׁר־שָׂם maqaf restored from 5-07 nikud-only block (Deut 4:44); the Num 9:23 tail follows the Daat liturgical node (no maqaf there)
#engn(translates: _tp(id, 1, 1), "And this is the Torah that Moses set before the children of Israel" + (if no-dash { ", " } else { " — " }) + "from the mouth of the Eternal, by the hand of Moses.",
  [Sung at #emph[hagbah], the raising of the scroll, while the writing is turned toward the room (Deuteronomy 4:44 with a phrase from Numbers 9:23). The custom of pointing a little finger toward the open columns is a way of saying: we saw it, we witnessed the words themselves.])
]

// ===================== BLESSING BEFORE THE HAFTARAH =====================
#let blessing-before-haftarah(sec: "Torah Service", id: "torah.blessing-before-the-haftarah@shabbat-shacharit",
    note-line: none, note-en: none, close-note: true) = [
#startprayer("Haftarah Blessing", "אֲשֶׁר בָּחַר בַּנְּבִיאִים", sec: sec, id: id)
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, asher bachar binvi’im tovim, v’ratza v’divreihem hane’emarim be’emet.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר בָּחַר בִּנְבִיאִים טוֹבִים, וְרָצָה בְדִבְרֵיהֶם הַנֶּאֱמָרִים בֶּאֱמֶת.", note: note-line)
#sealn("Baruch ata Adonai, habocher baTorah uvMoshe avdo, uvYisra’el amo, uvin’vi’ei ha’emet v’hatzedek.",  // SH-17: keep traditional habocher ("chooses") register
  "בָּרוּךְ אַתָּה יְיָ, הַבּוֹחֵר בַּתּוֹרָה וּבְמֹשֶׁה עַבְדּוֹ, וּבְיִשְׂרָאֵל עַמּוֹ, וּבִנְבִיאֵי הָאֱמֶת וְהַצֶּדֶק.")
#{ let s = "Blessed are You, Eternal our God, Source of the universe, who chose good prophets and delighted in their words, spoken in truth."  // SH-20: "Source of the universe" for melech ha'olam
   if note-en == none { eng(translates: _tp(id, 1, 1), s) } else { engn(translates: _tp(id, 1, 1), s, note-en) } }
#{ let s = "Blessed are You, Eternal One, who chooses the Torah, and Moses, God's servant, and Israel, God's people, and the prophets of truth and justice."  // SH-17: keep traditional "chooses" register
   if close-note { engn(translates: _tp(id, 2, 2), s,
     [Before the prophetic reading we bless the prophets themselves — #emph[n'vi'ei ha'emet v'hatzedek], "prophets of truth and justice." The "chooses" language is the same chosenness family as the Torah blessing; this book keeps the traditional wording.]) } else { eng(translates: _tp(id, 2, 2), s) } }
]

// ===================== BLESSINGS AFTER THE HAFTARAH — forked seal =====================
// seal: "shabbat" reproduces the shipped Shacharit lines byte-for-byte;
// seal: "rh" is the Rosh Hashanah form (RH-DEF-S3, closed by MEMO-1/MM-4).
// RH text verified against "Machzor Rosh Hashanah Ashkenaz, Reading of the
// Torah, Haftarah for the Second Day of Rosh Hashana 7" (Metsudah — MM-7:
// Metsudah governs anything newly set); Daat's shorter RH form (no udvarcha
// clause, no melech al kol ha'aretz) is recorded in
// research/MEMO1-PACKET-C-TORAH-SERVICE.md §3c.1 rather than buried.
// Parenthesized clauses are the RH-falls-on-Shabbat additions. The seal's
// Hebrew is byte-identical to the copy in amidah-silent-rh.typ (and to the
// two in amidah-maariv-rh.typ / kiddush-maariv-rh.typ), so the book's four
// copies of that seal agree. #sealn, not #chatimah: SH-31/MM-5 give the
// Torah Service exactly one gold moment, V'zot HaTorah.
// `fast-day`: prints the "end here" rubric between Magen David and the closing
// blessing. S6B-031 / R-0802-13 (2026-08-02) — the line was printing in a
// Shabbat-morning siddur and a Rosh Hashanah machzor, NEITHER of which contains a
// fast-day or Yom Kippur service, so it instructed the room to stop at a service
// it was not holding. Deletion was declined: the instruction is correct, and the
// Yom Kippur volume is the book it was written for. Default OFF; every current
// call site passes nothing. (Daniel asked at the sitting whether there should be
// a Mincha — the machzor has one, §12 Mincha · Day 1, but a Rosh Hashanah Mincha
// is not a fast-day or Yom Kippur Mincha, and this rubric governs where the Torah
// service STOPS on those specific days. Recorded because it will be asked again.)
#let blessings-after-haftarah(sec: "Torah Service", id: "torah.blessings-after-the-haftarah@shabbat-shacharit", seal: "shabbat", newpage: false, tail-note-only: false) = [
#startprayer("Blessings After the Haftarah", "עַל הַתּוֹרָה", sec: sec, id: id, newpage: newpage)
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, tzur kol ha’olamim, tzadik b’chol hadorot, ha’El hane’eman ha’omer v’oseh, hamdaber umkayem, shekol d’varav emet vatzedek.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, צוּר כָּל הָעוֹלָמִים, צַדִּיק בְּכָל הַדּוֹרוֹת, הָאֵל הַנֶּאֱמָן הָאוֹמֵר וְעוֹשֶׂה, הַמְדַבֵּר וּמְקַיֵּם, שֶׁכָּל דְּבָרָיו אֱמֶת וָצֶדֶק.")
#stanza("Ne’eman ata hu Adonai Eloheinu v’ne’emanim d’varecha, v’davar echad mid’varecha achor lo yashuv reikam, ki El melech ne’eman v’rachaman ata.",
  "נֶאֱמָן אַתָּה הוּא יְיָ אֱלֹהֵינוּ וְנֶאֱמָנִים דְּבָרֶיךָ, וְדָבָר אֶחָד מִדְּבָרֶיךָ אָחוֹר לֹא יָשׁוּב רֵיקָם, כִּי אֵל מֶלֶךְ נֶאֱמָן וְרַחֲמָן אָתָּה.")
#sealn("Baruch ata Adonai, ha’El hane’eman b’chol d’varav.",
  "בָּרוּךְ אַתָּה יְיָ, הָאֵל הַנֶּאֱמָן בְּכָל דְּבָרָיו.")
#stanza("Rachem al Tziyon ki hi beit chayeinu, v’la’aluvat nefesh toshia bimheira v’yameinu.",
  "רַחֵם עַל צִיּוֹן כִּי הִיא בֵּית חַיֵּינוּ, וְלַעֲלוּבַת נֶפֶשׁ תּוֹשִׁיעַ בִּמְהֵרָה בְיָמֵינוּ.")
#sealn("Baruch ata Adonai, m’sameach Tziyon b’vaneha.",
  "בָּרוּךְ אַתָּה יְיָ, מְשַׂמֵּחַ צִיּוֹן בְּבָנֶיהָ.")
#stanza("Sam’cheinu Adonai Eloheinu b’Eliyahu hanavi avdecha, uvmalchut beit David m’shichecha, bimheira yavo v’yagel libeinu. Al kis’o lo yeishev zar, v’lo yinchalu od acherim et k’vodo, ki v’shem kodsh’cha nishbata lo shelo yichbeh nero l’olam va’ed.",  // MM-4 (RULED 2026-07-25): the traditional Davidic-restoration text is KEPT and the
  // footnote carries the question; the old `provisional` marker is dropped, because once this
  // text is shared two volumes cannot be provisional about the same words.
  "שַׂמְּחֵנוּ יְיָ אֱלֹהֵינוּ בְּאֵלִיָּהוּ הַנָּבִיא עַבְדֶּךָ, וּבְמַלְכוּת בֵּית דָּוִד מְשִׁיחֶךָ, בִּמְהֵרָה יָבוֹא וְיָגֵל לִבֵּנוּ. עַל כִּסְאוֹ לֹא יֵשֵׁב זָר, וְלֹא יִנְחֲלוּ עוֹד אֲחֵרִים אֶת כְּבוֹדוֹ, כִּי בְשֵׁם קָדְשְׁךָ נִשְׁבַּעְתָּ לּוֹ שֶׁלֹּא יִכְבֶּה נֵרוֹ לְעוֹלָם וָעֶד.")
#sealn("Baruch ata Adonai, magen David.",
  "בָּרוּךְ אַתָּה יְיָ, מָגֵן דָּוִד.")
#if seal == "rh" [
#stanza("Al haTorah v’al ha’avoda v’al han’vi’im (v’al yom haShabbat hazeh) v’al yom haZikaron hazeh, shenatata lanu Adonai Eloheinu (likdusha v’limnucha) l’chavod ultif’aret. Al hakol Adonai Eloheinu anachnu modim lach umvar’chim otach, yitbarach shimcha b’fi kol chai tamid l’olam va’ed, ud’varcha emet v’kayam la’ad.",
  "עַל הַתּוֹרָה וְעַל הָעֲבוֹדָה וְעַל הַנְּבִיאִים (וְעַל יוֹם הַשַּׁבָּת הַזֶּה) וְעַל יוֹם הַזִּכָּרוֹן הַזֶּה, שֶׁנָּתַתָּ לָנוּ יְיָ אֱלֹהֵינוּ (לִקְדֻשָּׁה וְלִמְנוּחָה) לְכָבוֹד וּלְתִפְאָרֶת. עַל הַכֹּל יְיָ אֱלֹהֵינוּ אֲנַחְנוּ מוֹדִים לָךְ וּמְבָרְכִים אוֹתָךְ, יִתְבָּרַךְ שִׁמְךָ בְּפִי כָּל חַי תָּמִיד לְעוֹלָם וָעֶד, וּדְבָרְךָ אֱמֶת וְקַיָּם לָעַד.")
#sealn("Baruch ata Adonai, melech al kol ha’aretz, m’kadesh (haShabbat v’)Yisra’el v’Yom haZikaron.",
  "בָּרוּךְ אַתָּה יְיָ, מֶלֶךְ עַל כָּל הָאָרֶץ, מְקַדֵּשׁ (הַשַּׁבָּת וְ)יִשְׂרָאֵל וְיוֹם הַזִּכָּרוֹן.")
] else [
#stanza("Al haTorah v’al ha’avoda v’al han’vi’im v’al yom haShabbat hazeh shenatata lanu Adonai Eloheinu likdusha v’limnucha, l’chavod ultif’aret. Al hakol Adonai Eloheinu anachnu modim lach umvar’chim otach, yitbarach shimcha b’fi kol chai tamid l’olam va’ed.",
  "עַל הַתּוֹרָה וְעַל הָעֲבוֹדָה וְעַל הַנְּבִיאִים וְעַל יוֹם הַשַּׁבָּת הַזֶּה שֶׁנָּתַתָּ לָּנוּ יְיָ אֱלֹהֵינוּ לִקְדֻשָּׁה וְלִמְנוּחָה, לְכָבוֹד וּלְתִפְאָרֶת. עַל הַכֹּל יְיָ אֱלֹהֵינוּ אֲנַחְנוּ מוֹדִים לָךְ וּמְבָרְכִים אוֹתָךְ, יִתְבָּרַךְ שִׁמְךָ בְּפִי כָּל חַי תָּמִיד לְעוֹלָם וָעֶד.")
#sealn("Baruch ata Adonai, m’kadesh haShabbat.",
  "בָּרוּךְ אַתָּה יְיָ, מְקַדֵּשׁ הַשַּׁבָּת.")
]
#let _tail-prose = [

#eng(translates: _tp(id, 1, 1), "Blessed are You, Eternal our God, Source of the universe — Rock of all worlds, just in every generation, the faithful God who says and does, who speaks and fulfills, whose every word is truth and justice.")  // SH-20: "Source of the universe" for melech ha'olam
#eng(translates: _tp(id, (2, 3), (2, 3)), "You are faithful, Eternal our God, and Your words are faithful; not one of Your words comes back empty — for You are God, faithful and merciful. Blessed are You, Eternal One, the God faithful in every word.")
#eng(translates: _tp(id, (4, 5), (4, 5)), "Have compassion on Zion, for it is the home of our life; rescue the crushed spirit, soon, in our own days. Blessed are You, Eternal One, who gladdens Zion in her children.")
#context eng(translates: _tp(id, (6, 7), (6, 7)), "Gladden us, Eternal our God, with Elijah the prophet, Your servant, and with the reign of the house of David, Your anointed; may it come soon and bring joy to our hearts. Let no stranger sit upon his throne, let no others inherit his glory — for by Your holy " + nm() + " You swore his lamp would never go dark. Blessed are You, Eternal One, shield of David.")  // MM-4: traditional text kept (see the note above)
]
#let _tail-note = [
#if seal == "rh" [
//
//
//
#context eng(translates: _tp(id, none, (8, 9)), "For the Torah, and the offering, and the prophets, (and for this day of Shabbat,) and for this Day of Remembrance that You gave us, Eternal our God, (for holiness and for rest,) for honor and for beauty — for all of it, HaShem our God, we thank You and bless You. May Your " + nm() + " be blessed in the mouth of all that lives, always, forever; and Your word is truth, enduring forever. Blessed are You, Eternal One over all the earth, who makes holy (Shabbat and) Israel and the Day of Remembrance.")
] else [
#context engn(translates: _tp(id, (8, 9), none), "For the Torah, and the offering, and the prophets, and for this day of Shabbat that You gave us, Eternal our God, for holiness and for rest, for honor and for beauty — for all of it, Eternal our God, we thank You and bless You. May Your " + nm() + " be blessed in the mouth of all that lives, always, forever. Blessed are You, Eternal One, who makes Shabbat holy.",
  [The blessings after the haftarah move outward in rings: the prophetic words are true → so have mercy on Zion → so send a redeemer → so make this Shabbat holy. The third blessing's hope for the house of David is the tradition's refusal to let an unkept promise die; some communities recast its royal-restoration language; this book keeps the traditional text.])
]
]
// OMIT (seasonal): the Shalosh-Regalim variant of the fourth blessing
// (m’kadesh Yisrael v’hazmanim) bundled in the Daat node stays routed to the
// back-matter Seasonal Insertions. The Rosh-Hashanah variant is no longer
// omitted — it is the seal: "rh" branch above (MEMO-1 W2 closed RH-DEF-S3).
#if tail-note-only { _tail-prose; keeptail(_tail-note) } else { keeptail(_tail-prose + _tail-note) }
]

// ===================== Y’HALELU =====================
#let yhalelu(sec: "Torah Service", id: "torah.yhalelu@shabbat-shacharit", movement: none) = [
#if movement != none { movementhead(movement) }
#startprayer("Y’halelu", "יְהַלְלוּ", sec: sec, id: id, sub: movement != none)

#stanza("Y’hal’lu et shem Adonai, ki nisgav sh’mo l’vado.",
  "יְהַלְלוּ אֶת־שֵׁם יְיָ, כִּי־נִשְׂגָּב שְׁמוֹ לְבַדּוֹ.", label: "Leader")
#stanza("Hodo al eretz v’shamayim, vayarem keren l’amo, t’hila l’chol chasidav, livnei Yisra’el am k’rovo, hal’luyah.",
  "הוֹדוֹ עַל־אֶרֶץ וְשָׁמָיִם, וַיָּרֶם קֶרֶן לְעַמּוֹ, תְּהִלָּה לְכׇל־חֲסִידָיו, לִבְנֵי יִשְׂרָאֵל עַם קְרֹבוֹ, הַלְלוּ־יָהּ.", label: "All")
#eng(translates: _tp(id, 1, 1), "Let them praise the name of the Eternal — for that name alone is exalted.")
#engn(translates: _tp(id, 2, 2), "Its splendor is over earth and sky. God raised up a horn for this people — a song of praise for all the faithful, for the children of Israel, the people close to God. Halleluyah.",
  [Psalm 148:13–14. The last phrase — #emph[am k'rovo], "the people close to God" — is the note the return sounds on: not distance, but nearness, as the scroll is carried back.])
]

// ===================== EITZ CHAYIM — the return =====================
// note-tail: an optional extra sentence appended to the closing footnote, so
// the machzor can say what t'shuvah makes of "hashiveinu" without forking the
// text. Default none = Shacharit output unchanged.
// `keep-title`: R-0803-202f (2026-08-11), G-3 keep-together. In the machzor the
// unit title was stranding at a page foot after Y'halelu (old folios 173/174):
// startprayer's header is sticky, but sticky binds it only to the NEXT block, so
// header + rubric could still sit at the foot with the first stanza overleaf.
// keep-title: true fuses rubric + ritual mark + opening stanza into one
// unbreakable block the sticky header cannot part from. Default false = the
// shipped Shacharit path, byte-identical (the false branch emits the same
// content nodes in the same order) — WAVE-SH.
#let eitz-chayim(sec: "Torah Service", id: "torah.eitz-chayim@shabbat-shacharit", note-tail: none, keep-title: false, sub: false,
                 heading-he: "עֵץ חַיִּים הִיא", merge-lead: false, bold-run: false, gold-seal: false,
                 split: false, split-id: none) = [
#let _UVN-HE-MERGED = "וּבְנֻחֹה יֹאמַר: שׁוּבָה יְיָ רִבְבוֹת אַלְפֵי יִשְׂרָאֵל. קוּמָה יְיָ לִמְנוּחָתֶךָ, אַתָּה וַאֲרוֹן עֻזֶּךָ. כֹּהֲנֶיךָ יִלְבְּשׁוּ צֶדֶק, וַחֲסִידֶיךָ יְרַנֵּנוּ. בַּעֲבוּר דָּוִד עַבְדֶּךָ אַל תָּשֵׁב פְּנֵי מְשִׁיחֶךָ."
#if split {
  startprayer("Uv’nucho Yomar", _UVN-HE-MERGED.split(":").at(0), sec: sec, id: split-id, sub: sub)
} else {
  startprayer("Eitz Chayim", heading-he, sec: sec, id: id, sub: sub)
}
#let _lead = {


  if merge-lead {
    stanza("Uvnucho yomar: Shuva Adonai riv’vot alfei Yisra’el. Kuma Adonai limnuchatecha, ata va’aron uzecha. Kohanecha yilb’shu tzedek, vachasidecha y’raneinu. Ba’avur David avdecha al tashev p’nei m’shichecha.",
      _UVN-HE-MERGED)
  } else {
    stanza("Uvnucho yomar: Shuva Adonai riv’vot alfei Yisra’el.",
      "וּבְנֻחֹה יֹאמַר: שׁוּבָה יְיָ רִבְבוֹת אַלְפֵי יִשְׂרָאֵל.")
  }
}
#if keep-title { block(breakable: LPMODE, _lead) } else { _lead }
#if not merge-lead {
  stanza("Kuma Adonai limnuchatecha, ata va’aron uzecha. Kohanecha yilb’shu tzedek, vachasidecha y’raneinu. Ba’avur David avdecha al tashev p’nei m’shichecha.",
    "קוּמָה יְיָ לִמְנוּחָתֶךָ, אַתָּה וַאֲרוֹן עֻזֶּךָ. כֹּהֲנֶיךָ יִלְבְּשׁוּ צֶדֶק, וַחֲסִידֶיךָ יְרַנֵּנוּ. בַּעֲבוּר דָּוִד עַבְדֶּךָ אַל תָּשֵׁב פְּנֵי מְשִׁיחֶךָ.")
}
#let _lead-en = if merge-lead {
  eng(translates: _tp(id, (1, 2), 1), "As it came to rest, Moses would say: Return, Eternal One, to the countless thousands of Israel. Rise, Eternal One, to Your resting place — You and the ark of Your strength. Let Your priests be clothed in righteousness, and Your faithful sing for joy. For the sake of David Your servant, do not turn away the face of Your anointed.")
} else {
  eng(translates: _tp(id, 1, none), "As it came to rest, Moses would say: Return, Eternal One, to the countless thousands of Israel.")
  eng(translates: _tp(id, 2, none), "Rise, Eternal One, to Your resting place — You and the ark of Your strength. Let Your priests be clothed in righteousness, and Your faithful sing for joy. For the sake of David Your servant, do not turn away the face of Your anointed.")
}
#if split {
  _lead-en
  startprayer("Eitz Chayim", heading-he, sec: sec, id: id, sub: sub)
}
#stanza("Ki lekach tov natati lachem, Torati al ta’azovu.",
  "כִּי לֶקַח טוֹב נָתַתִּי לָכֶם, תּוֹרָתִי אַל תַּעֲזֹבוּ.")
#if bold-run {
  stanza([#text(weight:"semibold")[Etz chayim hi lamachazikim bah, v’tom’cheha m’ushar. D’racheha darchei noam, v’chol n’tivoteha shalom.]],
    "עֵץ־חַיִּים הִיא לַמַּחֲזִיקִים בָּהּ, וְתֹמְכֶיהָ מְאֻשָּׁר. דְּרָכֶיהָ דַרְכֵי־נֹעַם, וְכׇל־נְתִיבוֹתֶיהָ שָׁלוֹם.", sung: true)
} else {
  stanza("Etz chayim hi lamachazikim bah, v’tom’cheha m’ushar. D’racheha darchei noam, v’chol n’tivoteha shalom.",
    "עֵץ־חַיִּים הִיא לַמַּחֲזִיקִים בָּהּ, וְתֹמְכֶיהָ מְאֻשָּׁר. דְּרָכֶיהָ דַרְכֵי־נֹעַם, וְכׇל־נְתִיבוֹתֶיהָ שָׁלוֹם.")  // maqafs + qamats-qatan + plene נְתִיבוֹתֶיהָ restored from 5-11 nikud-only block (Prov 3:18, 3:17)
}
#(if gold-seal { chatimah } else { sealn })("Hashiveinu Adonai eilecha v’nashuva, chadesh yameinu k’kedem.",
  "הֲשִׁיבֵנוּ יְיָ אֵלֶיךָ וְנָשׁוּבָה, חַדֵּשׁ יָמֵינוּ כְּקֶדֶם.")
#if not split { _lead-en }
#eng(translates: _tp(id, 3, 1), "For I have given you a good teaching — do not abandon My Torah.")
#eng(translates: _tp(id, 4, 2), "It is a tree of life to those who hold fast to it, and all who uphold it are happy. Its ways are ways of pleasantness, and all its paths are peace.")
#engn(translates: _tp(id, 5, 3), "Turn us back to You, Eternal One, and we will return — make our days new, as of old.",
  [The return gathers verses from Numbers, Psalms, and Proverbs, and ends with #emph[hashiveinu], "turn us back" — the next-to-last verse of Lamentations, the one the tradition repeats after the bleak final line so the book does not end in ruin; we borrow it to close the ark. #emph[Eitz chayim hi], "a tree of life," is Proverbs' image for wisdom, sung as the doors shut.#if note-tail != none [ #note-tail]])
]

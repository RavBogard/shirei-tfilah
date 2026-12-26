#import "../../book.typ": *

// ============================================================================
// EREV MA'ARIV · KIDDUSH — Sanctifying the Day of Remembrance (HANDOFF-MACHZOR-
// DRAFTING Wave 2, part 4). RH-MAAR-4: Kiddush IN the evening flow (unlike the
// Shabbat book, which keeps Kiddush at the back). Wine blessing reused verbatim
// from content/shabbat/kiddush.typ; Shehecheyanu reused from the morning
// concluding (RH-MAAR-3, both nights + a night-2 new-fruit rubric). The day-
// blessing (asher bachar banu ... Yom HaZikaron, sealed melech al kol ha'aretz)
// is the one genuinely-new unit — Hebrew sourced from Sefaria (Machzor RH
// Ashkenaz) via research/MACHZOR-COMPLETION-SCOPING.md, house-normalized (meteg
// stripped, Name -> house YY). English adapted from the K'dushat HaYom rendering
// already in amidah-silent-rh.typ (same day-naming), house voice.
// >> Gate #3 (English-voice sign-off, Wave 6): the day-blessing English is
//    freshly set here for Daniel's voice approval; not locked.
// ============================================================================

// R-0803-512 (Daniel, 2026-08-24, READ-WAVE-2): both Shabbat-conditional blocks MOVE to
// the back-matter addendum. Each is an exact slice of this file's own bytes, bound here
// and called from there; the track() bands travel whole, and not one character of
// Hebrew, transliteration or English changed. Their old seats carry one-line references.
#let kiddush-vayechulu-rh() = [
#startprayer("Vayechulu at the Kiddush", "וַיְכֻלּוּ", sec: "Shabbat Additions",
  id: "addendum.vayechulu-at-the-kiddush@rh-shabbat")
// The `#if night == 1` guard stayed behind with the service seat: in the addendum the
// block always prints, and the year-condition is what the track() band and the caption
// say. Call-form only -- not one literal moved.
#track("On Shabbat, the Kiddush opens here", short: "Vayechulu")[
// R-0803-471(5): the track tag above already says this; the second copy is retired.
#ts("Vay’chulu hashamayim v’ha’aretz v’chol tz’va’am.",
  "וַיְכֻלּ֛וּ הַשָּׁמַ֥יִם וְהָאָ֖רֶץ וְכׇל־צְבָאָֽם׃", label: "Vayechulu")
#ts("Vay’chal Elohim bayom hash’vi’i m’lachto asher asa, vayishbot bayom hash’vi’i mikol m’lachto asher asa.",
  "וַיְכַ֤ל אֱלֹהִים֙ בַּיּ֣וֹם הַשְּׁבִיעִ֔י מְלַאכְתּ֖וֹ אֲשֶׁ֣ר עָשָׂ֑ה וַיִּשְׁבֹּת֙ בַּיּ֣וֹם הַשְּׁבִיעִ֔י מִכׇּל־מְלַאכְתּ֖וֹ אֲשֶׁ֥ר עָשָֽׂה׃")
#ts("Vay’varech Elohim et yom hash’vi’i vay’kadesh oto, ki vo shavat mikol m’lachto asher bara Elohim la’asot.",
  "וַיְבָ֤רֶךְ אֱלֹהִים֙ אֶת־י֣וֹם הַשְּׁבִיעִ֔י וַיְקַדֵּ֖שׁ אֹת֑וֹ כִּ֣י ב֤וֹ שָׁבַת֙ מִכׇּל־מְלַאכְתּ֔וֹ אֲשֶׁר־בָּרָ֥א אֱלֹהִ֖ים לַעֲשֽׂוֹת׃")
#eng(translates: (1, 3), "The heavens and the earth were finished, and all their vast array. On the seventh day God completed the work that had been made, and rested on the seventh day from all the work. And God blessed the seventh day and made it holy, because on it God rested from all the work of creation.")
]
#rubric([Return to the Kiddush — p. #folio-of("ekiddush.kiddush@rh1-maariv").])
]

#let yaknehaz-rh(hare-note: true) = [
#startprayer("Yaknehaz", "הַמַּבְדִּיל", sec: "Shabbat Additions",
  id: "addendum.yaknehaz@rh-shabbat")
#track("On the second night, when it follows Shabbat", short: "the separation")[
// Yaknehaz (MAAR-3 / RH-SHAB, Wave 6) — when the SECOND night follows Shabbat, the
// Kiddush adds ner + havdalah (borei m'orei ha'eish, then hamavdil bein kodesh
// l'kodesh) before Shehecheyanu: the yaknehaz order yayin-kiddush-ner-havdalah-z'man.
// Bracketed alternate. borei m'orei ha'eish reused verbatim from havdalah-rh.typ;
// hamavdil = Metsudah RH Ashkenaz, Kiddush (normalized). English/translit -> gate #3.
// R-0803-207 (2026-08-11): with Ma'ariv Day 2 cut, this second-night-only block is no
// longer reachable via a `night == 2` call (none remains) — surfaced here as a
// bracketed second-night insert in the day-1 render instead; the day-1 service now
// serves both nights. Mechanism: the `night == 2` guard is dropped (render
// unconditionally); the rubric's wording already reads as a second-night conditional,
// so no rewording was needed. Footnote (yaknehaz order) rides whole — WAVE-M2H.
// R-0803-471(5): the condition rides on the line as a terse label; the block is retired.
#stanza(cond: true, "Baruch ata Adonai, Eloheinu melech ha’olam, borei m’orei ha’eish.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, בּוֹרֵא מְאוֹרֵי הָאֵשׁ.", label: "Motza’ei Shabbat · over fire")
#eng(translates: 1, "Blessed are You, Eternal our God, Source of the universe, Creator of the lights of fire.")
#chatimah("Baruch ata Adonai, Eloheinu melech ha’olam, hamavdil bein kodesh l’chol, bein or l’choshech, bein Yisra’el la’amim, bein yom hash’vi’i l’sheshet y’mei hama’aseh, bein k’dushat Shabbat likdushat yom tov hivdalta, v’et yom hash’vi’i misheshet y’mei hama’aseh kidashta, hivdalta v’kidashta et am’cha Yisra’el bikdushatecha. Baruch ata Adonai, hamavdil bein kodesh l’kodesh.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, הַמַּבְדִּיל בֵּין קֹדֶשׁ לְחוֹל, בֵּין אוֹר לְחֹשֶׁךְ, בֵּין יִשְׂרָאֵל לָעַמִּים, בֵּין יוֹם הַשְּׁבִיעִי לְשֵׁשֶׁת יְמֵי הַמַּעֲשֶׂה, בֵּין קְדֻשַּׁת שַׁבָּת לִקְדֻשַּׁת יוֹם טוֹב הִבְדַּלְתָּ, וְאֶת יוֹם הַשְּׁבִיעִי מִשֵּׁשֶׁת יְמֵי הַמַּעֲשֶׂה קִדַּשְׁתָּ, הִבְדַּלְתָּ וְקִדַּשְׁתָּ אֶת עַמְּךָ יִשְׂרָאֵל בִּקְדֻשָּׁתֶךָ. בָּרוּךְ אַתָּה יְיָ, הַמַּבְדִּיל בֵּין קֹדֶשׁ לְקֹדֶשׁ.")
#{ let s1 = "Blessed are You, Eternal our God, Source of the universe, who separates holy from ordinary, light from darkness, Israel from the peoples, the seventh day from the six days of making; who has set apart the holiness of Shabbat from the holiness of the festival, and made the seventh day holy above the six days of making — setting apart and making holy Your people Israel in Your holiness."
   let s2 = "Blessed are You, Eternal One, who separates holy from holy."
   let n2 = [When one holy day flows straight into another — Shabbat into the festival of the second night — the tradition does not skip Havdalah but reshapes it: not "holy from ordinary" but _bein kodesh l'kodesh_, "between holy and holy." The candle is kindled and blessed; the spices are not — they belong to Shabbat's full departure. This is the yaknehaz order (yayin, kiddush, ner, havdalah, z'man), folded into the Kiddush of the second night.]
   if not hare-note { engn(translates: 2, s1 + " " + s2, n2) } else { engn2(translates: 2, s1,
  [YKNHZ, the mnemonic for the order of the blessings, was heard in Yiddish and German as
  _jag den Has_, “hunt the hare.” Medieval Ashkenazi scribes drew the pun: hare-hunt scenes
  with hounds and horns, set in the margin at exactly the page where the mnemonic falls. It
  is a memory aid made visible, and one of the few surviving jokes about pronunciation in
  manuscript illumination.],
  s2, n2) } }
]
#rubric([Return to the Kiddush — p. #folio-of("ekiddush.kiddush@rh1-maariv").])
]

#let kiddush-maariv-rh(
  sec: "Kiddush",
  stem: "ekiddush.",
  occ: "@rh1-maariv",
  night: 1,
) = [
// shb(s) prints s on the FIRST night only — the only night of Rosh Hashanah that can
// be Shabbat (Day 1 falls Mon/Tue/Thu/Shabbat, so night 2 is never erev Shabbat).
#let shb(s) = if night == 1 { s } else { "" }
#startprayer("Kiddush", "קִדּוּשׁ", sec: sec, id: stem + "kiddush" + occ)

// RH-SHAB-4a: on Shabbat, the Kiddush opens with Vayechulu (bracketed alternate).
// RH-1CD-12: FIRST night only — the second night is never Shabbat.
// R-0803-248.1 / P2-SHATZ-MZ-503: the conditional takes a labeled band instead of sitting
// unmarked at the head of the sequence — the same device that gates IN WINTER and TEN DAYS
// OF AWE. Vayechulu keeps its place: it OPENS the Kiddush and was never inside the run.
#rubric([On Shabbat the Kiddush opens with Vayechulu — p. #folio-of("addendum.vayechulu-at-the-kiddush@rh-shabbat").])

// ===================== BOREI P'RI HAGAFEN =====================
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, borei p’ri hagafen.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, בּוֹרֵא פְּרִי הַגָּפֶן.", label: "Blessing over the wine")
#eng(translates: 1, "Blessed are You, Eternal our God, Source of the universe, Creator of the fruit of the vine.")

// ===================== THE SANCTIFICATION OF THE DAY (new day-blessing) ======
// R-0803-189 (2026-08-11): translations interleaved under their stanzas — WAVE-M1 (M-15).
// The two #eng blocks moved verbatim from the former end-of-group position; the #engn
// already sits directly under its chatimah once they move.
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, asher bachar banu mikol am v’rom’manu mikol lashon, v’kid’shanu b’mitzvotav.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר בָּחַר בָּנוּ מִכָּל עָם וְרוֹמְמָנוּ מִכָּל לָשׁוֹן, וְקִדְּשָׁנוּ בְּמִצְוֹתָיו.", label: "Sanctifying the day")
#eng(translates: 2, "Blessed are You, Eternal our God, Source of the universe, who chose us from among all peoples, lifted us up among all tongues, and made us holy with Your mitzvot.")
// R-0803-458(8): the notation note becomes a footnote on the line it describes.
#stanza(condnote: if night == 1 { [The lines in parentheses are added when the first night falls on Shabbat.] } else { none }, "Vatiten lanu Adonai Eloheinu b’ahava " + shb("(et yom haShabbat hazeh v’) ") + "et yom haZikaron hazeh, yom " + shb("(zichron) ") + "t’ru’a " + shb("(b’ahava) ") + "mikra kodesh, zecher litzi’at Mitzrayim.",
  "וַתִּתֶּן לָנוּ יְיָ אֱלֹהֵינוּ בְּאַהֲבָה " + shb("(אֶת יוֹם הַשַּׁבָּת הַזֶּה וְ) ") + "אֶת יוֹם הַזִּכָּרוֹן הַזֶּה, יוֹם " + shb("(זִכְרוֹן) ") + "תְּרוּעָה " + shb("(בְּאַהֲבָה) ") + "מִקְרָא קֹדֶשׁ, זֵכֶר לִיצִיאַת מִצְרָיִם.")
#eng(translates: 3, "And You gave us, Eternal our God, in love, " + shb("(this Shabbat day and) ") + "this Day of Remembrance — a day of " + shb("(the remembrance of) ") + "the shofar-blast" + shb(" (in love)") + ", a holy calling, a remembrance of the going-out from Egypt.")
#chatimah("Ki vanu vacharta v’otanu kidashta mikol ha’amim, ud’varcha emet v’kayam la’ad. Baruch ata Adonai, melech al kol ha’aretz, m’kadesh " + shb("(haShabbat v’)") + "Yisra’el v’Yom haZikaron.",
  "כִּי בָנוּ בָחַרְתָּ וְאוֹתָנוּ קִדַּשְׁתָּ מִכָּל הָעַמִּים, וּדְבָרְךָ אֱמֶת וְקַיָּם לָעַד. בָּרוּךְ אַתָּה יְיָ, מֶלֶךְ עַל כָּל הָאָרֶץ, מְקַדֵּשׁ " + shb("(הַשַּׁבָּת וְ)") + "יִשְׂרָאֵל וְיוֹם הַזִּכָּרוֹן.")
#engn(translates: 4, "For You chose us and made us holy from among all peoples, and Your word is truth, enduring forever. Blessed are You, Eternal One over all the earth, who makes holy " + shb("(Shabbat and) ") + "Israel and the Day of Remembrance.",
  [Kiddush means “sanctification”: we declare the day holy, aloud, over a full cup (Pesachim 106a). On Rosh Hashanah the blessing names the day by its liturgical name — #emph[Yom HaZikaron], the Day of Remembrance — with the shofar-blast at its heart, and closes not on “who makes Shabbat holy” but on the One who makes holy #emph[Israel and the Day of Remembrance].])

// ===================== SHEHECHEYANU =====================
// RH-1CD-12: the new-fruit rubric is an instruction for the SECOND night; printed on the
// first night it named a night that is not tonight.
// R-0803-207 (2026-08-11): surfaced unconditionally — the day-1 service now serves both
// nights, and the rubric already reads as a second-night instruction — WAVE-M2H.
// R-0803-471(5): the condition rides on the line as a terse label; the block is retired.
#stanza(cond: true, "Baruch ata Adonai, Eloheinu melech ha’olam, shehecheyanu v’kiy’manu v’higi’anu lazman hazeh.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, שֶׁהֶחֱיָנוּ וְקִיְּמָנוּ וְהִגִּיעָנוּ לַזְּמַן הַזֶּה.", label: "On the second night · Shehecheyanu")
#engn(translates: 5, "Blessed are You, Eternal our God, Source of the universe, who has kept us alive, sustained us, and brought us to this moment.",
  [Shehecheyanu blesses arrival itself — for having reached a beginning. It is said on both nights of Rosh Hashanah; on the second night, when the newness of a “second first day” is harder to feel, we hold a fruit not yet tasted this season, giving the blessing something concrete to hold.])

// R-0803-248.1 / P2-SHATZ-MZ-503: MOVED here from between the day-blessing and
// Shehecheyanu, where it split the one sequence the leader says over a single raised cup.
// Wine, the sanctification of the day and Shehecheyanu now run contiguously; this block
// hangs off them under its own band, where the two nights that need it will find it and
// the nights that do not can read straight past.
#rubric([Motza’ei Shabbat: Havdalah, p. #folio-of("addendum.yaknehaz@rh-shabbat").])

// ============== Y'HI RATZON · for a sweet year (FIRST night) ==============
// RH-CMP-COV-2-3 (Daniel 2026-07-27), COV-008 as corrected. Sited here because
// RH-MAAR-4 keeps Kiddush inside the evening flow, so this is where the machzor's
// evening hands off to the table.
//
// THE SHORT FORM, and that is sourcing, not softening. The Metsudah Ashkenaz
// machzor (Sefaria: Machzor RH Ashkenaz, Kiddush 19) and Kitzur Shulchan Arukh
// 129:9 both print the y'hi ratzon of the honey-dipped bread with NO divine name
// and NO ancestors clause. The Sefard machzor's longer opening (YY Eloheinu
// velohei avoteinu) is a one-string expansion if Daniel wants it -- the house form
// of exactly that clause already ships at shacharit/torah-service.typ:90. Kept
// short here so this wave introduces neither a new Name rendering nor a fourth
// avoteinu-only vocative into a question that is still open.
//
// NO borei p'ri ha'eitz -- the ruling withholds it (it already prints for the
// second day, concluding-rh.typ). The Ashkenaz custom this follows dips the BREAD,
// which hamotzi already covers, so nothing is left dangling on the page.
//
// Hebrew: SLICED from shipped bytes, not typed. yehi/ratzon/mil'fanecha/
// shet'chadesh/aleinu from shacharit/torah-service.typ:90 (Birkat HaChodesh);
// shana/tova from concluding-rh.typ:85 (Hayom); only umtuka is hand-entered, from
// Sefaria's Machzor RH Sefard, Rosh Hashanah Customs 2.
// Transliteration: "Y'hi ratzon mil'fanecha" verbatim from torah-service.typ:89;
// "shet'chadesh" per RH-1CD-5 (bare tsere -> e), matching the machzor's own
// t'chadesh -- NOT the Shacharit file's pre-ruling "shet'chadeish", a straggler.
// English: "renew for us a good year" is the shipped Hayom rendering, plus "sweet".
#if night == 1 [
#stanza(ritual: [some dip apple in honey], "Y’hi ratzon mil’fanecha shet’chadesh aleinu shana tova umtuka.",
  "יְהִי רָצוֹן מִלְּפָנֶיךָ שֶׁתְּחַדֵּשׁ עָלֵינוּ שָׁנָה טוֹבָה וּמְתוּקָה.", label: "a sweet year")
#engn(translates: 6, "May it be Your will — renew for us a good and sweet year.",
  [The year's first food is sweetened on purpose. The Rosh Hashanah table is a table of _simanim_ —
  signs — and the oldest of them are the foods the Talmud lists — gourd, fenugreek, leek, beet and
  dates (Horayot 12a; Keritot 6a); the bread and apple dipped in honey are the Ashkenazi
  custom our tables keep (Kitzur Shulchan Arukh 129:9). The asking is short, and it asks for something the day's liturgy
  never quite says aloud: not only a good year, but a sweet one.])
]

// V11-19 / P2-USE-MZ-506 (rubric half): R-0803-207 cut Ma'ariv Day 2, so the day-1
// evening serves both nights. The reader is told that here, where the evening ends.
// R-0803-472(2): deleted. R-0803-471(3) retired this class and this one survived as
// "navigation"; it was holding an entire page of its own. Daniel: "that is the dumbest
// note. that entire category was supposed to be removed."
]

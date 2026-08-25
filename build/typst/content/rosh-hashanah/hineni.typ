#import "../../book.typ": *

// ============================================================================
// HINENI (spec-hineni.md, QS-RH-C / RQ6). Drafted as the leader's entrance before
// the shofar service — sung from the back, processing forward; paired with HaMelech.
// R-0803-198 (2026-08-11): RESITED to the morning opening — the first Awakening unit,
// the leader's own prayer before the service begins; the processional staging is
// given up with the move (HaMelech keeps its walked entrance) — WAVE-SH.
// Degendered by omitting only the male-bodied image (uz'kano m'gudal, "beard
// full-grown") — every remaining word is verbatim-traditional (the shorter
// "zaken v'ragil ufirko na'eh" is itself attested, Selichot Nusach Ashkenaz);
// nothing coined (Daniel ruling 2026-07-11). The kuzu Name-cipher is dropped.
// Hebrew from sources/6-05 (Metsudah), verified vs. Sefaria Machzor RH Ashkenaz.
// Full meditation transplanted (opening · lachen avakesh · plea · v'tigar baSatan/
// vihi ratzon · close). Second paragraph (El melech ne'eman) intentionally not set
// — see residual flags. Fable-panel reviewed 2026-07-11: source metegs restored
// across all stanzas and the coined word replaced with attested text (Daniel rulings).
// ============================================================================

// R-0803-198 (2026-08-11): Hineni MOVED to the morning opening — now the first Awakening
// unit (sec: changed from "The Shofar Service"). R-0803-444(8) (2026-08-17) finished the
// move: the id no longer keeps the stale shofar. stem but reads
// awakening.hineni@rh-shacharit, matching the section it has printed in since. That
// retired the LAST check-2 exemption (the id-prefix invariant reported this one unit
// twice — as section #5's mixed prefixes and as 'shofar' not being distinct within the
// morning service). No printed byte moves; required-units.json is re-keyed with it.
// The processional rubric and ritual
// mark no longer held ("walks forward — the day's second entrance, after HaMelech");
// both rewritten minimally for the new position — COMPOSED TEXT, flag for Daniel.
// Ritual-mark wording ⚠ needs RITUAL-MARKS.md re-ratification — WAVE-SH.

// ============================================================================
// R-0803-491(3) (Daniel, 2026-08-20) — E3: THE EXCERPT IN THE SERVICE, THE FULL TEXT
// AT THE BACK. Hineni ran five stanzas at the threshold of the morning, and the leader's
// own meditation was costing the congregation pages it never reads. The ruling: the
// service prints the FIRST and LAST stanza — the honest self-naming and the seal — and
// the whole meditation moves to a back-of-book unit the leader can pray from.
//
// So this file becomes a function with ONE copy of every Hebrew byte and two modes.
// Nothing is retyped and nothing can drift: the closing English is bound once, below,
// and both modes print that same binding. `mode: "full"` prints it through eng() and
// `mode: "excerpt"` through engn() with the teaching footnote, so the note prints ONCE
// in the book — at the threshold, where a reader meets the prayer.
//
// Size−1 and reformat were considered and NOT taken (R-0803-491(3)); do not build them.
// ============================================================================
#let _hineni-close-en = "For You are the One who hears the prayer of Your people Israel in mercy. Blessed are You, Eternal One, who hears prayer."

#let hineni(
  mode: "excerpt",
  sec: "Awakening",
  unit: none,
  id: "awakening.hineni@rh-shacharit",
  newpage: false,
  pointer: none,
) = [
// HANDOFF-CODE-LAYOUT §1 (2026-08-20) — THE BACK-MATTER FULL TEXT COMPACTS, and only it.
// Building the back-matter unit created a fourth single-block tail page of exactly the
// class §1 is clearing, so it is cleared here with the same R-0803-205 primitive. The set
// rules are CONDITIONAL on `mode`, so the one-page excerpt in the service is untouched.
// Bisected at this tree: the tail moved up at 11pt and not at 12pt; 10pt is taken, one
// step of margin below the threshold. 4 pages -> 3. Not one word of text changes.
#set block(spacing: 10pt) if mode == "full"
#set par(spacing: 10pt) if mode == "full"
#startprayer("Hineni", "הִנְנִי", sec: sec, unit: unit, id: id, newpage: newpage)

#stanza("Hineni he’ani/ha’aniyah mima’as, nir’ash/nir’eshet v’nifchad/v’nifchedet mipachad yoshev t’hilot Yisra’el. Bati la’amod ulhitchanen l’fanecha al am’cha Yisra’el asher sh’lachuni, af al pi she’eini k’dai/k’da’it v’hagun/vahaguna l’chach.",
  "הִנְנִי הֶעָנִי/הָעֲנִיָּה מִמַּֽעַשׂ, נִרְעַשׁ/נִרְעֶֽשֶׁת וְנִפְחַד/וְנִפְחֶֽדֶת מִפַּֽחַד יוֹשֵׁב תְּהִלּוֹת יִשְׂרָאֵל. בָּֽאתִי לַעֲמֹד וּלְהִתְחַנֵּן לְפָנֶֽיךָ עַל עַמְּךָ יִשְׂרָאֵל אֲשֶׁר שְׁלָחֽוּנִי, אַף עַל פִּי שֶׁאֵינִי כְּדַאי/כְּדָאִית וְהָגוּן/וַהֲגוּנָה לְכָךְ.")
#eng("Here I am — poor in deeds, shaken and afraid before the One who dwells in the praises of Israel. I have come to stand and plead before You, on behalf of Your people Israel who have sent me — even though I am not worthy of it, not the right one for this.")
#if mode == "full" [
// fable-panel reviewed 2026-07-11 — source metegs restored; degendering uses attested text only (Daniel rulings). Hebrew from sources/6-05 (Name → יְיָ).
#stanza("Lachen avakesh mim’cha, Elohei Avraham, Elohei Yitzchak, ve’lohei Ya’akov, Elohei Sara, Elohei Rivka, Elohei Le’a, Elohei Rachel, Elohei Bilha, ve’lohei Zilpa, Adonai Adonai El rachum v’chanun, Elohei Yisra’el, Shaddai ayom v’nora — heyeh na matzli’ach darki asher ani holech/holechet la’amod ulvakesh rachamim alai v’al sholchai.",
  "לָכֵן אֲבַקֵּשׁ מִמְּךָ אֱלֹהֵי אַבְרָהָם אֱלֹהֵי יִצְחָק וֵאלֹהֵי יַעֲקֹב, אֱלֹהֵי שָׂרָה, אֱלֹהֵי רִבְקָה, אֱלֹהֵי לֵאָה, אֱלֹהֵי רָחֵל, אֱלֹהֵי בִּלְהָה, וֵאלֹהֵי זִלְפָּה. יְיָ יְיָ אֵל רַחוּם וְחַנּוּן אֱלֹהֵי יִשְׂרָאֵל. שַׁדַּי אָיוֹם וְנוֹרָא, הֱיֵה נָא מַצְלִֽיחַ דַּרְכִּי אֲשֶׁר אֲנִי הוֹלֵךְ/הוֹלֶֽכֶת לַעֲמֹד וּלְבַקֵּשׁ רַחֲמִים עָלַי וְעַל שׁוֹלְחָי.")
#eng("Therefore I ask of You — God of Abraham, God of Isaac, and God of Jacob; God of Sarah, God of Rebecca, God of Leah, God of Rachel, God of Bilhah, and God of Zilpah; the Eternal, the Eternal, God compassionate and gracious, God of Israel; Shaddai, awesome and fearful — make my way succeed: the way on which I go to stand and to seek mercy for myself and for those who sent me.")
#stanza("Na al tafshi’em b’chatotai v’al t’chay’vem ba’avonotai, ki chotei/chotet ufoshea/ufosha’at ani. V’al yikal’mu bifsha’ai v’al yevoshu hem bi v’al evosh ani bahem. V’kabel t’filati kitfilat zaken/z’kenah v’ragil/ur’gila ufirko/ufirkah na’eh v’kolo/v’kolah na’im, um’urav/um’urevet b’da’at im hab’riyot.",
  "נָא אַל תַּפְשִׁיעֵם בְּחַטֹּאתַי וְאַל תְּחַיְּבֵם בַּעֲוֹנוֹתַי, כִּי חוֹטֵא/חוֹטֵאת וּפוֹשֵֽׁעַ/וּפוֹשַֽׁעַת אָֽנִי. וְאַל יִכָּלְמוּ בִּפְשָׁעַי וְאַל יֵבֽוֹשׁוּ הֵם בִּי וְאַל אֵבוֹשׁ אֲנִי בָּהֶם. וְקַבֵּל תְּפִלָּתִי כִּתְפִלַּת זָקֵן/זְקֵנָה וְרָגִיל/וּרְגִילָה וּפִרְקוֹ/וּפִרְקָהּ נָאֶה וְקוֹלוֹ/וְקוֹלָהּ נָעִים וּמְעֻרָב/וּמְעֻרֶֽבֶת בְּדַֽעַת עִם הַבְּרִיּוֹת.")
#eng("Do not hold my failings against them, do not let my wrongs count against those who sent me — for I am the one who has failed and done wrong. Let them not be shamed by me, nor I by them. And receive my prayer as You would the prayer of someone seasoned and steady, whose life is honorable, whose voice is warm and welcome, at ease among people.")
#stanza("V’tig’ar baSatan l’val yastineni. Vihi na dilugeinu alecha ahava, v’al kol p’sha’im t’chaseh b’ahava. V’chol tzarot v’ra’ot hafach na lanu ulchol Yisra’el l’sason ulsimcha, l’chayim ulshalom. Ha’emet v’hashalom ehavu. V’lo y’hi shum michshol bitfilati. Vihi ratzon mil’fanecha, Adonai Elohei Avraham, Yitzchak, v’Ya’akov, Sara, Rivka, Le’a, Rachel, Bilha, v’Zilpa, ha’El hagadol hagibor v’hanora, El elyon, Ehyeh asher Ehyeh — shekol hamalachim shehem ma’alei t’filot yavi’u t’filati lifnei chise ch’vodecha, v’yatzigu otah l’fanecha, ba’avur kol hatzadikim v’hachasidim v’hay’sharim, uva’avur k’vod shimcha hagadol v’hanora.",
  "וְתִגְעַר בַּשָּׂטָן לְבַל יַשְׂטִינֵֽנִי. וִיהִי נָא דִלּוּגֵֽנוּ עָלֶֽיךָ אַהֲבָה. וְעַל כָּל פְּשָׁעִים תְּכַסֶּה בְּאַהֲבָה. וְכָל צָרוֹת וְרָעוֹת הֲפָךְ נָא לָנוּ וּלְכָל יִשְׂרָאֵל לְשָׂשׂוֹן וּלְשִׂמְחָה לְחַיִּים וּלְשָׁלוֹם. הָאֱמֶת וְהַשָּׁלוֹם אֱהָֽבוּ וְלֹא יְהִי שׁוּם מִכְשׁוֹל בִּתְפִלָּתִי. וִיהִי רָצוֹן מִלְּפָנֶֽיךָ יְיָ אֱלֹהֵי אַבְרָהָם יִצְחָק וְיַעֲקֹב, שָׂרָה רִבְקָה לֵאָה רָחֵל בִּלְהָה וְזִלְפָּה. הָאֵל הַגָּדוֹל הַגִּבּוֹר וְהַנּוֹרָא. אֵל עֶלְיוֹן. אֶהְיֶה אֲשֶׁר אֶהְיֶה. שֶׁכָּל הַמַּלְאָכִים שֶׁהֵם מַעֲלֵי תְפִלּוֹת. יָבִֽיאוּ תְפִלָּתִי לִפְנֵי כִסֵּא כְבוֹדֶֽךָ. וְיַצִּֽיגוּ אוֹתָהּ לְפָנֶֽיךָ. בַּעֲבוּר כָּל הַצַּדִּיקִים וְהַחֲסִידִים וְהַיְּשָׁרִים. וּבַעֲבוּר כְּבוֹד שִׁמְךָ הַגָּדוֹל וְהַנּוֹרָא.")
#eng("Rebuke the adversary, that it not accuse me. Let our leaping toward You be counted as love, and in love cover over all wrongs. Turn every distress and evil, for us and for all Israel, into gladness and joy, into life and peace. As it is said: love truth and peace — and let there be no stumbling in my prayer. May it be Your will, Eternal One, God of Abraham, Isaac, and Jacob; God of Sarah, Rebecca, Leah, Rachel, Bilhah, and Zilpah — the great, the mighty, and the awesome God, God Most High, 'I Will Be What I Will Be' — that all the angels who carry prayers upward bring my prayer before Your throne of glory and set it before You, for the sake of all the righteous and faithful and upright, and for the sake of the honor of Your great and awesome Name.")
]
#stanza("Ki ata shomea t’filat am’cha Yisra’el b’rachamim. Baruch ata shomea t’fila.",
  "כִּי אַתָּה שׁוֹמֵֽעַ תְּפִלַּת עַמְּךָ יִשְׂרָאֵל בְּרַחֲמִים. בָּרוּךְ אַתָּה שׁוֹמֵֽעַ תְּפִלָּה.")
#if mode == "full" [
#eng(_hineni-close-en)
] else [
#engn(_hineni-close-en,
  // R-0803-198 (2026-08-11): footnote's middle sentences rewritten — "Two entrances frame
  // the High Holy Day morning… Both walk in from the back" no longer holds now that Hineni
  // opens the morning while HaMelech alone keeps the walked entrance — COMPOSED TEXT,
  // flag for Daniel — WAVE-SH.
  [_Hineni_ is not the congregation's prayer but the leader's — a moment of honesty before taking
  on everyone's words. Tradition sings it as an entrance before the shofar service; here it stands
  at the very threshold of the morning, the truth told before the first blessing is led. (Older
  texts insert a mystical cluster of letters here — a coded form of the divine Name; we leave it
  unspoken, and let the plea stand on its own.)])
]
#if pointer != none [
#rubric(pointer)
]
]

#import "../../book.typ": *
// RH-1B-14 (Daniel, Wave 1B): the machzor capitalizes the divine Name in all
// positions; the shipped volumes keep their bytes. Call sites wrap in #context.
// Default false → the evening and Shacharit are byte-identical.
#let nm() = if ss-edition.get().at("divine-caps", default: false) { "Name" } else { "name" }
// QS4 (Psalm 149 vv.6-9 — soften or keep) is RULED CLOSED by RH-1B-1, 2026-07-26:
// they print whole. The 24 trailing `// provisional (QS4)` markers are retired with it.

// Movement II · P'sukei D'zimra (FULL set, SH-15) — from planning/shacharit/spec-psukei-dzimra.md. No gold: the P'sukei Az Yashir close is NOT a convergence line (SH-31).

// ---------------------------------------------------------------------------
// WAVE A of the P'sukei rethink (R-0803-60): all 19 units are parameterized so
// a second arrangement can reuse this text by REFERENCE. Same promotion pattern
// as concluding-hymns.typ (042a6bc) and the in-file `ashrei`. NOTHING here
// changes what prints: every default reproduces the shipped argument, every
// unit self-calls at its defaults immediately below its #let, and all three
// volumes are pixel-identical to the pre-wave render.
//
// Bodies are `= { ... }` (code mode) with code-mode guards `if k(..) { .. }`.
// NOT `= [ ... ]` with `#if c [ .. ]`: markup guards introduce content-block
// whitespace and move the page. The Hebrew was MOVED, never retyped -- which is
// also what keeps psalm-27-rh.typ:15's byte-exactness claim about Psalm 100 true.
//
// PARAMETERS (uniform across all 19):
//   sec:      section name, for a volume that files this unit elsewhere
//   id:       AR-3 stable id
//   title:    display title; must resolve in the manifest's `units` (or `unit:`)
//   unit:     registry-name override, for when `title` is retitled
//   only:     none = the whole unit, shipped bytes; else a list of keys to keep
//   compact:  true = drop every #eng/#engn (the compressed reserve setting)
//   lifeline: a one-sentence English rubric, printed in place of the full set
//   abridge:  MK-03/MK-05 (R-0803-487(1)), TWO units only. baruch-sheamar: drop key "2"'s
//             opening segment (the berachah formula + the songs-of-David attribution) and
//             take en2seal's matching prefix trim. yishtabach: print the opening words and
//             the full chatimah, drop the HEBREW of the fifteen synonyms, keep ALL English.
//             Every other unit is unparameterised, and `shochein-ad` is not edited at all.
//             Default false reconcatenates the split segments to the shipped literal.
//   prelude:  MK-25 (R-0803-489(2)), `yishtabach` only. Content emitted between its
//             startprayer and its opening-words stanza; `none` = shipped bytes.
//
// SELECTOR KEYS are POSITIONAL over each unit's Hebrew calls -- "1".."N" --
// except Nishmat Kol Chai, which keys BY NAME because its paragraphs are fused
// and numbers would not survive a re-stanzaing. For the psalms that set one
// stanza per verse (30, 91, 100, 146-150, 84) position IS the verse number; for
// Ashrei, Hodu and Psalms 92-93, stanzas are fused, so it is position only.
// Where one English line renders more than one Hebrew call, it is guarded by
// every key it covers, so `only:` can never print a translation whose Hebrew
// was dropped (Baruch She'amar 3/2, Psalm 92 6/5, Psalm 93 4/3).
// ---------------------------------------------------------------------------
#let baruch-sheamar(
  sec: "P’sukei D’zimra",
  id: "psukei.baruch-sheamar@shabbat-shacharit",
  title: "Baruch She'amar",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,

  // the fused "2"+seal English keeps its shipped seat under the seal in BOTH orders. English is
  // bound once below and emitted in one of two orders (code-mode guards, per this file's Wave-A
  // discipline). Default false reproduces every SHACHARIT call — the self-call below, full-psukei's
  // compact reserve call, and psukei-core's — byte-for-byte — WAVE-SH.
  interleave: false,

  // opening segment -- the berachah formula and the songs-of-David attribution, exactly the
  // two clauses Mishkan HaNefesh cuts -- and takes en2seal's matching prefix trim with it.
  // Default false reconcatenates every segment to the shipped literal, so the Shacharit
  // self-call below, full-psukei's compact reserve call and psukei-core's call all emit the
  // shipped bytes. Machzor-only in practice: it is passed at exactly one live call site.
  abridge: false,
  tzitzit-mark: true,
  // byte-identical.
  seal-note: true,
  gold-seals: false,
) = {
  let k(x) = only == none or x in only
  let seal = if gold-seals { chatimah } else { sealn }
  // MK-03 (K3): the shipped literal, SPLIT, never retyped. BS2A + " " + BS2B is the
  // shipped string character for character (asserted when the split was cut); the
  // abridged arm emits BS2B alone. The doubled ",." after ha'olam is the FILE'S OWN and
  // rides in BS2A untouched -- not a typo to fix, and fixing it would fail the compare.
  let BS2A-TR = "Baruch ata Adonai Eloheinu melech ha’olam, ha’El, ha’av harachaman, hamhulal b’fi amo, m’shubach umfo’ar bilshon chasidav va’avadav, uvshirei David avdecha."
  let BS2A-HE = "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם,. הָאֵל, הָאָב הָרַחֲמָן הַמְהֻלָּל בְּפִי עַמּוֹ. מְשֻׁבָּח וּמְפֹאָר בִּלְשׁוֹן חֲסִידָיו וַעֲבָדָיו. וּבְשִׁירֵי דָוִד עַבְדֶּךָ."
  let BS2B-TR = "N’halelcha Adonai Eloheinu bishvachot uvizmirot, ungadelcha unshabechacha unfa’ercha, v’nazkir shimcha malkeinu Eloheinu. Yachid chei ha’olamim. Melech m’shubach umfo’ar adei ad sh’mo hagadol."
  let BS2B-HE = "נְהַלֶּלְךָ יְיָ אֱלֹהֵינוּ בִּשְׁבָחוֹת וּבִזְמִרוֹת. וּנְגַדֶּלְךָ וּנְשַׁבֵּחֲךָ וּנְפָאֶרְךָ, וְנַזְכִּיר שִׁמְךָ מַלְכֵּנוּ אֱלֹהֵינוּ. יָחִיד חֵי הָעוֹלָמִים. מֶלֶךְ מְשֻׁבָּח וּמְפֹאָר עֲדֵי עַד שְׁמוֹ הַגָּדוֹל."
  let en1 = eng(translates: 1, "Blessed is the One who spoke, and the world came to be. Blessed is the One. Blessed is the Maker of beginnings. Blessed is the One who speaks and does. Blessed is the One who decrees and fulfills. Blessed is the One who has mercy on the earth. Blessed is the One who has mercy on all creatures. Blessed is the One who gives good reward to those who stand in awe. Blessed is the One who lives forever and endures for all time. Blessed is the One who redeems and rescues. Blessed is that Name.")
  // MK-03 / payload §2.2 item 1: a PREFIX TRIM, no stitch. The abridged arm opens at
  // "With praises and with songs", dropping the berachah formula and the songs-of-David
  // attribution -- the same two clauses the Hebrew drops. BOTH nm() splices and the
  // context wrapper live in the surviving half and are preserved byte-exact.
  let en2pre = "Blessed are You, Eternal our God, Source of the universe — the God, the merciful Source, praised by the mouth of Your people, glorified by the tongue of the faithful and of all who serve You, extolled in the songs of David Your servant. "
  let en2seal = context {
    let s = (if abridge { "" } else { en2pre }) + "With praises and with songs we praise You, Eternal our God — we make You great, we laud You, we glorify You, and we call Your " + nm() + " to mind, our God: the Only One, life of all the worlds — lauded and glorified, whose great " + nm() + " endures to the very end of time. Blessed are You, Eternal One, sung in praises."
    if seal-note { engn(translates: (2, 3), s,
      [Baruch She'amar opens the "verses of song." Custom holds it should be sung standing, some holding the front tzitzit, because it blesses the very act of blessing — the speech by which, the tradition imagines, the world was called into being (drawn from _b'asarah ma'amarot_, the ten utterances of creation, Avot 5:1).]) } else { eng(translates: (2, 3), s) }
  }
  startprayer(title, "בָּרוּךְ שֶׁאָמַר", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  // ⚠ CHECK: add "Baruch She'amar" → its UNITS name in ALIASES so startprayer resolves

  if k("1") { stanza(ritual: if tzitzit-mark { [some hold the front two tzitzit through this blessing] } else { none }, "Baruch she’amar v’haya ha’olam. Baruch hu. Baruch oseh v’reishit. Baruch omer v’oseh. Baruch gozer umkayem. Baruch m’rachem al ha’aretz. Baruch m’rachem al hab’riyot. Baruch m’shalem sachar tov lire’av. Baruch chai la’ad v’kayam lanetzach. Baruch podeh umatzil. Baruch sh’mo.",
    "בָּרוּךְ שֶׁאָמַר וְהָיָה הָעוֹלָם. בָּרוּךְ הוּא. בָּרוּךְ עוֹשֶׂה בְרֵאשִׁית. בָּרוּךְ אוֹמֵר וְעוֹשֶׂה. בָּרוּךְ גּוֹזֵר וּמְקַיֵּם. בָּרוּךְ מְרַחֵם עַל הָאָרֶץ. בָּרוּךְ מְרַחֵם עַל הַבְּרִיּוֹת. בָּרוּךְ מְשַׁלֵּם שָׂכָר טוֹב לִירֵאָיו. בָּרוּךְ חַי לָעַד וְקַיָּם לָנֶצַח. בָּרוּךְ פּוֹדֶה וּמַצִּיל. בָּרוּךְ שְׁמוֹ.") }
  if interleave and not compact and k("1") { xref-anchor(id); en1 }
  if k("2") { if abridge { stanza(BS2B-TR, BS2B-HE) }
              else { stanza(BS2A-TR + " " + BS2B-TR, BS2A-HE + " " + BS2B-HE) } }
  if k("seal") { seal("Baruch ata Adonai, melech m’hulal batishbachot.",
    "בָּרוּךְ אַתָּה יְיָ, מֶלֶךְ מְהֻלָּל בַּתִּשְׁבָּחוֹת.") }
  if not interleave and not compact and k("1") { xref-anchor(id); en1 }
  if not compact and (k("2") or k("seal")) { en2seal }
}
#baruch-sheamar()

#let hodu-davids-song(
  sec: "P’sukei D’zimra",
  id: "psukei.hodu-davids-song@shabbat-shacharit",
  title: "Hodu",
  unit: "Hodu — David’s Song",
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "הוֹדוּ", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  rubric([1 Chronicles 16 — the song at the coming of the Ark])
  if k("1") { stanza("Hodu la’Adonai kir’u vishmo, hodi’u va’amim alilotav.",
    "הוֹדוּ לַיְיָ קִרְאוּ בִשְׁמוֹ הוֹדִיעוּ בָעַמִּים עֲלִילֹתָיו.", label: "1 Chr 16:8") }
  if k("2") { stanza("Shiru lo zam’ru lo, sichu b’chol niflotav.",
    "שִׁירוּ לוֹ זַמְּרוּ־לוֹ שִׂיחוּ בְּכׇל־נִפְלְאֹתָיו.") }
  if k("3") { stanza("Hit’hal’lu b’shem kodsho, yismach lev m’vakshei Adonai.",
    "הִתְהַלְלוּ בְּשֵׁם קׇדְשׁוֹ יִשְׂמַח לֵב מְבַקְשֵׁי יְיָ.") }
  if k("4") { stanza("Dirshu Adonai v’uzo, bak’shu fanav tamid.",
    "דִּרְשׁוּ יְיָ וְעֻזּוֹ בַּקְּשׁוּ פָנָיו תָּמִיד.") }
  if k("5") { stanza("Zichru niflotav asher asa, mof’tav umishp’tei fihu.",
    "זִכְרוּ נִפְלְאֹתָיו אֲשֶׁר עָשָׂה מֹפְתָיו וּמִשְׁפְּטֵי־פִיהוּ.") }
  if k("6") { stanza("Zera Yisra’el avdo, b’nei Ya’akov b’chirav.",
    "זֶרַע יִשְׂרָאֵל עַבְדּוֹ בְּנֵי יַעֲקֹב בְּחִירָיו.") }
  if k("7") { stanza("Hu Adonai Eloheinu, b’chol ha’aretz mishpatav.",
    "הוּא יְיָ אֱלֹהֵינוּ בְּכׇל־הָאָרֶץ מִשְׁפָּטָיו.") }
  if k("8") { stanza("Zichru l’olam b’rito, davar tziva l’elef dor.",
    "זִכְרוּ לְעוֹלָם בְּרִיתוֹ דָּבָר צִוָּה לְאֶלֶף דּוֹר.") }
  if k("9") { stanza("Asher karat et Avraham, ushvu’ato l’Yitzchak.",
    "אֲשֶׁר כָּרַת אֶת־אַבְרָהָם וּשְׁבוּעָתוֹ לְיִצְחָק.") }
  if k("10") { stanza("Vaya’amideha l’Ya’akov l’chok, l’Yisra’el b’rit olam.",
    "וַיַּעֲמִידֶהָ לְיַעֲקֹב לְחֹק לְיִשְׂרָאֵל בְּרִית עוֹלָם.") }
  if k("11") { stanza("Lemor l’cha eten eretz K’na’an, chevel nachalat’chem.",
    "לֵאמֹר לְךָ אֶתֵּן אֶרֶץ־כְּנָעַן חֶבֶל נַחֲלַתְכֶם.") }
  if k("12") { stanza("Bihyot’chem m’tei mispar, kim’at v’garim bah.",
    "בִּהְיוֹתְכֶם מְתֵי מִסְפָּר כִּמְעַט וְגָרִים בָּהּ.") }
  if k("13") { stanza("Vayit’hal’chu migoy el goy, umimamlacha el am acher.",
    "וַיִּתְהַלְּכוּ מִגּוֹי אֶל־גּוֹי וּמִמַּמְלָכָה אֶל־עַם אַחֵר.") }
  if k("14") { stanza("Lo hiniach l’ish l’oshkam, vayochach aleihem m’lachim.",
    "לֹא־הִנִּיחַ לְאִישׁ לְעׇשְׁקָם וַיּוֹכַח עֲלֵיהֶם מְלָכִים.") }
  if k("15") { stanza("Al tig’u vimshichai, uvinvi’ai al tare’u.",
    "אַל־תִּגְּעוּ בִּמְשִׁיחָי וּבִנְבִיאַי אַל־תָּרֵעוּ.") }
  if k("16") { stanza("Shiru la’Adonai kol ha’aretz, bas’ru miyom el yom y’shuato.",
    "שִׁירוּ לַיְיָ כׇּל־הָאָרֶץ בַּשְּׂרוּ מִיּוֹם־אֶל־יוֹם יְשׁוּעָתוֹ.") }
  if k("17") { stanza("Sap’ru vagoyim et k’vodo, b’chol ha’amim niflotav.",
    "סַפְּרוּ בַגּוֹיִם אֶת־כְּבוֹדוֹ בְּכׇל־הָעַמִּים נִפְלְאֹתָיו.") }
  if k("18") { stanza("Ki gadol Adonai umhulal m’od, v’nora hu al kol elohim.",
    "כִּי גָדוֹל יְיָ וּמְהֻלָּל מְאֹד וְנוֹרָא הוּא עַל־כׇּל־אֱלֹהִים.") }
  if k("19") { stanza("Ki kol elohei ha’amim elilim, va’Adonai shamayim asa.",
    "כִּי כׇּל־אֱלֹהֵי הָעַמִּים אֱלִילִים וַיְיָ שָׁמַיִם עָשָׂה.") }
  if k("20") { stanza("Hod v’hadar l’fanav, oz v’chedva bimkomo.",
    "הוֹד וְהָדָר לְפָנָיו עֹז וְחֶדְוָה בִּמְקֹמוֹ.") }
  if k("21") { stanza("Havu la’Adonai mishp’chot amim, havu la’Adonai kavod va’oz.",
    "הָבוּ לַיְיָ מִשְׁפְּחוֹת עַמִּים הָבוּ לַיְיָ כָּבוֹד וָעֹז.") }
  if k("22") { stanza("Havu la’Adonai k’vod sh’mo, s’u mincha uvo’u l’fanav, hishtachavu la’Adonai b’hadrat kodesh.",
    "הָבוּ לַיְיָ כְּבוֹד שְׁמוֹ, שְׂאוּ מִנְחָה וּבֹאוּ לְפָנָיו הִשְׁתַּחֲווּ לַיְיָ בְּהַדְרַת־קֹדֶשׁ.") }
  if k("23") { stanza("Chilu milfanav kol ha’aretz, af tikon tevel bal timot.",
    "חִילוּ מִלְּפָנָיו כׇּל־הָאָרֶץ אַף־תִּכּוֹן תֵּבֵל בַּל־תִּמּוֹט.") }
  if k("24") { stanza("Yism’chu hashamayim v’tagel ha’aretz, v’yom’ru vagoyim Adonai malach.",
    "יִשְׂמְחוּ הַשָּׁמַיִם וְתָגֵל הָאָרֶץ וְיֹאמְרוּ בַגּוֹיִם יְיָ מָלָךְ.") }
  if k("25") { stanza("Yir’am hayam umlo’o, ya’alotz hasadeh v’chol asher bo.",
    "יִרְעַם הַיָּם וּמְלוֹאוֹ יַעֲלֹץ הַשָּׂדֶה וְכׇל־אֲשֶׁר־בּוֹ.") }
  if k("26") { stanza("Az y’ran’nu atzei haya’ar, milifnei Adonai ki va lishpot et ha’aretz.",
    "אָז יְרַנְּנוּ עֲצֵי הַיָּעַר, מִלִּפְנֵי יְיָ כִּי־בָא לִשְׁפּוֹט אֶת־הָאָרֶץ.") }
  if k("27") { stanza("Hodu la’Adonai ki tov, ki l’olam chasdo.",
    "הוֹדוּ לַיְיָ כִּי טוֹב כִּי לְעוֹלָם חַסְדּוֹ.") }
  if k("28") { stanza("V’imru hoshi’einu Elohei yish’einu, v’kab’tzeinu v’hatzileinu min hagoyim, l’hodot l’shem kodshecha, l’hishtabeach bit’hilatecha.",
    "וְאִמְרוּ הוֹשִׁיעֵנוּ אֱלֹהֵי יִשְׁעֵנוּ וְקַבְּצֵנוּ וְהַצִּילֵנוּ מִן־הַגּוֹיִם, לְהֹדוֹת לְשֵׁם קׇדְשֶׁךָ לְהִשְׁתַּבֵּחַ בִּתְהִלָּתֶךָ.") }
  if k("29") { sealn("Baruch Adonai Elohei Yisra’el min ha’olam v’ad ha’olam, vayomru chol ha’am amen v’halel la’Adonai.",
    "בָּרוּךְ יְיָ אֱלֹהֵי יִשְׂרָאֵל מִן־הָעוֹלָם וְעַד הָעֹלָם, וַיֹּאמְרוּ כׇל־הָעָם אָמֵן וְהַלֵּל לַיְיָ.") }
  if not compact and k("1") { eng("Give thanks to the One, call out that name, tell the peoples what the One has done.") }
  if not compact and k("2") { eng("Sing to the One, sing praises, speak of all those wonders.") }
  if not compact and k("3") { eng("Glory in that holy name; let the hearts of all who seek the One be glad.") }
  if not compact and k("4") { eng("Turn to the One and that strength; seek that Presence always.") }
  if not compact and k("5") { eng("Remember the wonders the One has done, the signs, and the judgments spoken —") }
  if not compact and k("6") { eng("O offspring of Israel, God’s servant — children of Jacob, the chosen ones.") }
  if not compact and k("7") { eng("The One is our God; those judgments fill all the earth.") }
  if not compact and k("8") { eng("Remember the covenant forever, the word commanded for a thousand generations —") }
  if not compact and k("9") { eng("the covenant made with Abraham, and the oath sworn to Isaac,") }
  if not compact and k("10") { eng("set firm for Jacob as a statute, for Israel as an everlasting covenant,") }
  if not compact and k("11") { eng("saying: to you I will give the land of Canaan as your allotted heritage.") }
  if not compact and k("12") { eng("When you were few in number, a handful, and strangers in it,") }
  if not compact and k("13") { eng("wandering from nation to nation, from one kingdom to another people,") }
  if not compact and k("14") { eng("the One let no one oppress them, and rebuked kings on their account:") }
  if not compact and k("15") { eng("\"Do not touch My anointed ones, and do not harm My prophets.\"") }
  if not compact and k("16") { eng("Sing to the One, all the earth; proclaim that saving help from day to day.") }
  if not compact and k("17") { eng("Tell of that glory among the nations, those wonders among all peoples.") }
  if not compact and k("18") { eng("For great is the One and greatly to be praised, held in awe above all gods.") }
  if not compact and k("19") { eng("For all the gods of the peoples are mere idols, but the One made the heavens.") }
  if not compact and k("20") { eng("Splendor and majesty are before that Presence, strength and joy in that place.") }
  if not compact and k("21") { eng("Give to the One, O families of the peoples, give to the One glory and strength.") }
  if not compact and k("22") { eng("Give to the One the glory of that name; lift up an offering and come before that Presence; bow to the One in the beauty of holiness.") }
  if not compact and k("23") { eng("Tremble before that Presence, all the earth; indeed the world stands firm, it will not be shaken.") }
  if not compact and k("24") { eng("Let the heavens rejoice and the earth be glad; let them say among the nations: the One reigns.") }
  if not compact and k("25") { eng("Let the sea and all that fills it roar; let the field exult, and everything in it.") }
  if not compact and k("26") { eng("Then the trees of the forest will sing for joy before the One, who comes to judge the earth.") }
  if not compact and k("27") { eng("Give thanks to the One, who is good, whose love is forever.") }
  if not compact and k("28") { context eng("And say: rescue us, O God of our rescue; gather us and save us from among the nations, to give thanks to Your holy " + nm() + ", to glory in Your praise.") }
  if not compact and k("29") { engn("Blessed is the One, the God of Israel, from everlasting to everlasting — and all the people said: Amen, and praise to the One.",
    [This is the oldest "anthology psalm" in the service: 1 Chronicles 16 splices together pieces of Psalms 105, 96, and 106. Nearly the whole passage reappears, verse for verse, in the psalms we will sing next — a reminder that a people’s praise is handed down and re-sung.]) }
}
#hodu-davids-song()

#let mizmor-shir(
  sec: "P’sukei D’zimra",
  id: "psukei.mizmor-shir@shabbat-shacharit",
  title: "Mizmor Shir",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "מִזְמוֹר שִׁיר", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  if k("1") { stanza("Mizmor shir chanukat habayit l’David.",
    "מִזְמוֹר שִׁיר־חֲנֻכַּת הַבַּיִת לְדָוִד.") }
  if k("2") { stanza("Aromimcha Adonai ki dilitani, v’lo simachta oy’vai li.",
    "אֲרוֹמִמְךָ יְיָ כִּי דִלִּיתָנִי, וְלֹא־שִׂמַּחְתָּ אֹיְבַי לִי.") }
  if k("3") { stanza("Adonai Elohai, shiva’ti eilecha vatirpa’eni.",
    "יְיָ אֱלֹהָי, שִׁוַּעְתִּי אֵלֶיךָ וַתִּרְפָּאֵנִי.") }
  if k("4") { stanza("Adonai he’elita min sh’ol nafshi, chiyitani miyor’di vor.",
    "יְיָ הֶעֱלִיתָ מִן־שְׁאוֹל נַפְשִׁי, חִיִּיתַנִי מִיׇּרְדִי־בוֹר.") }
  if k("5") { stanza("Zam’ru la’Adonai chasidav, v’hodu l’zecher kodsho.",
    "זַמְּרוּ לַיְיָ חֲסִידָיו, וְהוֹדוּ לְזֵכֶר קׇדְשׁוֹ.") }
  if k("6") { stanza("Ki rega b’apo, chayim birtzono; ba’erev yalin bechi, v’laboker rina.",
    "כִּי רֶגַע בְּאַפּוֹ חַיִּים בִּרְצוֹנוֹ בָּעֶרֶב יָלִין בֶּכִי וְלַבֹּקֶר רִנָּה.") }
  if k("7") { stanza("Va’ani amarti v’shalvi, bal emot l’olam.",
    "וַאֲנִי אָמַרְתִּי בְשַׁלְוִי, בַּל־אֶמּוֹט לְעוֹלָם.") }
  if k("8") { stanza("Adonai birtzoncha he’emadta l’harari oz; histarta fanecha, hayiti nivhal.",
    "יְיָ בִּרְצוֹנְךָ הֶעֱמַדְתָּה לְהַרְרִי־עֹז הִסְתַּרְתָּ פָנֶיךָ הָיִיתִי נִבְהָל.") }
  if k("9") { stanza("Eilecha Adonai ekra, v’el Adonai etchanan.",
    "אֵלֶיךָ יְיָ אֶקְרָא, וְאֶל־אֲדֹנָי אֶתְחַנָּן.") }
  if k("10") { stanza("Mah betza b’dami b’ridti el shachat? Hayod’cha afar? Hayagid amitecha?",
    "מַה־בֶּצַע בְּדָמִי בְּרִדְתִּי אֶל־שָׁחַת הֲיוֹדְךָ עָפָר, הֲיַגִּיד אֲמִתֶּךָ.") }
  if k("11") { stanza("Sh’ma Adonai v’choneni, Adonai heyeh ozer li.",
    "שְׁמַע־יְיָ וְחׇנֵּנִי, יְיָ הֱיֵה־עֹזֵר לִי.") }
  if k("12") { stanza("Hafachta misp’di l’machol li, pitachta saki vat’az’reni simcha.",
    "הָפַכְתָּ מִסְפְּדִי לְמָחוֹל לִי פִּתַּחְתָּ שַׂקִּי, וַתְּאַזְּרֵנִי שִׂמְחָה.") }
  if k("13") { sealn("L’ma’an y’zamercha chavod v’lo yidom, Adonai Elohai l’olam odeka.",
    "לְמַעַן יְזַמֶּרְךָ כָבוֹד וְלֹא יִדֹּם, יְיָ אֱלֹהַי לְעוֹלָם אוֹדֶךָּ.") }
  if not compact and k("1") { eng("A psalm of David. A song for the dedication of the House.") }
  if not compact and k("2") { eng("I lift You high, O One, for You raised me up, and did not let my enemies gloat over me.") }
  if not compact and k("3") { eng("My God, I cried out to You, and You healed me.") }
  if not compact and k("4") { eng("O One, You brought me up from Sheol, kept me alive from going down to the Pit.") }
  if not compact and k("5") { eng("Sing to the One, you faithful ones, and give thanks to that holy name.") }
  if not compact and k("6") { eng("For anger lasts a moment, but favor a lifetime; weeping may lodge for the night, but with morning comes joy.") }
  if not compact and k("7") { eng("In my ease I once said: I will never be shaken.") }
  if not compact and k("8") { eng("O One, in Your favor You set me firm as a mountain of strength; then You hid Your face, and I was terrified.") }
  if not compact and k("9") { eng("To You, O One, I call; to my God I plead for grace:") }
  if not compact and k("10") { eng("What is gained by my blood, by my going down to the grave? Can dust give You thanks? Can it tell of Your faithfulness?") }
  if not compact and k("11") { eng("Hear, O One, and be gracious to me; O One, be my help.") }
  if not compact and k("12") { eng("You turned my mourning into dancing, loosed my sackcloth and wrapped me in joy —") }
  if not compact and k("13") { engn("So that my whole being might sing to You and never fall silent — my God, forever I will thank You.",
    [Weeping may lodge for the night, but with morning comes joy (v.6) — the line that made this dedication-psalm a morning song, sung as the day, and the self, are made new.]) }
}
#mizmor-shir()

// Ashrei — parameterized (approach A, 2026-07-22 Wave 3) so the RH Mincha can
// reuse the SAME text under its own section + AR-3 id. Called inline just below
// with the defaults, so every current #include (Shacharit + machzor morning) is
// byte-identical.
#let ashrei(
  sec: "P’sukei D’zimra",
  id: "psukei.ashrei@shabbat-shacharit",
  title: "Ashrei",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
  sung: (),  // Wave B: keys rendered at Hebrew weight 500 (core only; default = shipped bytes)
  opening-note: none,
  // The ritual() helper this note once named WAS DELETED with the margin channel

  open-ritual: none,

  // flow:true renders each verse as a compact Hebrew/translit PAIR — one block(breakable:
  // false) per verse, Hebrew ~13pt right-aligned above its translit at ~8.5pt italic MUT,
  // 1.5pt between them, 4pt after — instead of the wide two-column stanza() grid, and
  // consolidates the English into running eng()-style paragraphs set after each natural
  // acrostic seam (roughly every 5–6 verses) instead of one paragraph per verse. Every
  // Hebrew/translit/English string is bound ONCE, just below, and read by BOTH paths —
  // the flow path only re-groups and re-lays-out what the default path already prints.
  // Default false reproduces every existing call (the Shabbat Shacharit daily core AND
  // its compact back-matter reserve) byte-for-byte; the machzor opts in at its two call
  // sites (mincha-rh.typ, shirei-tshuvah-FULL.typ) — WAVE-MIN.
  seal-note2: none,
  amos-virgin: true,
  flow: false,
  gold-seals: false,
) = {
  let k(x) = only == none or x in only
  let seal = if gold-seals { chatimah } else { sealn }

  // ---- every sacred string bound ONCE — both paths below read these, never retype them ----
  let TR1 = "Ashrei yoshvei veitecha, od y’hal’lucha sela."
  let HE1 = "אַשְׁרֵי יוֹשְׁבֵי בֵיתֶךָ, עוֹד יְהַלְלוּךָ סֶּלָה."
  let EN1 = "Happy are those who dwell in Your house; they never stop praising You. Selah."
  let TR2 = "Ashrei ha’am shekacha lo, ashrei ha’am she’Adonai Elohav."
  // provisional — שֶׁיְיָ retained (conventional siddur pointing of Ps 144:15); the 2-04
  // nikud-only block reads שֱׁיְיָ (chataf-segol) — needs a reconciliation ruling, see ⚠ CHECK
  let HE2 = "אַשְׁרֵי הָעָם שֶׁכָּכָה לּוֹ, אַשְׁרֵי הָעָם שֶׁיְיָ אֱלֹהָיו."
  let EN2 = "Happy the people for whom it is so; happy the people whose God is the One."

  let TR3S = "T’hila l’David."
  let HE3S = "תְּהִלָּה לְדָוִד"
  let EN3S = "A song of praise, of David."
  let TR3 = "Aromimcha Elohai hamelech, va’avarcha shimcha l’olam va’ed."
  let HE3 = "אֲרוֹמִמְךָ אֱלוֹהַי הַמֶּלֶךְ, וַאֲבָרְכָה שִׁמְךָ לְעוֹלָם וָעֶד."
  let LBL3 = "א"
  let EN3A = "I will lift You high, my God, my Sovereign, and bless Your "
  let EN3B = " forever and ever."

  let TR4 = "B’chol yom avarcheka, va’ahalela shimcha l’olam va’ed."
  let HE4 = "בְּכׇל־יוֹם אֲבָרְכֶךָּ, וַאֲהַלְלָה שִׁמְךָ לְעוֹלָם וָעֶד."
  let LBL4 = "ב"
  let EN4A = "Every day I will bless You, and praise Your "
  let EN4B = " forever and ever."

  let TR5 = "Gadol Adonai umhulal m’od, v’ligdulato ein cheker."
  let HE5 = "גָּדוֹל יְיָ וּמְהֻלָּל מְאֹד, וְלִגְדֻלָּתוֹ אֵין חֵקֶר."
  let LBL5 = "ג"
  let EN5 = "Great is the One, and greatly to be praised; that greatness is beyond all searching out."

  let TR6 = "Dor l’dor y’shabach ma’asecha, ugvurotecha yagidu."
  let HE6 = "דּוֹר לְדוֹר יְשַׁבַּח מַעֲשֶׂיךָ, וּגְבוּרֹתֶיךָ יַגִּידוּ."
  let LBL6 = "ד"
  let EN6 = "One generation praises Your works to the next, and tells of Your mighty acts."

  let TR7 = "Hadar k’vod hodecha, v’divrei niflotecha asicha."
  let HE7 = "הֲדַר כְּבוֹד הוֹדֶךָ, וְדִבְרֵי נִפְלְאֹתֶיךָ אָשִׂיחָה."
  let LBL7 = "ה"
  let EN7 = "On the glorious splendor of Your majesty, and Your wondrous deeds, I will meditate."

  let TR8 = "Ve’ezuz nor’otecha yomeru, ugdulatcha asaprena."
  let HE8 = "וֶעֱזוּז נוֹרְאֹתֶיךָ יֹאמֵרוּ, וּגְדֻלָּתְךָ אֲסַפְּרֶנָּה."
  let LBL8 = "ו"
  let EN8 = "They will speak of the might of Your awesome acts, and I will recount Your greatness."

  let TR9 = "Zecher rav tuvcha yabi’u, v’tzidkatcha y’ranenu."
  let HE9 = "זֵכֶר רַב־טוּבְךָ יַבִּיעוּ, וְצִדְקָתְךָ יְרַנֵּנוּ."
  let LBL9 = "ז"
  let EN9 = "They will pour out the memory of Your abundant goodness, and sing of Your justice."

  let TR10 = "Chanun v’rachum Adonai, erech apayim ugdol-chased."
  let HE10 = "חַנּוּן וְרַחוּם יְיָ, אֶרֶךְ אַפַּיִם וּגְדׇל־חָסֶד."
  let LBL10 = "ח"
  let EN10 = "Gracious and compassionate is the One, slow to anger and great in love."

  let TR11 = "Tov Adonai lakol, v’rachamav al kol ma’asav."
  let HE11 = "טוֹב־יְיָ לַכֹּל, וְרַחֲמָיו עַל־כׇּל־מַעֲשָׂיו."
  let LBL11 = "ט"
  let EN11 = "The One is good to all, and that mercy rests upon all creation."

  let TR12 = "Yoducha Adonai kol ma’asecha, vachasidecha y’varchucha."
  let HE12 = "יוֹדוּךָ יְיָ כׇּל־מַעֲשֶׂיךָ, וַחֲסִידֶיךָ יְבָרְכוּכָה."
  let LBL12 = "י"
  let EN12 = "All Your works will thank You, and the faithful will bless You."

  let TR13 = "K’vod malchutcha yomeru, ugvuratcha y’daberu."
  let HE13 = "כְּבוֹד מַלְכוּתְךָ יֹאמֵרוּ, וּגְבוּרָתְךָ יְדַבֵּרוּ."
  let LBL13 = "כ"
  let EN13 = "They will tell the glory of Your reign, and speak of Your power —"

  let TR14 = "L’hodia livnei ha’adam g’vurotav, uchvod hadar malchuto."
  let HE14 = "לְהוֹדִיעַ לִבְנֵי הָאָדָם גְּבוּרֹתָיו, וּכְבוֹד הֲדַר מַלְכוּתוֹ."
  let LBL14 = "ל"
  let EN14 = "to make known to all people those mighty acts, and the glorious splendor of that reign."

  let TR15 = "Malchutcha malchut kol olamim, umemshaltcha b’chol dor vador."
  let HE15 = "מַלְכוּתְךָ מַלְכוּת כׇּל־עֹלָמִים, וּמֶמְשַׁלְתְּךָ בְּכׇל־דּוֹר וָדֹר."
  let LBL15 = "מ"
  let EN15 = "Your reign is a reign for all worlds, and Your rule endures through every generation."

  let TR16 = "Somech Adonai l’chol hanoflim, v’zokef l’chol hak’fufim."
  let HE16 = "סוֹמֵךְ יְיָ לְכׇל־הַנֹּפְלִים, וְזוֹקֵף לְכׇל־הַכְּפוּפִים."
  let LBL16 = "ס"
  let EN16 = "The One holds up all who fall, and lifts up all who are bowed down."

  let TR17 = "Einei chol eilecha y’saberu, v’ata noten lahem et ochlam b’ito."
  let HE17 = "עֵינֵי־כֹל אֵלֶיךָ יְשַׂבֵּרוּ, וְאַתָּה נוֹתֵן־לָהֶם אֶת־אׇכְלָם בְּעִתּוֹ."
  let LBL17 = "ע"
  let EN17 = "The eyes of all look to You in hope, and You give them their food in its season."

  let TR18 = "Poteach et yadecha, umasbia l’chol chai ratzon."
  let HE18 = "פּוֹתֵחַ אֶת־יָדֶךָ, וּמַשְׂבִּיעַ לְכׇל־חַי רָצוֹן."
  let LBL18 = "פ"
  let EN18 = "You open Your hand and satisfy the desire of every living thing."

  let TR19 = "Tzadik Adonai b’chol d’rachav, v’chasid b’chol ma’asav."
  let HE19 = "צַדִּיק יְיָ בְּכׇל־דְּרָכָיו, וְחָסִיד בְּכׇל־מַעֲשָׂיו."
  let LBL19 = "צ"
  let EN19 = "The One is just in all those ways, and faithful in all those deeds."

  let TR20 = "Karov Adonai l’chol kor’av, l’chol asher yikra’uhu ve’emet."
  let HE20 = "קָרוֹב יְיָ לְכׇל־קֹרְאָיו, לְכֹל אֲשֶׁר יִקְרָאֻהוּ בֶאֱמֶת."
  let LBL20 = "ק"
  let EN20 = "The One is near to all who call — to all who call out in truth."

  let TR21 = "R’tzon y’re’av ya’ase, v’et shav’atam yishma v’yoshi’em."
  let HE21 = "רְצוֹן־יְרֵאָיו יַעֲשֶׂה, וְאֶת־שַׁוְעָתָם יִשְׁמַע וְיוֹשִׁיעֵם."
  let LBL21 = "ר"
  let EN21 = "The One fulfills the longing of those who are in awe, hears their cry, and saves them."

  let TR22 = "Shomer Adonai et kol ohavav, v’et kol har’sha’im yashmid."
  let HE22 = "שׁוֹמֵר יְיָ אֶת־כׇּל־אֹהֲבָיו, וְאֵת כׇּל־הָרְשָׁעִים יַשְׁמִיד."
  let LBL22 = "ש"
  let EN22 = "The One watches over all who love, but all the wicked will be destroyed."

  let TR23 = "T’hilat Adonai y’daber pi, vivarech kol basar shem kodsho l’olam va’ed."
  let HE23 = "תְּהִלַּת יְיָ יְדַבֶּר־פִּי, וִיבָרֵךְ כׇּל־בָּשָׂר שֵׁם קׇדְשׁוֹ לְעוֹלָם וָעֶד."
  let LBL23 = "ת"
  let EN23 = "My mouth will speak the praise of the One; let all flesh bless that holy name, forever and ever."

  let TR24 = "Va’anachnu n’varech Yah, me’ata v’ad olam, hal’lu-Yah."
  let HE24 = "וַאֲנַחְנוּ נְבָרֵךְ יָהּ מֵעַתָּה וְעַד־עוֹלָם, הַלְלוּ־יָהּ."
  let EN24A = "And we will bless Yah, from now and forever."
  let EN24B = "Halleluyah."
  let EN24 = EN24A + " " + EN24B
  let NOTE22 = [The psalm's one severe line. Heard in the flow of the acrostic — just after "the One is near to all who call" and "opens a hand and satisfies every living thing" — the destruction reads less as a decree than as the shadow-side of that mercy: a life given wholly to cruelty finally unmakes itself. The tradition has long preferred to hear the verse this way, love and justice as two faces of one attentiveness rather than as opposites.]
  let NOTE24 = if amos-virgin { [Psalm 145 is an acrostic — one line for each letter of the aleph-bet — but it skips the letter _nun_. The Talmud noticed, and taught that _nun_ was left out because it opens the hardest line in Amos — _naflah_, "fallen is the virgin of Israel, never to rise again" — yet the very next line rescues it: "the One holds up all who fall," _hanof’lim_ (Berakhot 4b). The alphabet breaks so that no one is left down.] } else { [Psalm 145 is an acrostic — one line for each letter of the aleph-bet — but it skips the letter _nun_. The Talmud noticed, and taught that _nun_ was left out because it opens the hardest line in Amos — _naflah_, "fallen is Israel, never to rise again" — yet the very next line rescues it: "the One holds up all who fall," _hanof’lim_ (Berakhot 4b). The alphabet breaks so that no one is left down.] }
  startprayer(title, "אַשְׁרֵי", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }

  if not flow {
    if k("1") { stanza(TR1, HE1, sung: "1" in sung, ritual: open-ritual) }
    if k("2") { stanza(TR2, HE2, sung: "2" in sung) }

    // Hebrew opening; folio-of() reads <ss-xref> before <ss-unit>.
    if not compact { xref-anchor(id) }
    if not compact and k("1") { if opening-note == none { eng(translates: 1, EN1) } else { engn(translates: 1, EN1, opening-note) } }
    if not compact and k("2") { eng(translates: 2, EN2) }

    if k("3") { stanza(TR3S, HE3S) }
    if k("3") { stanza(TR3, HE3, acro: LBL3) }
    if k("4") { stanza(TR4, HE4, acro: LBL4) }
    if k("5") { stanza(TR5, HE5, acro: LBL5) }
    if k("6") { stanza(TR6, HE6, acro: LBL6) }
    if k("7") { stanza(TR7, HE7, acro: LBL7) }
    if k("8") { stanza(TR8, HE8, acro: LBL8) }
    if k("9") { stanza(TR9, HE9, acro: LBL9) }
    if k("10") { stanza(TR10, HE10, acro: LBL10) }
    if k("11") { stanza(TR11, HE11, acro: LBL11) }
    if k("12") { stanza(TR12, HE12, acro: LBL12) }
    if k("13") { stanza(TR13, HE13, acro: LBL13) }
    if k("14") { stanza(TR14, HE14, acro: LBL14) }
    if k("15") { stanza(TR15, HE15, acro: LBL15) }
    if k("16") { stanza(TR16, HE16, acro: LBL16) }
    if k("17") { stanza(TR17, HE17, acro: LBL17) }
    if k("18") { stanza(TR18, HE18, acro: LBL18) }
    if k("19") { stanza(TR19, HE19, acro: LBL19) }
    if k("20") { stanza(TR20, HE20, acro: LBL20) }
    if k("21") { stanza(TR21, HE21, acro: LBL21) }
    if k("22") { stanza(TR22, HE22, acro: LBL22) }
    if k("23") { stanza(TR23, HE23, acro: LBL23) }

    if k("24") { seal(TR24, HE24) }
    if not compact and k("3") { context eng(translates: (3, 4), EN3S + " " + EN3A + nm() + EN3B) }
    if not compact and k("4") { context eng(translates: 5, EN4A + nm() + EN4B) }
    if not compact and k("5") { eng(translates: 6, EN5) }
    if not compact and k("6") { eng(translates: 7, EN6) }
    if not compact and k("7") { eng(translates: 8, EN7) }
    if not compact and k("8") { eng(translates: 9, EN8) }
    if not compact and k("9") { eng(translates: 10, EN9) }
    if not compact and k("10") { eng(translates: 11, EN10) }
    if not compact and k("11") { eng(translates: 12, EN11) }
    if not compact and k("12") { eng(translates: 13, EN12) }
    if not compact and k("13") { eng(translates: 14, EN13) }
    if not compact and k("14") { eng(translates: 15, EN14) }
    if not compact and k("15") { eng(translates: 16, EN15) }
    if not compact and k("16") { eng(translates: 17, EN16) }
    if not compact and k("17") { eng(translates: 18, EN17) }
    if not compact and k("18") { eng(translates: 19, EN18) }
    if not compact and k("19") { eng(translates: 20, EN19) }
    if not compact and k("20") { eng(translates: 21, EN20) }
    if not compact and k("21") { eng(translates: 22, EN21) }
    if not compact and k("22") { engn(translates: 23, EN22, NOTE22) }
    if not compact and k("23") { eng(translates: 24, EN23) }
    if not compact and k("24") { engn(translates: 25, EN24, NOTE24) }
  } else {
    // ---- flow rendering: each verse a compact Hebrew/translit PAIR, no per-verse
    // English paragraph. Feed integrity (constraint 3): `vs`/`sl` emit the SAME dict
    // shape #stanza/#sealn would have emitted for that verse (type + tr/he/label/gold/
    // sung, or the chatimah shape for the seal); `grp` emits one #eng-style
    // (type:"english", en:…) mark per CONSOLIDATED paragraph — fewer, larger english
    // feed entries than the per-verse default path (reported, not hidden).

    // 2 column layout we use to so much success elsewhere? Have a handful of verses, then
    // some translation" — so flow mode now BATCHES verses into the standard two-column
    // stanza() (translit left | Hebrew right, the book's own idiom, feed-marks emitted by
    // the helper itself), one stanza per acrostic seam, followed by that seam's
    // consolidated English. The per-verse acrostic-letter eyebrows do not survive the
    // batching (the aleph-bet note at the seal still teaches the acrostic). — WAVE-MIN.

    // line, but not have a paragraph break, And maybe gold or bold or both the first
    // letter in hebrew to make it clear that it's an acrostic" — each batch is ONE
    // block: a per-verse grid row (translit left | Hebrew right, the stanza() metrics),

    // cluster (letter + its nikud) is set GOLDD bold. Feed-mark carries the space-joined
    // STRINGS (extractor-safe, same shape stanza() emits; Hebrew codepoints unchanged).
    let vsg(parts, sung-any: false, acrostic: false) = {
      let inc = parts.filter((q) => k(q.key))
      if inc.len() > 0 {
        feed-mark((type:"stanza", tr: inc.map((q) => q.tr).join(" "), he: inc.map((q) => q.he).join(" "), label: none, gold: false, sung: sung-any))

        // batch stranded half a page (G-4). Each row's cells still hold their verse whole.
        block(breakable:true, {
          grid(columns:if LPMODE {1} else {(1fr,1.05fr)}, column-gutter:18pt, row-gutter:if LPMODE {14pt} else {9pt}, align:if LPMODE {right+top} else {(left+top,right+top)},
            ..inc.map((q) => (
              [#set par(leading:if LPMODE {LPLEAD-EN} else {0.8em}); #text(size:if LPMODE {TRSIZE} else {11pt}, style:TRSTYLE, fill:if LPMODE {TRINK} else {rgb("#4a4a52")})[#q.tr]],
              {

                // line the gold, not just the first letter. And do it in the transliteration,
                // too" — acrostic verses gild their entire first word, both columns.

                // acrostic letter in the Latin column carries what the gold used to.
                let w = if sung-any { 500 } else { "regular" }
                let m = if acrostic and q.at("noacro", default:false) == false {
                  q.he.match(regex("^[\u{05D0}-\u{05EA}][\u{0591}-\u{05C7}]*"))
                } else { none }
                if m == none { hb(q.he, weight: w) } else {
                  hb([#text(weight: 600)[#q.he.slice(0, m.end)]#q.he.slice(m.end)], weight: w)
                }
              },
            )).flatten())
        }); v(3pt)
      }
    }
    let grp(parts, translates: none) = {
      let inc = parts.filter((p) => k(p.key))
      if inc.len() > 0 {
        let flat = inc.map((p) => p.text).join(" ")
        feed-mark(_engmark((type:"english", en:flat), translates))
        v(1pt)

        // emitted by grp() is atomic. The OUTLIVES defect (a paragraph splitting across a
        // leaf turn and stranding one word at a page foot) cannot recur in this helper.
        // +25 chars of source, 0 chars of text. ⚑ ONE EDIT, CITED TWICE: Wave D's package
        // also names this wrap — it is already here; do not apply it a second time.
        block(breakable: false, text(size:if LPMODE {ENGSIZE} else {10.5pt}, fill:if LPMODE {ENGINK} else {rgb("#2e2c26")},
          inc.map((p) => if p.at("note", default: none) != none { [#(p.text)#footnote(p.note)] } else { [#(p.text)] }).join([ ])))
        v(4pt)
      }
    }

    // Seam 0 — the two borrowed "happy" framing verses (Ps 84:5 + Ps 144:15), before
    // the acrostic proper begins.
    vsg(((key:"1", tr:TR1, he:HE1),(key:"2", tr:TR2, he:HE2)), sung-any: "1" in sung or "2" in sung)
    if not compact {
      grp(translates: 1, (
        (key: "1", text: EN1, note: opening-note),
        (key: "2", text: EN2, note: none),
      ))
    }

    // Seam 1 — aleph through vav (6 verses): God's greatness, told generation to
    // generation.
    vsg(((key:"3", tr:TR3S, he:HE3S, noacro:true),(key:"3", tr:TR3, he:HE3),(key:"4", tr:TR4, he:HE4),(key:"5", tr:TR5, he:HE5),(key:"6", tr:TR6, he:HE6),(key:"7", tr:TR7, he:HE7),(key:"8", tr:TR8, he:HE8)), acrostic: true)
    if not compact {
      context {
        let n = nm()
        grp(translates: 2, (
          (key: "3", text: EN3S + " " + EN3A + n + EN3B, note: none),
          (key: "4", text: EN4A + n + EN4B, note: none),
          (key: "5", text: EN5, note: none),
          (key: "6", text: EN6, note: none),
          (key: "7", text: EN7, note: none),
          (key: "8", text: EN8, note: none),
        ))
      }
    }


    // verse group ended a page and its English group began the next one, stranding
    // 348 characters of translation past the leaf turn. `keeptail` is book.typ's own
    // keep-together primitive (`block(breakable:false, …)`); not one character of
    // text changes, and MEASURED at this tree the bind costs NOTHING — machzor 206pp
    // EVEN, evening 75, morning 151, all unmoved. `keeptail({…})` and not
    // `#keeptail[…]` because this region is code, not markup.
keeptail({
    // Seam 2 — zayin through kaf (5 verses): compassion, goodness, gratitude.
    vsg(((key:"9", tr:TR9, he:HE9),(key:"10", tr:TR10, he:HE10),(key:"11", tr:TR11, he:HE11),(key:"12", tr:TR12, he:HE12),(key:"13", tr:TR13, he:HE13)), acrostic: true)
    if not compact {
      grp(translates: 3, (
        (key: "9", text: EN9, note: none),
        (key: "10", text: EN10, note: none),
        (key: "11", text: EN11, note: none),
        (key: "12", text: EN12, note: none),
        (key: "13", text: EN13, note: none),
      ))
    }
})

    // Seam 3 — lamed through tzadi (6 verses): the reign proclaimed, the fallen lifted,
    // every living thing fed.
    vsg(((key:"14", tr:TR14, he:HE14),(key:"15", tr:TR15, he:HE15),(key:"16", tr:TR16, he:HE16),(key:"17", tr:TR17, he:HE17),(key:"18", tr:TR18, he:HE18),(key:"19", tr:TR19, he:HE19)), acrostic: true)
    if not compact {
      grp(translates: 4, (
        (key: "14", text: EN14, note: none),
        (key: "15", text: EN15, note: none),
        (key: "16", text: EN16, note: none),
        (key: "17", text: EN17, note: none),
        (key: "18", text: EN18, note: none),
        (key: "19", text: EN19, note: none),
      ))
    }


    // verse group ended a page and its English group began the next one, stranding
    // 348 and 320 characters of translation past the leaf turn. `keeptail` is book.typ's own
    // keep-together primitive (`block(breakable:false, …)`); not one character of
    // text changes, and MEASURED at this tree the bind costs NOTHING — machzor 206pp
    // EVEN, evening 75, morning 151, all unmoved. `keeptail({…})` and not
    // `#keeptail[…]` because this region is code, not markup.
keeptail({
    // Seam 4 — qof through tav (4 verses): nearness, justice, the mouth's own praise.
    vsg(((key:"20", tr:TR20, he:HE20),(key:"21", tr:TR21, he:HE21),(key:"22", tr:TR22, he:HE22),(key:"23", tr:TR23, he:HE23)), acrostic: true)  // QS4 CLOSED by RH-1B-1: Ps 149 vv.6-9 print WHOLE, unsoftened.
    if not compact {
      grp(translates: 5, (
        (key: "20", text: EN20, note: none),
        (key: "21", text: EN21, note: none),
        (key: "22", text: EN22, note: NOTE22),
        (key: "23", text: EN23, note: none),
      ))
    }
})

    // Seam 5 — the seal (Ps 115:18), its own short group, as the default path also
    // keeps it separate (engn at k24).

    // be golded, too" — the flow path renders the seal as a gold verse row (feed chatimah
    // shape, gold:true). The default path (line above, ~420) keeps sealn() untouched.

    // a bold-and-gold seal would be the only gold on the page and would read as a
    // convergence line, which this verse is not. It takes the plain seal — the same
    // sealn() the default non-flow path has always used, so both paths now agree.
    if k("24") { seal(TR24, HE24) }
    if not compact {
      grp(translates: 6, if seal-note2 == none {
        ((key: "24", text: EN24, note: NOTE24),)
      } else {
        ((key: "24", text: EN24A, note: NOTE24), (key: "24", text: EN24B, note: seal-note2))
      })
    }
  }
}
#ashrei()

#let psalm-146(
  sec: "P’sukei D’zimra",
  id: "psukei.psalm-146@shabbat-shacharit",
  title: "Psalm 146 · Hal'li Nafshi",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "הַלְלִי נַפְשִׁי", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  if k("1") { stanza("Hal’lu-Yah. Hal’li nafshi et Adonai.",
    "הַלְלוּ־יָהּ הַלְלִי נַפְשִׁי אֶת־יְיָ.") }
  if k("2") { stanza("Ahal’la Adonai b’chayai, azam’ra lelohai b’odi.",
    "אֲהַלְלָה יְיָ בְּחַיָּי, אֲזַמְּרָה לֵאלֹהַי בְּעוֹדִי.") }
  if k("3") { stanza("Al tivt’chu vindivim, b’ven adam she’ein lo t’shua.",
    "אַל־תִּבְטְחוּ בִנְדִיבִים, בְּבֶן־אָדָם שֶׁאֵין לוֹ תְשׁוּעָה.") }
  if k("4") { stanza("Tetze rucho yashuv l’admato, bayom hahu avdu eshtonotav.",
    "תֵּצֵא רוּחוֹ יָשֻׁב לְאַדְמָתוֹ, בַּיּוֹם הַהוּא אָבְדוּ עֶשְׁתֹּנֹתָיו.") }
  if k("5") { stanza("Ashrei she’El Ya’akov b’ezro, sivro al Adonai Elohav.",
    "אַשְׁרֵי שֶׁאֵל יַעֲקֹב בְּעֶזְרוֹ, שִׂבְרוֹ עַל־יְיָ אֱלֹהָיו.") }
  if k("6") { stanza("Oseh shamayim va’aretz, et hayam v’et kol asher bam, hashomer emet l’olam.",
    "עֹשֶׂה שָׁמַיִם וָאָרֶץ אֶת־הַיָּם וְאֶת־כׇּל־אֲשֶׁר־בָּם, הַשֹּׁמֵר אֱמֶת לְעוֹלָם.") }
  if k("7") { stanza("Oseh mishpat la’ashukim, noten lechem lar’evim, Adonai matir asurim.",
    "עֹשֶׂה מִשְׁפָּט לָעֲשׁוּקִים נֹתֵן לֶחֶם לָרְעֵבִים, יְיָ מַתִּיר אֲסוּרִים.") }
  if k("8") { stanza("Adonai pokeach ivrim, Adonai zokef k’fufim, Adonai ohev tzadikim.",
    "יְיָ פֹּקֵחַ עִוְרִים יְיָ זֹקֵף כְּפוּפִים, יְיָ אֹהֵב צַדִּיקִים.") }
  if k("9") { stanza("Adonai shomer et gerim, yatom v’almana y’oded, v’derech r’sha’im y’avet.",
    "יְיָ שֹׁמֵר אֶת־גֵּרִים יָתוֹם וְאַלְמָנָה יְעוֹדֵד, וְדֶרֶךְ רְשָׁעִים יְעַוֵּת.") }
  if k("10") { sealn("Yimloch Adonai l’olam, Elohayich Tziyon l’dor vador, hal’lu-Yah.",
    "יִמְלֹךְ יְיָ לְעוֹלָם אֱלֹהַיִךְ צִיּוֹן לְדֹר וָדֹר הַלְלוּ־יָהּ.") }
  if not compact and k("1") { eng(translates: 1, "Halleluyah. Praise the One, my soul!") }
  if not compact and k("2") { eng(translates: 2, "I will praise the One all my life, sing to my God as long as I am.") }
  if not compact and k("3") { eng(translates: 3, "Put no trust in the powerful, in mortals who hold no rescue.") }
  if not compact and k("4") { eng(translates: 4, "Their breath departs, they return to the dust; on that day their every plan is lost.") }
  if not compact and k("5") { eng(translates: 5, "Happy are those whose help is the God of Jacob, whose hope rests on the One, their God —") }
  if not compact and k("6") { eng(translates: 6, "Maker of heaven and earth, the sea and all that fills it, who keeps faith forever;") }
  if not compact and k("7") { eng(translates: 7, "who brings justice to the oppressed, gives bread to the hungry. The One sets prisoners free.") }
  if not compact and k("8") { eng(translates: 8, "The One opens the eyes of the blind; the One lifts those bent low; the One loves the just.") }
  if not compact and k("9") { eng(translates: 9, "The One guards the stranger, gives heart to the orphan and the widow — but turns the way of the wicked aside.") }
  if not compact and k("10") { engn(translates: 10, "The Eternal will reign forever, your God, O Zion, from generation to generation. Halleluyah.",
    [The five psalms that close the book of Psalms (146–150) each open and close with _Halleluyah_. This first one refuses to look up to princes for rescue and looks instead to the God whose whole resume here is justice: feeding, freeing, lifting, guarding the stranger, the orphan, the widow.]) }
}
#psalm-146()

#let psalm-147(
  sec: "P’sukei D’zimra",
  id: "psukei.psalm-147@shabbat-shacharit",
  title: "Psalm 147 · Hal'lu ki Tov",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "הַלְלוּ כִּי טוֹב", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  if k("1") { stanza("Hal’lu-Yah, ki tov zam’ra Eloheinu, ki na’im nava t’hila.",
    "הַלְלוּ־יָהּ כִּי־טוֹב זַמְּרָה אֱלֹהֵינוּ, כִּי־נָעִים נָאוָה תְהִלָּה.") }
  if k("2") { stanza("Boneh Y’rushalayim Adonai, nidchei Yisra’el y’chanes.",
    "בּוֹנֵה יְרוּשָׁלַ͏ִם יְיָ, נִדְחֵי יִשְׂרָאֵל יְכַנֵּס.") }
  if k("3") { stanza("Harofeh lishvurei lev, umchabesh l’atz’votam.",
    "הָרֹפֵא לִשְׁבוּרֵי לֵב, וּמְחַבֵּשׁ לְעַצְּבוֹתָם.") }
  if k("4") { stanza("Moneh mispar lakochavim, l’chulam shemot yikra.",
    "מוֹנֶה מִסְפָּר לַכּוֹכָבִים, לְכֻלָּם שֵׁמוֹת יִקְרָא.") }
  if k("5") { stanza("Gadol Adoneinu v’rav koach, litvunato ein mispar.",
    "גָּדוֹל אֲדוֹנֵינוּ וְרַב־כֹּחַ, לִתְבוּנָתוֹ אֵין מִסְפָּר.") }
  if k("6") { stanza("M’oded anavim Adonai, mashpil r’sha’im adei aretz.",
    "מְעוֹדֵד עֲנָוִים יְיָ, מַשְׁפִּיל רְשָׁעִים עֲדֵי־אָרֶץ.") }
  if k("7") { stanza("Enu la’Adonai b’toda, zam’ru leloheinu v’chinor.",
    "עֱנוּ לַיְיָ בְּתוֹדָה, זַמְּרוּ לֵאלֹהֵינוּ בְכִנּוֹר.") }
  if k("8") { stanza("Ham’chaseh shamayim b’avim, hamechin la’aretz matar, hamatzmiach harim chatzir.",
    "הַמְכַסֶּה שָׁמַיִם בְּעָבִים הַמֵּכִין לָאָרֶץ מָטָר, הַמַּצְמִיחַ הָרִים חָצִיר.") }
  if k("9") { stanza("Noten livhema lachmah, livnei orev asher yikra’u.",
    "נוֹתֵן לִבְהֵמָה לַחְמָהּ, לִבְנֵי עֹרֵב אֲשֶׁר יִקְרָאוּ.") }
  if k("10") { stanza("Lo vigvurat hasus yechpatz, lo vishokei ha’ish yirtzeh.",
    "לֹא בִגְבוּרַת הַסּוּס יֶחְפָּץ, לֹא־בְשׁוֹקֵי הָאִישׁ יִרְצֶה.") }
  if k("11") { stanza("Rotzeh Adonai et y’re’av, et ham’yachalim l’chasdo.",
    "רוֹצֶה יְיָ אֶת־יְרֵאָיו, אֶת־הַמְיַחֲלִים לְחַסְדּוֹ.") }
  if k("12") { stanza("Shab’chi Y’rushalayim et Adonai, hal’li Elohayich Tziyon.",
    "שַׁבְּחִי יְרוּשָׁלַ͏ִם אֶת־יְיָ, הַלְלִי אֱלֹהַיִךְ צִיּוֹן.") }
  if k("13") { stanza("Ki chizak b’richei sh’arayich, berach banayich b’kirbech.",
    "כִּי־חִזַּק בְּרִיחֵי שְׁעָרָיִךְ, בֵּרַךְ בָּנַיִךְ בְּקִרְבֵּךְ.") }
  if k("14") { stanza("Hasam g’vulech shalom, chelev chitim yasbi’ech.",
    "הַשָּׂם־גְּבוּלֵךְ שָׁלוֹם, חֵלֶב חִטִּים יַשְׂבִּיעֵךְ.") }
  if k("15") { stanza("Hasho’leach imrato aretz, ad m’hera yarutz d’varo.",
    "הַשֹּׁלֵחַ אִמְרָתוֹ אָרֶץ, עַד־מְהֵרָה יָרוּץ דְּבָרוֹ.") }
  if k("16") { stanza("Hanoten sheleg katzamer, k’for ka’efer y’fazer.",
    "הַנֹּתֵן שֶׁלֶג כַּצָּמֶר, כְּפוֹר כָּאֵפֶר יְפַזֵּר.") }
  if k("17") { stanza("Mashlich karcho ch’fitim, lifnei karato mi ya’amod.",
    "מַשְׁלִיךְ קַרְחוֹ כְפִתִּים, לִפְנֵי קָרָתוֹ מִי יַעֲמֹד.") }
  if k("18") { stanza("Yishlach d’varo v’yamsem, yashev rucho yiz’lu mayim.",
    "יִשְׁלַח דְּבָרוֹ וְיַמְסֵם, יַשֵּׁב רוּחוֹ יִזְּלוּ־מָיִם.") }
  if k("19") { stanza("Magid d’varav l’Ya’akov, chukav umishpatav l’Yisra’el.",
    "מַגִּיד דְּבָרָו לְיַעֲקֹב, חֻקָּיו וּמִשְׁפָּטָיו לְיִשְׂרָאֵל.") }
  if k("20") { sealn("Lo asa chen l’chol goy, umishpatim bal y’da’um, hal’lu-Yah.",
    "לֹא־עָשָׂה כֵן לְכׇל־גּוֹי וּמִשְׁפָּטִים בַּל־יְדָעוּם הַלְלוּ־יָהּ.") }
  if not compact and k("1") { eng(translates: 1, "Halleluyah — how good it is to sing to our God, how pleasant, how fitting the praise.") }
  if not compact and k("2") { eng(translates: 2, "The One rebuilds Yerushalayim, gathers in the scattered of Israel.") }
  if not compact and k("3") { eng(translates: 3, "The One heals the broken-hearted, and binds up their wounds.") }
  if not compact and k("4") { eng(translates: 4, "The One counts the number of the stars, and calls each one by name.") }
  if not compact and k("5") { eng(translates: 5, "Great is the One, vast in power; that understanding is beyond all measure.") }
  if not compact and k("6") { eng(translates: 6, "The One lifts up the lowly, and brings the wicked down to the ground.") }
  if not compact and k("7") { eng(translates: 7, "Sing to the One with thanks, make music to our God on the lyre —") }
  if not compact and k("8") { eng(translates: 8, "who wraps the sky in clouds, readies rain for the earth, makes the hills grow green with grass;") }
  if not compact and k("9") { eng(translates: 9, "who gives the animals their food, and to the young ravens what they cry for.") }
  if not compact and k("10") { eng(translates: 10, "Not in the strength of the horse does the One delight, nor take pleasure in the runner’s legs;") }
  if not compact and k("11") { eng(translates: 11, "the One takes pleasure in those who stand in awe, who wait for that faithful love.") }
  if not compact and k("12") { eng(translates: 12, "Praise the One, O Yerushalayim; sing to your God, O Zion.") }
  if not compact and k("13") { eng(translates: 13, "For the One has strengthened the bars of your gates, and blessed your children within you;") }
  if not compact and k("14") { eng(translates: 14, "who sets your borders at peace, and fills you with the finest wheat.") }
  if not compact and k("15") { eng(translates: 15, "The One sends a word to the earth; that command runs swiftly.") }
  if not compact and k("16") { eng(translates: 16, "The One spreads snow like wool, scatters frost like ashes,") }
  if not compact and k("17") { eng(translates: 17, "flings down hail like crumbs — before that cold, who can stand?") }
  if not compact and k("18") { eng(translates: 18, "The One sends a word and melts them, lets the wind blow, and the waters flow.") }
  if not compact and k("19") { eng(translates: 19, "The One tells these words to Jacob, the statutes and the laws to Israel.") }
  if not compact and k("20") { engn(translates: 20, "The One did not do so for any other nation; they do not know these laws. Halleluyah.",
    [In one movement this psalm counts the uncountable stars and names each one, then turns to bind up a single broken heart — as if to say the God of the galaxies is no less the God of your particular wound.]) }
}
#psalm-147()

#let psalm-148(
  sec: "P’sukei D’zimra",
  id: "psukei.psalm-148@shabbat-shacharit",
  title: "Psalm 148",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "הַלְלוּ מִן הַשָּׁמַיִם", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  if k("1") { stanza("Hal’lu-Yah. Hal’lu et Adonai min hashamayim, hal’luhu bam’romim.",
    "הַלְלוּ־יָהּ הַלְלוּ אֶת־יְיָ מִן־הַשָּׁמַיִם, הַלְלוּהוּ בַּמְּרוֹמִים.") }
  if k("2") { stanza("Hal’luhu chol mal’achav, hal’luhu kol tz’va’av.",
    "הַלְלוּהוּ כׇל־מַלְאָכָיו, הַלְלוּהוּ כׇּל־צְבָאָו.") }
  if k("3") { stanza("Hal’luhu shemesh v’yareach, hal’luhu kol koch’vei or.",
    "הַלְלוּהוּ שֶׁמֶשׁ וְיָרֵחַ, הַלְלוּהוּ כׇּל־כּוֹכְבֵי אוֹר.") }
  if k("4") { stanza("Hal’luhu sh’mei hashamayim, v’hamayim asher me’al hashamayim.",
    "הַלְלוּהוּ שְׁמֵי הַשָּׁמָיִם, וְהַמַּיִם אֲשֶׁר מֵעַל הַשָּׁמָיִם.") }
  if k("5") { stanza("Y’hal’lu et shem Adonai, ki hu tziva v’nivra’u.",
    "יְהַלְלוּ אֶת־שֵׁם יְיָ, כִּי הוּא צִוָּה וְנִבְרָאוּ.") }
  if k("6") { stanza("Vaya’amidem la’ad l’olam, chok natan v’lo ya’avor.",
    "וַיַּעֲמִידֵם לָעַד לְעוֹלָם, חׇק־נָתַן וְלֹא יַעֲבוֹר.") }
  if k("7") { stanza("Hal’lu et Adonai min ha’aretz, taninim v’chol t’homot.",
    "הַלְלוּ אֶת־יְיָ מִן־הָאָרֶץ, תַּנִּינִים וְכׇל־תְּהֹמוֹת.") }
  if k("8") { stanza("Esh uvarad sheleg v’kitor, ruach s’ara osa d’varo.",
    "אֵשׁ וּבָרָד שֶׁלֶג וְקִיטוֹר, רוּחַ סְעָרָה עֹשָׂה דְבָרוֹ.") }
  if k("9") { stanza("Heharim v’chol g’va’ot, etz p’ri v’chol arazim.",
    "הֶהָרִים וְכׇל־גְּבָעוֹת, עֵץ פְּרִי וְכׇל־אֲרָזִים.") }
  if k("10") { stanza("Hachaya v’chol b’hema, remes v’tzipor kanaf.",
    "הַחַיָּה וְכׇל־בְּהֵמָה, רֶמֶשׂ וְצִפּוֹר כָּנָף.") }
  if k("11") { stanza("Malchei eretz v’chol l’umim, sarim v’chol shof’tei aretz.",
    "מַלְכֵי־אֶרֶץ וְכׇל־לְאֻמִּים, שָׂרִים וְכׇל־שֹׁפְטֵי אָרֶץ.") }
  if k("12") { stanza("Bachurim v’gam b’tulot, z’kenim im n’arim.",
    "בַּחוּרִים וְגַם־בְּתוּלוֹת, זְקֵנִים עִם־נְעָרִים.") }
  if k("13") { stanza("Y’hal’lu et shem Adonai, ki nisgav sh’mo l’vado, hodo al eretz v’shamayim.",
    "יְהַלְלוּ אֶת־שֵׁם יְיָ כִּי־נִשְׂגָּב שְׁמוֹ לְבַדּוֹ, הוֹדוֹ עַל־אֶרֶץ וְשָׁמָיִם.") }
  if k("14") { sealn("Vayarem keren l’amo, t’hila l’chol chasidav, livnei Yisra’el am k’rovo, hal’lu-Yah.",
    "וַיָּרֶם קֶרֶן לְעַמּוֹ תְּהִלָּה לְכׇל־חֲסִידָיו לִבְנֵי יִשְׂרָאֵל עַם קְרֹבוֹ הַלְלוּ־יָהּ.") }
  if not compact and k("1") { eng(translates: 1, "Halleluyah. Praise the One from the heavens; praise the One in the heights.") }
  if not compact and k("2") { eng(translates: 2, "Praise, all you angels; praise, all you hosts.") }
  if not compact and k("3") { eng(translates: 3, "Praise, sun and moon; praise, all you stars of light.") }
  if not compact and k("4") { eng(translates: 4, "Praise, highest heavens, and you waters above the heavens.") }
  if not compact and k("5") { eng(translates: 5, "Let them praise the name of the One, who commanded, and they were created;") }
  if not compact and k("6") { eng(translates: 6, "who set them firm forever and ever, gave a law that will not pass away.") }
  if not compact and k("7") { eng(translates: 7, "Praise the One from the earth, you sea-monsters and all the depths,") }
  if not compact and k("8") { eng(translates: 8, "fire and hail, snow and mist, storm-wind that does that bidding,") }
  if not compact and k("9") { eng(translates: 9, "the mountains and all hills, fruit trees and all cedars,") }
  if not compact and k("10") { eng(translates: 10, "wild things and all the tame, creeping creatures and winged birds,") }
  if not compact and k("11") { eng(translates: 11, "kings of the earth and all peoples, princes and all judges of the earth,") }
  if not compact and k("12") { eng(translates: 12, "young men and young women alike, the old and the young together.") }
  if not compact and k("13") { eng(translates: 13, "Let them praise the name of the One, for that name alone is exalted; its splendor is over earth and heaven.") }
  if not compact and k("14") { engn(translates: 14, "The One has raised up strength for this people — praise for all the faithful, for the children of Israel, the people drawn near. Halleluyah.",
    [Every layer of creation gets exactly one line here — sun and moon, sea-monsters and cedars, kings and young women, old and young alike — so that praise becomes the one thing that everything that exists has in common.]) }
}
#psalm-148()

#let psalm-149(
  sec: "P’sukei D’zimra",
  id: "psukei.psalm-149@shabbat-shacharit",
  title: "Psalm 149",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "שִׁירוּ שִׁיר חָדָשׁ", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  if k("1") { stanza("Hal’lu-Yah. Shiru la’Adonai shir chadash, t’hilato bikhal chasidim.",
    "הַלְלוּ־יָהּ שִׁירוּ לַיְיָ שִׁיר חָדָשׁ, תְּהִלָּתוֹ בִּקְהַל חֲסִידִים.") }
  if k("2") { stanza("Yismach Yisra’el b’osav, b’nei Tziyon yagilu v’malkam.",
    "יִשְׂמַח יִשְׂרָאֵל בְּעֹשָׂיו, בְּנֵי־צִיּוֹן יָגִילוּ בְמַלְכָּם.") }
  if k("3") { stanza("Y’hal’lu sh’mo v’machol, b’tof v’chinor y’zam’ru lo.",
    "יְהַלְלוּ שְׁמוֹ בְמָחוֹל, בְּתֹף וְכִנּוֹר יְזַמְּרוּ־לוֹ.") }
  if k("4") { stanza("Ki rotzeh Adonai b’amo, y’fa’er anavim bishu’a.",
    "כִּי־רוֹצֶה יְיָ בְּעַמּוֹ, יְפָאֵר עֲנָוִים בִּישׁוּעָה.") }
  if k("5") { stanza("Ya’l’zu chasidim b’chavod, y’ran’nu al mishk’votam.",
    "יַעְלְזוּ חֲסִידִים בְּכָבוֹד, יְרַנְּנוּ עַל־מִשְׁכְּבוֹתָם.") }
  if k("6") { stanza("Rom’mot El bigronam, v’cherev pifiyot b’yadam.",
    "רוֹמְמוֹת אֵל בִּגְרוֹנָם, וְחֶרֶב פִּיפִיּוֹת בְּיָדָם.") }
  if k("7") { stanza("La’asot n’kama bagoyim, tochechot bal’umim.",
    "לַעֲשׂוֹת נְקָמָה בַּגּוֹיִם, תּוֹכֵחוֹת בַּלְאֻמִּים.") }
  if k("8") { stanza("Le’esor malcheihem b’zikim, v’nichb’deihem b’chavlei varzel.",
    "לֶאְסֹר מַלְכֵיהֶם בְּזִקִּים, וְנִכְבְּדֵיהֶם בְּכַבְלֵי בַרְזֶל.") }
  if k("9") { sealn("La’asot bahem mishpat katuv, hadar hu l’chol chasidav, hal’lu-Yah.",
    "לַעֲשׂוֹת בָּהֶם מִשְׁפָּט כָּתוּב הָדָר הוּא לְכׇל־חֲסִידָיו הַלְלוּ־יָהּ.") }
  if not compact and k("1") { eng(translates: 1, "Halleluyah. Sing to the One a new song, praise in the gathering of the faithful.") }
  if not compact and k("2") { eng(translates: 2, "Let Israel rejoice in its Maker, the children of Zion delight in their Sovereign.") }
  if not compact and k("3") { eng(translates: 3, "Let them praise that name with dancing, make music with hand-drum and lyre.") }
  if not compact and k("4") { eng(translates: 4, "For the One delights in this people, and crowns the humble with rescue.") }
  if not compact and k("5") { eng(translates: 5, "Let the faithful exult in glory, and sing for joy upon their couches,") }
  if not compact and k("6") { eng(translates: 6, "praise of God in their throats and a two-edged sword in their hand —") }
  if not compact and k("7") { eng(translates: 7, "to bring retribution on the nations, punishment on the peoples,") }
  if not compact and k("8") { eng(translates: 8, "to bind their kings with fetters, their nobles with chains of iron,") }
  if not compact and k("9") { engn(translates: 9, "…to carry out the judgment written against them — this is the glory of all the faithful. Halleluyah.",
    [This psalm begins in dance and ends with a two-edged sword. Interpreters have read the swords as metaphor — the honest struggle for justice — and others have flinched at the literal call to bind kings and judge nations. We print it whole.]) }
}
#psalm-149()

#let psalm-150(
  sec: "P’sukei D’zimra",
  id: "psukei.psalm-150@shabbat-shacharit",
  title: "Psalm 150 · Kol HaN'shamah",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
  sung: (),  // Wave B: keys whose line carries the Sung mark (core only; default = shipped bytes)
  // The ritual() helper this note once named WAS DELETED with the margin channel

  open-ritual: none,


  // the verse it renders, instead of six Hebrew stanzas followed by a wall of six English

  // translation -- that's crazy"). Every English string and the seal's teaching note are
  // BOUND ONCE below and read by BOTH paths, lifted from this file's own bytes; the flow
  // path only re-seats what the default path already prints, and not one word changes.
  // DEFAULT FALSE, so both Shabbat volumes come out BYTE-IDENTICAL BY CONSTRUCTION --
  // verified against their goldens, never assumed. The machzor opts in at its call site.
  flow: false,
  newpage: false,
  pairs: false,
) = {
  let k(x) = only == none or x in only
  // ---- the six English lines and the seal's note, bound ONCE ----
  let EN1 = "Halleluyah. Praise God in the holy place; praise the One in the vault of that strength."
  let EN2 = "Praise for the mighty acts; praise for the greatness beyond all measure."
  let EN3 = "Praise with the blast of the shofar; praise with harp and lyre."
  let EN4 = "Praise with hand-drum and dance; praise with strings and pipe."
  let EN5 = "Praise with clashing cymbals; praise with cymbals that ring out loud."
  let EN6 = "Let all that breathes praise Yah. Halleluyah."
  let EN6NOTE = [The book of Psalms ends not with an answer but with an orchestra — every instrument named, then handed off, in the final line, to breath itself: _kol han'shamah_, everything that breathes. The Sages read _n'shamah_ as "with every breath" — praise on the inhale and the exhale (Bereshit Rabbah 14:9). It is the natural climax of the sung path.]
  startprayer(title, "כֹּל הַנְּשָׁמָה", sec: sec, unit: unit, id: id, newpage: newpage)
  if not compact and flow { xref-anchor(id) }
  if lifeline != none { rubric(lifeline) }
  if pairs {
    if k("1") or k("2") { stanza(ritual: open-ritual, "Hal’lu-Yah. Hal’lu-El b’kodsho, hal’luhu birkia uzo. Hal’luhu vigvurotav, hal’luhu k’rov gudlo.",
      "הַלְלוּ־יָהּ. הַלְלוּ־אֵל בְּקׇדְשׁוֹ, הַלְלוּהוּ בִּרְקִיעַ עֻזּוֹ. הַלְלוּהוּ בִגְבוּרֹתָיו, הַלְלוּהוּ כְּרֹב גֻּדְלוֹ.") }
    if flow and not compact and (k("1") or k("2")) { eng(translates: 1, EN1 + " " + EN2) }
    if k("3") or k("4") { stanza("Hal’luhu b’teka shofar, hal’luhu b’nevel v’chinor. Hal’luhu b’tof umachol, hal’luhu b’minim v’ugav.",
      "הַלְלוּהוּ בְּתֵקַע שׁוֹפָר, הַלְלוּהוּ בְּנֵבֶל וְכִנּוֹר. הַלְלוּהוּ בְּתֹף וּמָחוֹל, הַלְלוּהוּ בְּמִנִּים וְעֻגָב.") }
    if flow and not compact and (k("3") or k("4")) { eng(translates: 2, EN3 + " " + EN4) }
    if k("5") or k("6") { stanza("Hal’luhu b’tziltz’lei-shama, hal’luhu b’tziltz’lei t’ru’a. Kol han’shama t’halel Yah, hal’lu-Yah.",
      "הַלְלוּהוּ בְצִלְצְלֵי־שָׁמַע, הַלְלוּהוּ בְּצִלְצְלֵי תְרוּעָה. כֹּל הַנְּשָׁמָה תְּהַלֵּל יָהּ, הַלְלוּ־יָהּ.") }
    if flow and not compact and (k("5") or k("6")) { engn(translates: 3, EN5 + " " + EN6, EN6NOTE) }
  } else {
  if k("1") { stanza(ritual: open-ritual, "Hal’lu-Yah. Hal’lu-El b’kodsho, hal’luhu birkia uzo.",
    "הַלְלוּ־יָהּ. הַלְלוּ־אֵל בְּקׇדְשׁוֹ, הַלְלוּהוּ בִּרְקִיעַ עֻזּוֹ.") }
  if flow and not compact and k("1") { eng(translates: 1, EN1) }
  if k("2") { stanza("Hal’luhu vigvurotav, hal’luhu k’rov gudlo.",
    "הַלְלוּהוּ בִגְבוּרֹתָיו, הַלְלוּהוּ כְּרֹב גֻּדְלוֹ.") }
  if flow and not compact and k("2") { eng(translates: 2, EN2) }
  if k("3") { stanza("Hal’luhu b’teka shofar, hal’luhu b’nevel v’chinor.",
    "הַלְלוּהוּ בְּתֵקַע שׁוֹפָר, הַלְלוּהוּ בְּנֵבֶל וְכִנּוֹר.") }
  if flow and not compact and k("3") { eng(translates: 3, EN3) }
  if k("4") { stanza("Hal’luhu b’tof umachol, hal’luhu b’minim v’ugav.",
    "הַלְלוּהוּ בְּתֹף וּמָחוֹל, הַלְלוּהוּ בְּמִנִּים וְעֻגָב.") }
  if flow and not compact and k("4") { eng(translates: 4, EN4) }
  if k("5") { stanza("Hal’luhu b’tziltz’lei-shama, hal’luhu b’tziltz’lei t’ru’a.",
    "הַלְלוּהוּ בְצִלְצְלֵי־שָׁמַע, הַלְלוּהוּ בְּצִלְצְלֵי תְרוּעָה.") }
  if flow and not compact and k("5") { eng(translates: 5, EN5) }
  if k("6") { sealn("Kol han’shama t’halel Yah, hal’lu-Yah.",
    "כֹּל הַנְּשָׁמָה תְּהַלֵּל יָהּ, הַלְלוּ־יָהּ.") }
  if flow and not compact and k("6") { engn(translates: 6, EN6, EN6NOTE) }
  }

  // Hebrew opening; folio-of() reads <ss-xref> before <ss-unit>.

  // In FLOW mode the English begins under verse 1, so the anchor is emitted at the head
  // instead of after the Hebrew; folio-of() still resolves, and to the same page.
  if not compact and not flow { xref-anchor(id) }
  if not flow and not compact and k("1") { eng(translates: 1, EN1) }
  if not flow and not compact and k("2") { eng(translates: 2, EN2) }
  if not flow and not compact and k("3") { eng(translates: 3, EN3) }
  if not flow and not compact and k("4") { eng(translates: 4, EN4) }
  if not flow and not compact and k("5") { eng(translates: 5, EN5) }
  if not flow and not compact and k("6") { engn(translates: 6, EN6, EN6NOTE) }
}
#psalm-150()

#let yehi-chevod(
  sec: "P’sukei D’zimra",
  id: "psukei.yehi-chevod@shabbat-shacharit",
  title: "Yehi Chevod",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "יְהִי כְבוֹד", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  if k("1") { stanza("Y’hi ch’vod Adonai l’olam, yismach Adonai b’ma’asav.",
    "יְהִי כְבוֹד יְיָ לְעוֹלָם, יִשְׂמַח יְיָ בְּמַעֲשָׂיו.", label: "Ps 104:31") }
  if k("2") { stanza("Y’hi shem Adonai m’vorach, me’ata v’ad olam.",
    "יְהִי שֵׁם יְיָ מְבֹרָךְ, מֵעַתָּה וְעַד עוֹלָם.", label: "Ps 113:2") }
  if k("3") { stanza("Mimizrach shemesh ad m’vo’o, m’hulal shem Adonai.",
    "מִמִּזְרַח שֶׁמֶשׁ עַד מְבוֹאוֹ, מְהֻלָּל שֵׁם יְיָ.", label: "Ps 113:3") }
  if k("4") { stanza("Ram al kol goyim Adonai, al hashamayim k’vodo.",
    "רָם עַל כָּל גּוֹיִם יְיָ, עַל הַשָּׁמַיִם כְּבוֹדוֹ.", label: "Ps 113:4") }
  if k("5") { stanza("Adonai shimcha l’olam, Adonai zichr’cha l’dor vador.",
    "יְיָ שִׁמְךָ לְעוֹלָם, יְיָ זִכְרְךָ לְדוֹר וָדוֹר.", label: "Ps 135:13") }
  if k("6") { stanza("Adonai bashamayim hechin kis’o, umalchuto bakol mashala.",
    "יְיָ בַּשָׁמַיִם הֵכִין כִּסְאוֹ, וּמַלְכוּתוֹ בַּכֹּל מָשָׁלָה.", label: "Ps 103:19") }
  if k("7") { stanza("Yism’chu hashamayim v’tagel ha’aretz, v’yom’ru vagoyim Adonai malach.",
    "יִשְׂמְחוּ הַשָּׁמַיִם וְתָגֵל הָאָרֶץ, וְיֹאמְרוּ בַגּוֹיִם יְיָ מָלָךְ.", label: "Ps 96:11") }
  if k("8") { stanza("Adonai melech, Adonai malach, Adonai yimloch l’olam va’ed.",
    "יְיָ מֶלֶךְ, יְיָ מָלָךְ, יְיָ יִמְלֹךְ לְעוֹלָם וָעֶד.", label: "liturgical") }
  if k("9") { stanza("Adonai melech olam va’ed, av’du goyim me’artzo.",
    "יְיָ מֶלֶךְ עוֹלָם וָעֶד, אָבְדוּ גוֹיִם מֵאַרְצוֹ.", label: "Ps 10:16") }
  if k("10") { stanza("Adonai hefir atzat goyim, heni machsh’vot amim.",
    "יְיָ הֵפִיר עֲצַת גּוֹיִם, הֵנִיא מַחְשְׁבוֹת עַמִּים.", label: "Ps 33:10") }
  if k("11") { stanza("Rabot machashavot b’lev ish, va’atzat Adonai hi takum.",
    "רַבּוֹת מַחֲשָׁבוֹת בְּלֶב אִישׁ, וַעֲצַת יְיָ הִיא תָקוּם.", label: "Prov 19:21") }
  if k("12") { stanza("Atzat Adonai l’olam ta’amod, machsh’vot libo l’dor vador.",
    "עֲצַת יְיָ לְעוֹלָם תַּעֲמוֹד, מַחְשְׁבוֹת לִבּוֹ לְדֹר וָדֹר.", label: "Ps 33:11") }
  if k("13") { stanza("Ki hu amar vayehi, hu tziva vaya’amod.",
    "כִּי הוּא אָמַר וַיֶּהִי, הוּא צִוָּה וַיַּעֲמֹד.", label: "Ps 33:9") }
  if k("14") { stanza("Ki vachar Adonai b’Tziyon, iva l’moshav lo.",
    "כִּי בָחַר יְיָ בְּצִיּוֹן, אִוָּהּ לְמוֹשָׁב לוֹ.", label: "Ps 132:13") }
  if k("15") { stanza("Ki Ya’akov bachar lo Yah, Yisra’el lisgulato.",
    "כִּי יַעֲקֹב בָּחַר לוֹ יָהּ, יִשְׂרָאֵל לִסְגֻלָּתוֹ.", label: "Ps 135:4") }
  if k("16") { stanza("Ki lo yitosh Adonai amo, v’nachalato lo ya’azov.",
    "כִּי לֹא יִטֹּשׁ יְיָ עַמּוֹ, וְנַחֲלָתוֹ לֹא יַעֲזֹב.", label: "Ps 94:14") }
  if k("17") { stanza("V’hu rachum y’chaper avon v’lo yashchit, v’hirba l’hashiv apo, v’lo ya’ir kol chamato.",
    "וְהוּא רַחוּם יְכַפֵּר עָוֹן וְלֹא יַשְׁחִית, וְהִרְבָּה לְהָשִׁיב אַפּוֹ, וְלֹא יָעִיר כָּל חֲמָתוֹ.", label: "Ps 78:38") }
  if k("18") { sealn("Adonai hoshi’a, hamelech ya’aneinu v’yom kor’einu.",
    "יְיָ הוֹשִׁיעָה, הַמֶּלֶךְ יַעֲנֵנוּ בְיוֹם קָרְאֵנוּ.") }
  if not compact and k("1") { eng("Let the glory of the One be forever; let the One rejoice in all that is made.") }
  if not compact and k("2") { eng("Let the name of the One be blessed, from now and forever.") }
  if not compact and k("3") { eng("From the rising of the sun to its setting, the name of the One is praised.") }
  if not compact and k("4") { eng("High above all nations is the One, whose glory is over the heavens.") }
  if not compact and k("5") { context eng("Your " + nm() + ", O One, is forever; the memory of You, O One, for all generations.") }
  if not compact and k("6") { eng("The One has set a throne firm in the heavens, and that sovereignty reaches over all.") }
  if not compact and k("7") { eng("Let the heavens rejoice and the earth be glad; let them say among the nations: the One reigns.") }
  if not compact and k("8") { eng("The One reigns, the One has reigned, the One will reign forever and ever.") }
  if not compact and k("9") { eng("The One reigns for all time; the nations have perished from that land.") }
  if not compact and k("10") { eng("The One overturns the counsel of nations, thwarts the schemes of peoples.") }
  if not compact and k("11") { eng("Many are the plans in a person’s heart — but the counsel of the One is what stands.") }
  if not compact and k("12") { eng("The counsel of the One stands forever, the thoughts of that heart through every generation.") }
  if not compact and k("13") { eng("For the One spoke, and it came to be; commanded, and it stood firm.") }
  if not compact and k("14") { eng("For the One has chosen Zion, desired it as a dwelling-place:") }
  if not compact and k("15") { eng("For the One chose Jacob, Israel as a treasured possession.") }
  if not compact and k("16") { eng("For the One will not abandon this people, and will not forsake that heritage.") }
  if not compact and k("17") { eng("And the One, compassionate, forgives wrongdoing and does not destroy; time and again holds back that anger, and does not rouse all that wrath.") }
  if not compact and k("18") { engn("Save us, O One; may the Sovereign answer us on the day we call.",
    [Yehi Chevod is a mosaic — eighteen lines, almost every one lifted whole from a psalm, with two that are not: one verse from Proverbs, and one line the liturgy assembled itself out of three separate crownings. Its quiet center is the Proverbs verse: we make our plans, but a deeper counsel holds.]) }
}
#yehi-chevod()

#let az-yashir(
  sec: "P’sukei D’zimra",
  id: "psukei.az-yashir@shabbat-shacharit",
  title: "Az Yashir",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "אָז יָשִׁיר", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  rubric([Exodus 15 — chanted])
  // Vayosha intro — Ex 14:30–31 (ta’amim), Name → יְיָ:

  if k("1") { ts("Vayosha Adonai bayom hahu et Yisra’el miyad Mitzrayim, vayar Yisra’el et Mitzrayim met al s’fat hayam.",
    "וַיּ֨וֹשַׁע יְיָ֜ בַּיּ֥וֹם הַה֛וּא אֶת־יִשְׂרָאֵ֖ל מִיַּ֣ד מִצְרָ֑יִם וַיַּ֤רְא יִשְׂרָאֵל֙ אֶת־מִצְרַ֔יִם מֵ֖ת עַל־שְׂפַ֥ת הַיָּֽם׃", label: "Ex 14:30") }
  if k("2") { ts("Vayar Yisra’el et hayad hag’dola asher asa Adonai b’Mitzrayim, vayir’u ha’am et Adonai, vaya’aminu ba’Adonai uvMoshe avdo.",
    "וַיַּ֨רְא יִשְׂרָאֵ֜ל אֶת־הַיָּ֣ד הַגְּדֹלָ֗ה אֲשֶׁ֨ר עָשָׂ֤ה יְיָ֙ בְּמִצְרַ֔יִם וַיִּֽירְא֥וּ הָעָ֖ם אֶת־יְיָ֑ וַֽיַּאֲמִ֙ינוּ֙ בַּֽיְיָ֔ וּבְמֹשֶׁ֖ה עַבְדּֽוֹ׃", label: "Ex 14:31") }
  // Song opening — Ex 15:1. Set as plain wrapped lines, like every other unit
  // in this file; the scroll’s stichographic "brick" setting is an OPEN QUESTION

  if k("3") { ts("Az yashir-Moshe uvnei Yisra’el et hashira hazot la’Adonai vayomru lemor: ashira la’Adonai ki-gao ga’a, sus v’rochvo rama vayam.",
    "אָ֣ז יָשִֽׁיר־מֹשֶׁה֩ וּבְנֵ֨י יִשְׂרָאֵ֜ל אֶת־הַשִּׁירָ֤ה הַזֹּאת֙ לַֽיְיָ֔ וַיֹּאמְר֖וּ לֵאמֹ֑ר אָשִׁ֤ירָה לַֽיְיָ֙ כִּֽי־גָאֹ֣ה גָּאָ֔ה ס֥וּס וְרֹכְב֖וֹ רָמָ֥ה בַיָּֽם׃", label: "Ex 15:1") }
  if k("4") { ts("Ozi v’zimrat Yah vayhi li lishua, zeh Eli v’anvehu, Elohei avi va’arom’menhu.",
    "עׇזִּ֤י וְזִמְרָת֙ יָ֔הּ וַֽיְהִי־לִ֖י לִֽישׁוּעָ֑ה זֶ֤ה אֵלִי֙ וְאַנְוֵ֔הוּ אֱלֹהֵ֥י אָבִ֖י וַאֲרֹמְמֶֽנְהוּ׃", label: "Ex 15:2") }
  if k("5") { ts("Adonai ish milchama, Adonai sh’mo.",
    "יְיָ֖ אִ֣ישׁ מִלְחָמָ֑ה יְיָ֖ שְׁמֽוֹ׃", label: "Ex 15:3") }
  if k("6") { ts("Mark’vot Par’oh v’cheilo yara vayam, umivchar shalishav tub’u v’yam suf.",
    "מַרְכְּבֹ֥ת פַּרְעֹ֛ה וְחֵיל֖וֹ יָרָ֣ה בַיָּ֑ם וּמִבְחַ֥ר שָֽׁלִשָׁ֖יו טֻבְּע֥וּ בְיַם־סֽוּף׃", label: "Ex 15:4") }
  if k("7") { ts("T’homot y’chasyumu, yar’du vimtzolot k’mo aven.",
    "תְּהֹמֹ֖ת יְכַסְיֻ֑מוּ יָרְד֥וּ בִמְצוֹלֹ֖ת כְּמוֹ־אָֽבֶן׃", label: "Ex 15:5") }
  if k("8") { ts("Y’mincha Adonai nedari bakoach, y’mincha Adonai tir’atz oyev.",
    "יְמִֽינְךָ֣ יְיָ֔ נֶאְדָּרִ֖י בַּכֹּ֑חַ יְמִֽינְךָ֥ יְיָ֖ תִּרְעַ֥ץ אוֹיֵֽב׃", label: "Ex 15:6") }
  if k("9") { ts("Uvrov g’oncha taharos kamecha, t’shalach charoncha yochlemo kakash.",
    "וּבְרֹ֥ב גְּאוֹנְךָ֖ תַּהֲרֹ֣ס קָמֶ֑יךָ תְּשַׁלַּח֙ חֲרֹ֣נְךָ֔ יֹאכְלֵ֖מוֹ כַּקַּֽשׁ׃", label: "Ex 15:7") }
  if k("10") { ts("Uvruach apecha ne’ermu mayim, nitz’vu ch’mo ned noz’lim, kaf’u t’homot b’lev yam.",
    "וּבְר֤וּחַ אַפֶּ֙יךָ֙ נֶ֣עֶרְמוּ מַ֔יִם נִצְּב֥וּ כְמוֹ־נֵ֖ד נֹזְלִ֑ים קָֽפְא֥וּ תְהֹמֹ֖ת בְּלֶב־יָֽם׃", label: "Ex 15:8") }
  if k("11") { ts("Amar oyev erdof asig achalek shalal, timla’emo nafshi, arik charbi torishemo yadi.",
    "אָמַ֥ר אוֹיֵ֛ב אֶרְדֹּ֥ף אַשִּׂ֖יג אֲחַלֵּ֣ק שָׁלָ֑ל תִּמְלָאֵ֣מוֹ נַפְשִׁ֔י אָרִ֣יק חַרְבִּ֔י תּוֹרִישֵׁ֖מוֹ יָדִֽי׃", label: "Ex 15:9") }
  if k("12") { ts("Nashafta v’ruchacha kisamo yam, tzal’lu ka’oferet b’mayim adirim.",
    "נָשַׁ֥פְתָּ בְרוּחֲךָ֖ כִּסָּ֣מוֹ יָ֑ם צָֽלְלוּ֙ כַּֽעוֹפֶ֔רֶת בְּמַ֖יִם אַדִּירִֽים׃", label: "Ex 15:10") }
  // SHARED verse — Ex 15:11 = Mi Chamocha (reuse verified evening/Emet pointing verbatim):
  if k("13") { ts("Mi-chamocha ba’elim Adonai, mi kamocha nedar bakodesh, nora t’hilot oseh fele.",
    "מִֽי־כָמֹ֤כָה בָּֽאֵלִם֙ יְיָ֔ מִ֥י כָּמֹ֖כָה נֶאְדָּ֣ר בַּקֹּ֑דֶשׁ נוֹרָ֥א תְהִלֹּ֖ת עֹ֥שֵׂה פֶֽלֶא׃", label: "Ex 15:11") }
  if k("14") { ts("Natita y’mincha tivla’emo aretz.",
    "נָטִ֙יתָ֙ יְמִ֣ינְךָ֔ תִּבְלָעֵ֖מוֹ אָֽרֶץ׃", label: "Ex 15:12") }
  if k("15") { ts("Nachita v’chasd’cha am zu ga’alta, nehalta v’oz’cha el n’veh kodshecha.",
    "נָחִ֥יתָ בְחַסְדְּךָ֖ עַם־ז֣וּ גָּאָ֑לְתָּ נֵהַ֥לְתָּ בְעׇזְּךָ֖ אֶל־נְוֵ֥ה קׇדְשֶֽׁךָ׃", label: "Ex 15:13") }
  if k("16") { ts("Sham’u amim yirgazun, chil achaz yosh’vei P’lashet.",
    "שָֽׁמְע֥וּ עַמִּ֖ים יִרְגָּז֑וּן חִ֣יל אָחַ֔ז יֹשְׁבֵ֖י פְּלָֽשֶׁת׃", label: "Ex 15:14") }
  if k("17") { ts("Az nivhalu alufei Edom, eilei Moav yochazemo ra’ad, namogu kol yosh’vei Ch’na’an.",
    "אָ֤ז נִבְהֲלוּ֙ אַלּוּפֵ֣י אֱד֔וֹם אֵילֵ֣י מוֹאָ֔ב יֹֽאחֲזֵ֖מוֹ רָ֑עַד נָמֹ֕גוּ כֹּ֖ל יֹשְׁבֵ֥י כְנָֽעַן׃", label: "Ex 15:15") }
  if k("18") { ts("Tipol aleihem eimata vafachad, bigdol z’ro’acha yid’mu ka’aven, ad ya’avor am’cha Adonai, ad ya’avor am zu kanita.",
    "תִּפֹּ֨ל עֲלֵיהֶ֤ם אֵימָ֙תָה֙ וָפַ֔חַד בִּגְדֹ֥ל זְרוֹעֲךָ֖ יִדְּמ֣וּ כָּאָ֑בֶן עַד־יַעֲבֹ֤ר עַמְּךָ֙ יְיָ֔ עַֽד־יַעֲבֹ֖ר עַם־ז֥וּ קָנִֽיתָ׃", label: "Ex 15:16") }
  if k("19") { ts("T’vi’emo v’titaemo b’har nachalat’cha, machon l’shivt’cha pa’alta Adonai, mikdash Adonai kon’nu yadecha.",
    "תְּבִאֵ֗מוֹ וְתִטָּעֵ֙מוֹ֙ בְּהַ֣ר נַחֲלָֽתְךָ֔ מָכ֧וֹן לְשִׁבְתְּךָ֛ פָּעַ֖לְתָּ יְיָ֑ מִקְּדָ֕שׁ אֲדֹנָ֖י כּוֹנְנ֥וּ יָדֶֽיךָ׃", label: "Ex 15:17") }
  // convergence on the final verse (SHARED — matches evening/Emet):
  if k("20") { sealnt("Adonai yimloch l’olam va’ed.",
    "יְיָ֥ ׀ יִמְלֹ֖ךְ לְעֹלָ֥ם וָעֶֽד׃") }
  if not compact and k("1") { eng(translates: 1, "On that day the One saved Israel from the hand of Egypt, and Israel saw the Egyptians dead on the shore of the sea.") }
  if not compact and k("2") { eng(translates: 2, "And Israel saw the great hand the One wielded against Egypt, and the people stood in awe of the One, and they trusted in the One and in Moses, God’s servant.") }
  if not compact and k("3") { eng(translates: 3, "Then Moses and the children of Israel sang this song to the One, saying: I will sing to the One, who has triumphed gloriously — horse and rider hurled into the sea.") }
  if not compact and k("4") { eng(translates: 4, "Yah is my strength and my song, and has become my rescue; this is my God, whom I will glorify, the God of my father, whom I will exalt.") }
  if not compact and k("5") { eng(translates: 5, "The One is a warrior; the One is that name.") }
  if not compact and k("6") { eng(translates: 6, "Pharaoh’s chariots and his army the One cast into the sea; the best of his officers were drowned in the Sea of Reeds.") }
  if not compact and k("7") { eng(translates: 7, "The deeps covered them; down they went into the depths like a stone.") }
  if not compact and k("8") { eng(translates: 8, "Your right hand, O One, is majestic in power; Your right hand, O One, shatters the enemy.") }
  if not compact and k("9") { eng(translates: 9, "In Your great triumph You break those who rise against You; You send out Your fury, and it consumes them like straw.") }
  if not compact and k("10") { eng(translates: 10, "At the breath of Your nostrils the waters piled high, the flowing streams stood up like a wall, the deeps froze in the heart of the sea.") }
  if not compact and k("11") { eng(translates: 11, "The enemy said: I will pursue, I will overtake, I will divide the spoil; my desire will have its fill of them; I will draw my sword, my hand will drive them out.") }
  if not compact and k("12") { eng(translates: 12, "You blew with Your breath, the sea covered them; they sank like lead in the mighty waters.") }
  if not compact and k("13") { eng(translates: 13, "Who is like You among the mighty, O Source of freedom? Who is like You — glorious in holiness, awesome in praises, working wonders!") }
  if not compact and k("14") { eng(translates: 14, "You stretched out Your right hand, and the earth swallowed them.") }
  if not compact and k("15") { eng(translates: 15, "In Your love You led the people You redeemed; in Your strength You guided them to Your holy dwelling.") }
  if not compact and k("16") { eng(translates: 16, "The peoples heard and trembled; anguish gripped the dwellers of Philistia.") }
  if not compact and k("17") { eng(translates: 17, "Then the chiefs of Edom were dismayed; the leaders of Moab, trembling seized them; all the dwellers of Canaan melted away.") }
  if not compact and k("18") { eng(translates: 18, "Terror and dread fell upon them; before the greatness of Your arm they stood still as stone — until Your people crossed over, O One, until the people You made Your own crossed over.") }
  if not compact and k("19") { eng(translates: 19, "You will bring them and plant them on the mountain of Your heritage, the place You made for Your dwelling, O One — the sanctuary, Eternal One, that Your hands founded.") }
  if not compact and k("20") { engn(translates: 20, "The Eternal will reign forever and ever.",
    [The Song at the Sea is the first song in the Torah — sung on the far side of the water, in freedom’s first hour. Tradition writes it on the scroll in a "brick" pattern, words over gaps over words, so the page itself looks like waves, or like courses of a wall built with open spaces (Megillah 16b — not set here). We rise for it, and end on the same words the evening service ends its own redemption-song: _Adonai yimloch_.]) }
}
#az-yashir()

#let nishmat-kol-chai(
  sec: "P’sukei D’zimra",
  id: "psukei.nishmat-kol-chai@shabbat-shacharit",
  title: "Nishmat Kol Chai",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "נִשְׁמַת כָּל חַי", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  // ⚠ CHECK: add "Nishmat" / "Nishmat Kol Chai" to ALIASES
  if k("open") { stanza("Nishmat kol chai t’varech et shimcha Adonai Eloheinu, v’ruach kol basar t’fa’er utromem zichr’cha malkeinu tamid.",
    "נִשְׁמַת כָּל חַי תְּבָרֵךְ אֶת שִׁמְךָ יְיָ אֱלֹהֵינוּ, וְרוּחַ כָּל בָּשָׂר תְּפָאֵר וּתְרוֹמֵם זִכְרְךָ מַלְכֵּנוּ תָּמִיד.") }
  if k("min-haolam") { stanza("Min ha’olam v’ad ha’olam ata El, umibal’adecha ein lanu melech go’el umoshia, podeh umatzil um’farnes um’rachem b’chol et tzara v’tzuka. Ein lanu melech ozer v’somech ela ata.",
    "מִן הָעוֹלָם וְעַד הָעוֹלָם אַתָּה אֵל, וּמִבַּלְעָדֶיךָ אֵין לָנוּ מֶלֶךְ גּוֹאֵל וּמוֹשִׁיעַ, פּוֹדֶה וּמַצִּיל וּמְפַרְנֵס וּמְרַחֵם בְּכָל עֵת צָרָה וְצוּקָה. אֵין לָנוּ מֶלֶךְ עוֹזֵר וְסוֹמֵךְ אֶלָּא אָתָּה.") }
  if k("elohei-harishonim") { stanza("Elohei harishonim v’ha’acharonim, Eloah kol b’riyot, adon kol toladot, hamhulal b’rov hatishbachot, hamnaheg olamo b’chesed uv’riyotav b’rachamim.",
    "אֱלֹהֵי הָרִאשׁוֹנִים וְהָאַחֲרוֹנִים, אֱלוֹהַּ כָּל בְּרִיּוֹת, אֲדוֹן כָּל תּוֹלָדוֹת, הַמְּהֻלָּל בְּרוֹב הַתִּשְׁבָּחוֹת, הַמְּנַהֵג עוֹלָמוֹ בְּחֶסֶד וּבְרִיּוֹתָיו בְּרַחֲמִים.") }
  if k("lo-yanum") { stanza("Va’Adonai lo yanum v’lo yishan, ham’orer y’shenim, v’hamekitz nirdamim, v’hamesiach ilmim, v’hamatir asurim, v’hasomech noflim, v’hazokef k’fufim. L’cha l’vad’cha anachnu modim.",
    "וַיְיָ לֹא יָנוּם וְלֹא יִישָׁן, הַמְעוֹרֵר יְשֵׁנִים, וְהַמֵּקִיץ נִרְדָּמִים, וְהַמֵּשִׂיחַ אִלְמִים, וְהַמַּתִּיר אֲסוּרִים, וְהַסּוֹמֵךְ נוֹפְלִים, וְהַזּוֹקֵף כְּפוּפִים. לְךָ לְבַדְּךָ אֲנַחְנוּ מוֹדִים.") }
  if k("ilu-finu") { stanza("Ilu finu male shira kayam, ulshoneinu rina kahamon galav, v’siftoteinu shevach k’merchavei rakia, v’eineinu m’irot kashemesh v’chayareach, v’yadeinu f’rusot k’nishrei shamayim, v’ragleinu kalot ka’ayalot — ein anachnu maspikim l’hodot l’cha Adonai Eloheinu ve’lohei imoteinu va’avoteinu, ulvarech et sh’mecha al achat me’elef alfei alafim v’ribei r’vavot p’amim, hatovot she’asita im imoteinu va’avoteinu v’imanu.",
    "אִלּוּ פִינוּ מָלֵא שִׁירָה כַּיָּם, וּלְשׁוֹנֵנוּ רִנָּה כַּהֲמוֹן גַּלָּיו, וְשִׂפְתוֹתֵינוּ שֶׁבַח כְּמֶרְחֲבֵי רָקִיעַ, וְעֵינֵינוּ מְאִירוֹת כַּשֶּׁמֶשׁ וְכַיָּרֵחַ, וְיָדֵינוּ פְּרוּשׂוֹת כְּנִשְׁרֵי שָׁמָיִם, וְרַגְלֵינוּ קַלּוֹת כָּאַיָּלוֹת, אֵין אֲנַחְנוּ מַסְפִּיקִים לְהוֹדוֹת לְךָ יְיָ אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, וּלְבָרֵךְ אֶת שְׁמֶךָ עַל אַחַת מֵאֶלֶף אַלְפֵי אֲלָפִים וְרִבֵּי רְבָבוֹת פְּעָמִים, הַטּוֹבוֹת שֶׁעָשִׂיתָ עִם אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ וְעִמָּנוּ.") }
  if k("mimitzrayim") { stanza("Mimitzrayim g’altanu Adonai Eloheinu, umibeit avadim p’ditanu, b’ra’av zantanu, uvsava kilkaltanu, mecherev hitzaltanu, umidever milatanu, umecholayim ra’im v’ne’emanim dilitanu.",
    "מִמִּצְרַיִם גְּאַלְתָּנוּ יְיָ אֱלֹהֵינוּ, וּמִבֵּית עֲבָדִים פְּדִיתָנוּ, בְּרָעָב זַנְתָּנוּ, וּבְשָׂבָע כִּלְכַּלְתָּנוּ, מֵחֶרֶב הִצַּלְתָּנוּ, וּמִדֶּבֶר מִלַּטְתָּנוּ, וּמֵחֳלָיִם רָעִים וְנֶאֱמָנִים דִּלִּיתָנוּ.") }
  if k("ad-hena") { stanza("Ad hena azarunu rachamecha, v’lo azavunu chasadecha, v’al tit’sheinu Adonai Eloheinu lanetzach.",
    "עַד הֵנָּה עֲזָרוּנוּ רַחֲמֶיךָ, וְלֹא עֲזָבוּנוּ חֲסָדֶיךָ וְאַל תִּטְּשֵׁנוּ יְיָ אֱלֹהֵינוּ לָנֶצַח.") }
  if k("al-ken") { stanza("Al ken evarim shepilagta banu, v’ruach unshama shenafachta b’apeinu, v’lashon asher samta b’finu — hen hem yodu vivar’chu vishab’chu vifa’aru virom’mu v’ya’aritzu v’yakdishu v’yamlichu et shimcha malkeinu.",
    "עַל כֵּן אֵבָרִים שֶׁפִּלַּגְתָּ בָּנוּ, וְרוּחַ וּנְשָׁמָה שֶׁנָּפַחְתָּ בְּאַפֵּינוּ, וְלָשׁוֹן אֲשֶׁר שַׂמְתָּ בְּפִינוּ, הֵן הֵם יוֹדוּ וִיבָרְכוּ וִישַׁבְּחוּ וִיפָאֲרוּ וִירוֹמְמוּ וְיַעֲרִיצוּ וְיַקְדִּישׁוּ וְיַמְלִיכוּ אֶת שִׁמְךָ מַלְכֵּנוּ.") }
  if k("kol-peh") { stanza("Ki chol peh l’cha yodeh, v’chol lashon l’cha tishava, v’chol berech l’cha tichra, v’chol koma l’fanecha tishtachaveh, v’chol l’vavot yira’ucha, v’chol kerev uchlayot y’zam’ru lishmecha. Kadavar shekatuv: kol atzmotai tomarna Adonai mi chamocha, matzil ani mechazak mimenu, v’ani v’evyon migoz’lo.",
    "כִּי כָל פֶּה לְךָ יוֹדֶה, וְכָל לָשׁוֹן לְךָ תִשָּׁבַע, וְכָל בֶּרֶךְ לְךָ תִכְרַע, וְכָל קוֹמָה לְפָנֶיךָ תִשְׁתַּחֲוֶה, וְכָל לְּבָבוֹת יִירָאוּךָ, וְכָל קֶרֶב וּכְלָיוֹת יְזַמְּרוּ לִשְׁמֶךָ. כַּדָּבָר שֶׁכָּתוּב, כָּל עַצְמוֹתַי תֹּאמַרְנָה יְיָ מִי כָמוֹךָ, מַצִּיל עָנִי מֵחָזָק מִמֶּנּוּ, וְעָנִי וְאֶבְיוֹן מִגּוֹזְלוֹ.") }
  if k("mi-yidmeh") { stanza("Mi yidmeh lach, umi yishveh lach, umi ya’arach lach — ha’El hagadol hagibor v’hanora, El elyon, koneh shamayim va’aretz.",
    "מִי יִדְמֶה לָּךְ, וּמִי יִשְׁוֶה לָּךְ, וּמִי יַעֲרָךְ לָךְ, הָאֵל הַגָּדוֹל הַגִּבּוֹר וְהַנּוֹרָא אֵל עֶלְיוֹן, קוֹנֵה שָׁמַיִם וָאָרֶץ.") }
  if k("close") { sealn("N’halelcha unshabechacha unfa’ercha unvarech et shem kod’shecha, ka’amur: l’David, barchi nafshi et Adonai, v’chol k’ravai et shem kodsho.",
    "נְהַלֶּלְךָ וּנְשַׁבֵּחֲךָ וּנְפָאֶרְךָ וּנְבָרֵךְ אֶת שֵׁם קָדְשֶׁךָ, כָּאָמוּר, לְדָוִד, בָּרְכִי נַפְשִׁי אֶת יְיָ, וְכָל קְרָבַי אֶת שֵׁם קָדְשׁוֹ.") }

  // Hebrew opening; folio-of() reads <ss-xref> before <ss-unit>.
  if not compact { xref-anchor(id) }
  if not compact and k("open") { context eng(translates: 1, "The breath of all life blesses Your " + nm() + ", Eternal our God; the spirit of all flesh glorifies and lifts up the memory of You, always.") }
  if not compact and k("min-haolam") { eng("From world to world You are God; besides You we have no one who redeems and saves, frees and rescues, sustains and shows mercy in every time of trouble and distress. We have no one who helps and upholds but You.") }
  if not compact and k("elohei-harishonim") { eng("God of the first and the last, God of all creatures, Author of all generations, praised with a wealth of song, who guides the world with love and its creatures with mercy.") }
  if not compact and k("lo-yanum") { eng("And the One neither slumbers nor sleeps — who rouses the sleeping and wakes the drowsing, gives speech to the silent and frees the bound, holds up those who fall and lifts those bent low. To You alone we give thanks.") }
  if not compact and k("ilu-finu") { context eng(translates: 2, "Even if our mouths were as full of song as the sea, our tongues loud with joy as its waves, our lips wide with praise as the open sky, our eyes bright as the sun and the moon, our hands spread like the eagles of the sky, our feet swift as deer — still we could not thank You enough, Eternal our God and God of our ancestors, or bless Your " + nm() + " for even one of the thousand thousand-thousands and myriad myriads of times You did good for our ancestors and for us.") }
  if not compact and k("mimitzrayim") { eng(translates: 3, "From Egypt You redeemed us, Eternal our God, and from the house of bondage You set us free; in famine You fed us, in plenty You sustained us; from the sword You saved us, from plague You delivered us, and from sickness, harsh and lingering, You drew us up.") }
  if not compact and k("ad-hena") { eng("Until now Your mercies have helped us, and Your acts of love have not left us; do not abandon us, Eternal our God, ever.") }
  if not compact and k("al-ken") { context eng(translates: 4, "And so the limbs You set within us, the breath and soul You breathed into us, the tongue You placed in our mouths — they themselves will thank and bless, praise and glorify, exalt and revere, sanctify and declare the oneness of Your " + nm() + ", our Sovereign.") }
  if not compact and k("kol-peh") { context eng("For every mouth will give You thanks, every tongue will swear to You, every knee will bend before You, all who stand will bow before You; every heart will stand in awe of You, and all our inmost being will sing to Your " + nm() + " — as it is written: \"All my bones shall say: Eternal One, who is like You? — rescuing the poor from one stronger than they, the poor and the needy from the one who would rob them.\"") }
  // RH-1B-15: the machzor capitalizes divine epithets; shipped volumes keep their
  // bytes (default false → byte-identical). See editions/shirei-tshuvah.typ.
  if not compact and k("mi-yidmeh") { context eng("Who can be likened to You, who compared to You, who set beside You — the God great, mighty, and awesome, God " + (if ss-edition.get().at("divine-caps", default: false) { "Most High" } else { "most high" }) + ", Maker of heaven and earth?") }
  if not compact and k("close") { context engn(translates: 5, "We will praise You and extol You and glorify You and bless Your holy " + nm() + ", as it is said: \"Of David — bless the Eternal, O my soul, and all that is within me, that holy " + nm() + ".\"",
    [Nishmat is the great Shabbat-and-festival expansion of the morning praise — sung only when there is time enough. It opens by conceding that adequate praise is impossible (an ocean of song would not suffice) and then, undeterred, offers it anyway; the Talmud calls its closing the "Blessing of Song" (Pesachim 118a). In the Nusach Ashkenaz arc it does not seal itself but flows on into Shochein Ad and finally Yishtabach — so its final words here are the Barchi Nafshi verse, not a chatimah blessing.]) }
}
#nishmat-kol-chai()

#let shochein-ad(
  sec: "P’sukei D’zimra",
  id: "psukei.shochein-ad@shabbat-shacharit",
  title: "Shochein Ad",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,

  // rubric sends the leader somewhere and never said where. The folio is read LIVE with
  // folio-of(), so a repagination cannot strand it. Parameterised rather than hardcoded
  // because HaMelech exists only in the machzor: the Shacharit volume prints the same
  // shared rubric and has no such unit, so folio-of() there would print "?" and fail the
  // xref gate. Pass the id from the volume that has the unit; leave it none elsewhere.
  hamelech-id: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "שׁוֹכֵן עַד", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  conditional(if hamelech-id == none {
    [On Shabbat, #title begins here; on the Days of Awe, at HaMelech.]
  } else {
    [On Shabbat, #title begins here; on the Days of Awe, at HaMelech (p. #folio-of(hamelech-id)).]
  })
  if k("1") { stanza("Shochein ad marom v’kadosh sh’mo, v’chatuv ran’nu tzadikim ba’Adonai, laysharim nava t’hila.",
    "שׁוֹכֵן עַד מָרוֹם וְקָדוֹשׁ שְׁמוֹ, וְכָתוּב רַנְּנוּ צַדִּיקִים בַּיְיָ, לַיְשָׁרִים נָאוָה תְהִלָּה.") }
  if k("2") { stanza("B’fi y’sharim tit’halal, uvdivrei tzadikim titbarach, uvilshon chasidim titromam, uvkerev k’doshim titkadash.",
    "בְּפִי יְשָׁרִים תִּתְהַלָּל, וּבְדִבְרֵי צַדִּיקִים תִּתְבָּרַךְ, וּבִלְשׁוֹן חֲסִידִים תִּתְרוֹמָם, וּבְקֶרֶב קְדוֹשִׁים תִּתְקַדָּשׁ.") }
  if k("3") { stanza("Uvmakhalot riv’vot am’cha beit Yisra’el, b’rina yitpa’ar shimcha malkeinu b’chol dor vador.",
    "וּבְמַקְהֲלוֹת רִבְבוֹת עַמְּךָ בֵּית יִשְׂרָאֵל, בְּרִנָּה יִתְפָּאַר שִׁמְךָ מַלְכֵּנוּ בְּכָל דּוֹר וָדוֹר.") }
  if k("4") { stanza("Sheken chovat kol hay’tzurim, l’fanecha Adonai Eloheinu ve’lohei imoteinu va’avoteinu, l’hodot l’halel l’shabeach l’fa’er l’romem l’hader l’varech l’aleh ulkales.",
    "שֶׁכֵּן חוֹבַת כָּל הַיְצוּרִים, לְפָנֶיךָ יְיָ אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, לְהוֹדוֹת לְהַלֵּל לְשַׁבֵּחַ לְפָאֵר לְרוֹמֵם לְהַדֵּר לְבָרֵךְ לְעַלֵּה וּלְקַלֵּס.") }
  if k("5") { stanza("Al kol divrei shirot v’tishb’chot David ben Yishai avd’cha m’shichecha.",
    "עַל כָּל דִּבְרֵי שִׁירוֹת וְתִשְׁבְּחוֹת דָּוִד בֶּן יִשַׁי עַבְדְּךָ מְשִׁיחֶךָ.") }

  // Hebrew opening; folio-of() reads <ss-xref> before <ss-unit>.
  if not compact { xref-anchor(id) }
  if not compact and k("1") { eng(translates: 1, "The Eternal dwells forever, exalted and holy is that name. And it is written: sing out, you just ones, to the Eternal — praise is fitting on the lips of the upright.") }
  if not compact and k("2") { eng(translates: 2, "On the mouth of the upright You are praised; in the words of the just, blessed; on the tongue of the faithful, raised high; among the holy, made holy.") }
keeptail({
  if not compact and k("3") { context eng(translates: 3, "And in the great gatherings of Your people, the house of Israel, in song Your " + nm() + " is glorified, in every generation.") }
  if not compact and k("4") { eng(translates: 4, "For such is the duty of all that is formed, before You, Eternal our God and God of our ancestors: to thank, praise, laud, glorify, exalt, adorn, bless, raise high, and acclaim —") }
  if not compact and k("5") { engn-near(translates: 5, "beyond all the words of the songs and praises of David son of Jesse, Your servant, Your anointed.",
    [A short interlocking poem: praise moves inward through concentric circles — the upright, the just, the faithful, the holy — until it fills the whole assembly. Its four verbs (praised, blessed, raised, hallowed) climb one rung of intensity at a time. On a festival the leader instead opens with the Yom-Tov variant _Ha’El b’ta’atzumot uzecha_ (not set in this book); on the Days of Awe that opening becomes _HaMelech_. Either way, the passage does not seal itself but runs straight on into Yishtabach.]) }
})
}
#shochein-ad()

#let yishtabach(
  sec: "P’sukei D’zimra",
  id: "psukei.yishtabach@shabbat-shacharit",
  title: "Yishtabach",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,

  // FULL chatimah, and drops the HEBREW of the fifteen synonyms -- key "1"'s second segment
  // and the whole of key "2" -- while EVERY English block prints unchanged, because our own
  // English already renders all fifteen. That is the pairing-convention break: the one place
  // in three volumes where the two columns do not correspond. MHN's choice, adopted by

  abridge: false,

  // opening-words stanza. `none` -> shipped bytes, so all three Shabbat call paths are
  // untouched and no Shabbat volume can see it. The machzor passes hamelech-runin(), which
  // files B'fi y'sharim under THIS unit -- MHN's attribution -- by moving the HEADER above
  // the run-in. The header moves; the words do not.
  prelude: none,
  seal-note: true,
  imahot: true, join-k2: false, no-dash: false,
  gold-seals: false,
  pair-offset: 0,
) = {
  let k(x) = only == none or x in only
  let _p1 = if k("1") { 1 } else { 0 }
  let _p2 = if k("2") and not abridge { 1 } else { 0 }
  let _o1 = pair-offset + 1
  let _o2 = pair-offset + _p1 + 1
  let _o3 = pair-offset + _p1 + _p2 + 1
  let _ojoin = if _p2 == 1 { (_o1, _o2) } else { _o1 }
  let seal = if gold-seals { chatimah } else { sealn }
  // MK-05 (K3): key "1"'s shipped literal, SPLIT AT THE COLON, never retyped.
  let Y1A-TR = "Yishtabach shimcha la’ad malkeinu, ha’El hamelech hagadol v’hakadosh bashamayim uva’aretz. Ki l’cha na’e Adonai Eloheinu ve’lohei " + (if imahot { "imoteinu va’avoteinu" } else { "avoteinu" }) + ":"
  let Y1A-HE = "יִשְׁתַּבַּח שִׁמְךָ לָעַד מַלְכֵּנוּ, הָאֵל הַמֶּלֶךְ הַגָּדוֹל וְהַקָּדוֹשׁ בַּשָּׁמַיִם וּבָאָרֶץ. כִּי לְךָ נָאֶה יְיָ אֱלֹהֵינוּ וֵאלֹהֵי " + (if imahot { "אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ" } else { "אֲבוֹתֵינוּ" }) + ":"
  let Y1B-TR = "shir ushvacha, halel v’zimra, oz umemshala, netzach, g’dula ugvura, t’hila v’tif’eret, k’dusha umalchut,"
  let Y1B-HE = "שִׁיר וּשְׁבָחָה, הַלֵּל וְזִמְרָה, עֹז וּמֶמְשָׁלָה, נֶצַח, גְּדֻלָּה וּגְבוּרָה, תְּהִלָּה וְתִפְאֶרֶת, קְדֻשָּׁה וּמַלְכוּת,"
  startprayer(title, "יִשְׁתַּבַּח", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  if prelude != none { prelude }
  // ⚠ CHECK: add "Yishtabach" to ALIASES
  if k("1") { if abridge { stanza(Y1A-TR, Y1A-HE) }
              else { stanza(Y1A-TR + " " + Y1B-TR, Y1A-HE + " " + Y1B-HE) } }
  if k("2") and not abridge { stanza("b’rachot v’hoda’ot, me’ata v’ad olam.",
    "בְּרָכוֹת וְהוֹדָאוֹת, מֵעַתָּה וְעַד עוֹלָם.") }
  if k("3") { seal("Baruch ata Adonai, El melech gadol batishbachot, El hahoda’ot, adon haniflaot, habocher b’shirei zimra, melech El chei ha’olamim.",
    "בָּרוּךְ אַתָּה יְיָ, אֵל מֶלֶךְ גָּדוֹל בַּתִּשְׁבָּחוֹת, אֵל הַהוֹדָאוֹת, אֲדוֹן הַנִּפְלָאוֹת, הַבּוֹחֵר בְּשִׁירֵי זִמְרָה, מֶלֶךְ אֵל חֵי הָעוֹלָמִים.") }

  // Hebrew opening; folio-of() reads <ss-xref> before <ss-unit>.
  if not compact { xref-anchor(id) }
  if not compact and k("1") { context {
    let s = "May Your " + nm() + " be praised forever — the God, the great and holy One, in heaven and on earth. For to You, our God and God of our ancestors, all this is fitting: song and praise, chant and melody, strength and reach, endurance, greatness and power, glory and splendor, holiness and majesty —"
    if join-k2 and k("2") { eng(translates: _ojoin, s + " blessings and thanksgivings, from now and forever.") } else { eng(translates: _o1, s) } } }
  if not compact and k("2") and not (join-k2 and k("1")) { eng(translates: _o2, "blessings and thanksgivings, from now and forever.") }
  let Y3-EN = "Blessed are You, Eternal One" + (if no-dash { ", " } else { " — " }) + "great in praises, God of thanksgiving, Source of wonders, who delights in songs of praise, life of all the worlds."
  if not compact and k("3") { if seal-note { engn(translates: _o3, Y3-EN,
    [Yishtabach seals the "verses of song." It heaps up fifteen words of praise — a number the tradition links to the fifteen Songs of Ascents (Psalms 120–134) and the fifteen steps of the Temple. Its last breath, _melech El chei ha'olamim_, "living God of all the worlds," carries us to the edge of Bar'chu.]) }
    else { eng(translates: _o3, Y3-EN) } }
}
#yishtabach()

#let psalm-100(
  sec: "P’sukei D’zimra",
  id: "psukei.psalm-100@shabbat-shacharit",
  title: "Psalm 100 · Mizmor l'Todah",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "מִזְמוֹר לְתוֹדָה", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  conditional([Not on Shabbat or festivals.])
  if k("1") { stanza("Mizmor l’toda. Hari’u la’Adonai kol ha’aretz.",
    "מִזְמוֹר לְתוֹדָה, הָרִיעוּ לַיְיָ כׇּל־הָאָרֶץ.") }
  if k("2") { stanza("Ivdu et Adonai b’simcha, bo’u l’fanav birnana.",
    "עִבְדוּ אֶת־יְיָ בְּשִׂמְחָה, בֹּאוּ לְפָנָיו בִּרְנָנָה.") }
  if k("3") { stanza("D’u ki Adonai hu Elohim, hu asanu v’lo anachnu, amo v’tzon mar’ito.",
    "דְּעוּ כִּי־יְיָ הוּא אֱלֹהִים, הוּא־עָשָׂנוּ וְלוֹ אֲנַחְנוּ, עַמּוֹ וְצֹאן מַרְעִיתוֹ.") }
  if k("4") { stanza("Bo’u sh’arav b’toda, chatzerotav bit’hila, hodu-lo barchu sh’mo.",
    "בֹּאוּ שְׁעָרָיו בְּתוֹדָה, חֲצֵרֹתָיו בִּתְהִלָּה, הוֹדוּ־לוֹ בָּרְכוּ שְׁמוֹ.") }
  if k("5") { sealn("Ki tov Adonai, l’olam chasdo, v’ad dor vador emunato.",
    "כִּי־טוֹב יְיָ, לְעוֹלָם חַסְדּוֹ, וְעַד־דֹּר וָדֹר אֱמוּנָתוֹ.") }
  if not compact and k("1") { eng("A psalm for the thanksgiving offering. Raise a shout to the One, all the earth.") }
  if not compact and k("2") { eng("Serve the One with joy; come before that Presence with song.") }
  if not compact and k("3") { eng("Know that the One is God — the One made us, and we are the One's own, the people and the flock of that pasture.") }
  if not compact and k("4") { eng("Enter those gates with thanks, those courts with praise; give thanks, bless that name.") }
  if not compact and k("5") { engn("For the One is good, whose love is forever, whose faithfulness endures through every generation.",
    [The psalm of the _todah_, the thanksgiving offering — which is why we leave it out on Shabbat and festivals, when the _todah_ was not brought.]) }
}
#psalm-100()

#let psalm-91(
  sec: "P’sukei D’zimra",
  id: "psukei.psalm-91@shabbat-shacharit",
  title: "Psalm 91",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
  sung: (),  // Wave B: keys whose line carries the Sung mark (core only; default = shipped bytes)
) = {
  let k(x) = only == none or x in only
  startprayer(title, "יֹשֵׁב בְּסֵתֶר עֶלְיוֹן", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  if k("1") { stanza("Yoshev b’seter elyon, b’tzel Shaddai yitlonan.",
    "יֹשֵׁב בְּסֵתֶר עֶלְיוֹן, בְּצֵל שַׁדַּי יִתְלוֹנָן.") }
  if k("2") { stanza("Omar la’Adonai machsi umtzudati, Elohai evtach-bo.",
    "אֹמַר לַיְיָ מַחְסִי וּמְצוּדָתִי, אֱלֹהַי אֶבְטַח־בּוֹ.") }
  if k("3") { stanza("Ki hu yatzilcha mipach yakush, midever havot.",
    "כִּי הוּא יַצִּילְךָ מִפַּח יָקוּשׁ, מִדֶּבֶר הַוּוֹת.") }
  if k("4") { stanza("B’evrato yasech lach, v’tachat k’nafav techseh, tzina v’sochera amito.",
    "בְּאֶבְרָתוֹ יָסֶךְ לָךְ וְתַחַת־כְּנָפָיו תֶּחְסֶה, צִנָּה וְסֹחֵרָה אֲמִתּוֹ.") }
  if k("5") { stanza("Lo-tira mipachad layla, mechetz ya’uf yomam.",
    "לֹא־תִירָא מִפַּחַד לָיְלָה, מֵחֵץ יָעוּף יוֹמָם.") }
  if k("6") { stanza("Midever ba’ofel yahaloch, miketev yashud tzohorayim.",
    "מִדֶּבֶר בָּאֹפֶל יַהֲלֹךְ, מִקֶּטֶב יָשׁוּד צׇהֳרָיִם.") }
  if k("7") { stanza("Yipol mitzidcha elef urvava miminecha, eilecha lo yigash.",
    "יִפֹּל מִצִּדְּךָ אֶלֶף וּרְבָבָה מִימִינֶךָ, אֵלֶיךָ לֹא יִגָּשׁ.") }
  if k("8") { stanza("Rak b’einecha tabit, v’shilumat r’sha’im tir’eh.",
    "רַק בְּעֵינֶיךָ תַבִּיט, וְשִׁלֻּמַת רְשָׁעִים תִּרְאֶה.") }
  if k("9") { stanza("Ki-ata Adonai machsi, elyon samta m’onecha.",
    "כִּי־אַתָּה יְיָ מַחְסִי, עֶלְיוֹן שַׂמְתָּ מְעוֹנֶךָ.") }
  if k("10") { stanza("Lo-t’uneh eilecha ra’a, v’nega lo-yikrav b’oholecha.",
    "לֹא־תְאֻנֶּה אֵלֶיךָ רָעָה, וְנֶגַע לֹא־יִקְרַב בְּאׇהֳלֶךָ.") }
  if k("11") { stanza("Ki mal’achav y’tzave-lach, lishmorcha b’chol d’rachecha.",
    "כִּי מַלְאָכָיו יְצַוֶּה־לָּךְ, לִשְׁמׇרְךָ בְּכׇל־דְּרָכֶיךָ.") }
  if k("12") { stanza("Al-kapayim yisa’uncha, pen-tigof ba’even raglecha.",
    "עַל־כַּפַּיִם יִשָּׂאוּנְךָ, פֶּן־תִּגֹּף בָּאֶבֶן רַגְלֶךָ.") }
  if k("13") { stanza("Al-shachal vafeten tidroch, tirmos k’fir v’tanin.",
    "עַל־שַׁחַל וָפֶתֶן תִּדְרֹךְ, תִּרְמֹס כְּפִיר וְתַנִּין.") }
  if k("14") { stanza("Ki vi chashak va’afaltehu, asagvehu ki-yada sh’mi.",
    "כִּי בִי חָשַׁק וַאֲפַלְּטֵהוּ, אֲשַׂגְּבֵהוּ כִּי־יָדַע שְׁמִי.") }
  if k("15") { stanza("Yikra’eni v’e’enehu, imo-anochi v’tzara, achaltzehu va’achabdehu.",
    "יִקְרָאֵנִי וְאֶעֱנֵהוּ עִמּוֹ־אָנֹכִי בְצָרָה, אֲחַלְּצֵהוּ וַאֲכַבְּדֵהוּ.") }
  if k("16") { sealn("Orech yamim asbi’ehu, v’ar’ehu bishu’ati.",
    "אֹרֶךְ יָמִים אַשְׂבִּיעֵהוּ, וְאַרְאֵהוּ בִּישׁוּעָתִי.") }

  // Hebrew opening; folio-of() reads <ss-xref> before <ss-unit>.
  if not compact { xref-anchor(id) }
  if not compact and k("1") { eng("Whoever dwells in the shelter of the Most High rests in the shadow of Shaddai.") }
  if not compact and k("2") { eng("I say of the One: my refuge and my stronghold, my God in whom I trust.") }
  if not compact and k("3") { eng("For the One saves you from the fowler's snare, from the devastating plague.") }
  if not compact and k("4") { eng("The One will cover you with those wings; beneath them you find refuge — that faithfulness is shield and armor.") }
  if not compact and k("5") { eng("You need not fear the terror of the night, nor the arrow that flies by day,") }
  if not compact and k("6") { eng("nor the plague that walks in darkness, nor the ruin that lays waste at noon.") }
  if not compact and k("7") { eng("A thousand may fall at your side, ten thousand at your right hand — it will not reach you.") }
  if not compact and k("8") { eng("You need only look with your own eyes to see how the wicked are repaid.") }
  if not compact and k("9") { eng("Because you made the One your refuge, the Most High your dwelling,") }
  if not compact and k("10") { eng("no harm will befall you, no plague come near your tent.") }
  if not compact and k("11") { eng("For the One will charge the angels to guard you on all your ways.") }
  if not compact and k("12") { eng("They will lift you in their hands, so you do not strike your foot against a stone.") }
  if not compact and k("13") { eng("You will tread on lion and viper, trample the young lion and the serpent.") }
  if not compact and k("14") { eng(translates: 1, "\"Because you are devoted to Me, I will deliver you; I will lift you high, for you know My name.") }
  if not compact and k("15") { eng(translates: 2, "When you call to Me, I will answer; I will be with you in trouble; I will rescue you and honor you.") }
  if not compact and k("16") { engn(translates: 3, "With long life I will satisfy you, and let you see the rescue I bring.\"",
    [A psalm of pure shelter — refuge, fortress, the wing you hide beneath. It is sung against fear by name: not the terror of the night, not the arrow by day. In many communities it is the psalm for hard nights and for accompanying the dead; here, in the sung path, it is a daily choice of trust over dread.]) }
}
#psalm-91()

#let psalm-92(
  sec: "P’sukei D’zimra",
  id: "psukei.psalm-92@shabbat-shacharit",
  title: "Psalm 92",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
  sung: (),  // Wave B: keys rendered at Hebrew weight 500 (core only; default = shipped bytes)
) = {
  let k(x) = only == none or x in only
  startprayer(title, "מִזְמוֹר שִׁיר לְיוֹם הַשַּׁבָּת", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  if k("1") { stanza("Mizmor shir l’yom haShabbat.",
    "מִזְמוֹר שִׁיר לְיוֹם הַשַּׁבָּת.", sung: "1" in sung) }
  if k("2") { stanza("Tov l’hodot la’Adonai, ulzamer l’shimcha elyon. L’hagid baboker chasdecha, ve’emunatcha baleilot. Alei-asor va’alei-navel, alei higayon b’chinor.",
    "טוֹב לְהֹדוֹת לַיְיָ, וּלְזַמֵּר לְשִׁמְךָ עֶלְיוֹן. לְהַגִּיד בַּבֹּקֶר חַסְדֶּךָ, וֶאֱמוּנָתְךָ בַּלֵּילוֹת. עֲלֵי־עָשׂוֹר וַעֲלֵי־נָבֶל, עֲלֵי הִגָּיוֹן בְּכִנּוֹר.", sung: "2" in sung) }
  if k("3") { stanza("Ki simachtani Adonai b’fo’olecha, b’ma’asei yadecha aranen. Mah gadlu ma’asecha Adonai, m’od amku machsh’votecha.",
    "כִּי שִׂמַּחְתַּנִי יְיָ בְּפׇעֳלֶךָ, בְּמַעֲשֵׂי יָדֶיךָ אֲרַנֵּן. מַה־גָּדְלוּ מַעֲשֶׂיךָ יְיָ, מְאֹד עָמְקוּ מַחְשְׁבֹתֶיךָ.", sung: "3" in sung) }
  if k("4") { stanza("Ish-ba’ar lo yeda, uch’sil lo-yavin et-zot. Bifroach r’sha’im k’mo-esev, vayatzitzu kol-po’alei aven, l’hishamdam adei-ad. V’ata marom l’olam Adonai. Ki hine oyvecha Adonai, ki-hine oyvecha yovedu, yitpardu kol-po’alei aven. Vatarem kir’em karni, baloti b’shemen ra’anan. Vatabet eini b’shurai, bakamim alai m’re’im tishma’na oznai.",
    "אִישׁ־בַּעַר לֹא יֵדָע, וּכְסִיל לֹא־יָבִין אֶת־זֹאת. בִּפְרֹחַ רְשָׁעִים כְּמוֹ־עֵשֶׂב וַיָּצִיצוּ כׇּל־פֹּעֲלֵי אָוֶן, לְהִשָּׁמְדָם עֲדֵי־עַד. וְאַתָּה מָרוֹם לְעֹלָם יְיָ. כִּי הִנֵּה אֹיְבֶיךָ יְיָ כִּי־הִנֵּה אֹיְבֶיךָ יֹאבֵדוּ, יִתְפָּרְדוּ כׇּל־פֹּעֲלֵי אָוֶן. וַתָּרֶם כִּרְאֵים קַרְנִי, בַּלֹּתִי בְּשֶׁמֶן רַעֲנָן. וַתַּבֵּט עֵינִי בְּשׁוּרָי בַּקָּמִים עָלַי מְרֵעִים תִּשְׁמַעְנָה אׇזְנָי.", label:"Recited", sung: "4" in sung) }
  if k("5") { stanza("Tzadik katamar yifrach, k’erez balvanon yisge. Sh’tulim b’veit Adonai, b’chatzrot Eloheinu yafrichu.",
    "צַדִּיק כַּתָּמָר יִפְרָח, כְּאֶרֶז בַּלְּבָנוֹן יִשְׂגֶּה. שְׁתוּלִים בְּבֵית יְיָ, בְּחַצְרוֹת אֱלֹהֵינוּ יַפְרִיחוּ.", sung: "5" in sung) }
  if k("6") { stanza("Od y’nuvun b’seiva, d’shenim v’ra’ananim yihyu. L’hagid ki-yashar Adonai, tzuri v’lo-avlata bo.",
    "עוֹד יְנוּבוּן בְּשֵׂיבָה, דְּשֵׁנִים וְרַעֲנַנִּים יִהְיוּ. לְהַגִּיד כִּי־יָשָׁר יְיָ, צוּרִי וְלֹא־עַוְלָתָה בּוֹ.", sung: "6" in sung) }

  // Hebrew opening; folio-of() reads <ss-xref> before <ss-unit>.
  if not compact { xref-anchor(id) }
  if not compact and k("1") { context eng(translates: (1, 2), "A psalm, a song for the day of Shabbat. It is good to give thanks to You, to sing to Your " + nm() + ", Most High — to tell of Your love in the morning and Your faithfulness through the nights, on the ten-stringed lute and the harp, to the murmuring of the lyre.") }
  if not compact and k("2") { eng(translates: 3, "You have gladdened me by what You have made; at the work of Your hands I sing for joy. How great are Your works — how deep beyond us are Your thoughts.") }
  if not compact and k("3") { eng(translates: 4, "A brutish person cannot know this, a fool cannot grasp it: though the wicked spring up like grass and all who do harm blossom, it is only to be destroyed forever — while You are exalted for all time. For look: those who set themselves against You, the ones who do harm, scatter and are undone.") }
  if not compact and k("4") { eng("You have lifted my strength high; I am anointed with fresh oil. My eyes have seen the fall of those who watched for me; my ears take in the fate of those who would rise against me.") }
  if not compact and (k("5") or k("6")) { engn(translates: (5, 6), "The just flourish like the date palm and grow tall like a cedar of Lebanon — planted in Your house, they blossom in the courtyards of our God. Even in old age they still bear fruit, staying full of sap and green — to declare that You are upright, my Rock, in whom there is no wrong.",
    [This is the only psalm in the whole book titled "for the day of Shabbat," and it was the very song
    the Levites sang in the Temple each Shabbat. The Sages noticed it never once names Shabbat, and
    taught that it points past the week itself toward "the day that is entirely Shabbat" — the world
    we rehearse each Shabbat.]) }
}
#psalm-92()

// ===================== PSALM 93 =====================
#let psalm-93(
  sec: "P’sukei D’zimra",
  id: "psukei.psalm-93@shabbat-shacharit",
  title: "Psalm 93 · Adonai Malach",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "יְיָ מָלָךְ", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  if k("1") { stanza("Adonai malach geut lavesh, lavesh Adonai oz hit’azar, af-tikon tevel bal-timot.",
    "יְיָ מָלָךְ גֵּאוּת לָבֵשׁ לָבֵשׁ יְיָ עֹז הִתְאַזָּר, אַף־תִּכּוֹן תֵּבֵל בַּל־תִּמּוֹט.") }
  if k("2") { stanza("Nachon kis’acha me’az, me’olam ata. Nasu n’harot Adonai, nasu n’harot kolam, yisu n’harot dochyam.",
    "נָכוֹן כִּסְאֲךָ מֵאָז, מֵעוֹלָם אָתָּה. נָשְׂאוּ נְהָרוֹת יְיָ נָשְׂאוּ נְהָרוֹת קוֹלָם, יִשְׂאוּ נְהָרוֹת דׇּכְיָם.") }
  if k("3") { stanza("Mikolot mayim rabim, adirim mishb’rei-yam, adir bamarom Adonai.",
    "מִקֹּלוֹת מַיִם רַבִּים אַדִּירִים מִשְׁבְּרֵי־יָם, אַדִּיר בַּמָּרוֹם יְיָ.") }
  if k("4") { stanza("Edotecha ne’emnu m’od, l’veitcha naava-kodesh, Adonai l’orech yamim.",
    "עֵדֹתֶיךָ נֶאֶמְנוּ מְאֹד לְבֵיתְךָ נַאֲוָה־קֹדֶשׁ, יְיָ לְאֹרֶךְ יָמִים.") }
  if not compact and k("1") { eng("The One reigns, robed in majesty; robed and girded in strength. The world stands firm; it will not be shaken.") }
  if not compact and k("2") { eng("Your throne stands firm from of old; from all eternity, You are. The rivers lift up — the rivers lift up their voice; the rivers lift up their roaring.") }
  if not compact and (k("3") or k("4")) { engn("Mightier than the thunder of great waters, mightier than the breakers of the sea, You are mighty on high. Your teachings are utterly trustworthy; holiness graces Your house for all the length of days.",
    [Short and surging, this psalm answers the flood: the waters lift their voice, yet mightier than
    the thunder of great waters is the Holy One on high. It is also the psalm of the sixth day, Friday —
    we sing the same crowning the world sang when it was first complete.]) }
}
#psalm-93()

#let psalm-84(
  sec: "P’sukei D’zimra",
  id: "psukei.psalm-84@shabbat-shacharit",
  title: "Psalm 84 · Mah Y'didot",
  unit: none,
  only: none,
  compact: false,
  lifeline: none,
) = {
  let k(x) = only == none or x in only
  startprayer(title, "מַה־יְּדִידוֹת", sec: sec, unit: unit, id: id)
  if lifeline != none { rubric(lifeline) }
  if k("1") { stanza("Lamnatzeach al-hagitit, livnei-Korach mizmor.",
    "לַמְנַצֵּחַ עַל־הַגִּתִּית, לִבְנֵי־קֹרַח מִזְמוֹר.") }
  if k("2") { stanza("Mah-y’didot mishk’notecha, Adonai tz’va’ot.",
    "מַה־יְּדִידוֹת מִשְׁכְּנוֹתֶיךָ יְיָ צְבָאוֹת.") }
  if k("3") { stanza("Nichs’fa v’gam-kalta nafshi l’chatzrot Adonai, libi uvsari y’ran’nu el El-chai.",
    "נִכְסְפָה וְגַם־כָּלְתָה נַפְשִׁי לְחַצְרוֹת יְיָ לִבִּי וּבְשָׂרִי, יְרַנְּנוּ אֶל אֵל־חָי.") }
  if k("4") { stanza("Gam-tzipor matz’a vayit udror ken lah asher-shata efrocheha, et-mizb’chotecha Adonai tz’va’ot, malki velohai.",
    "גַּם־צִפּוֹר מָצְאָה בַיִת וּדְרוֹר קֵן לָהּ אֲשֶׁר־שָׁתָה אֶפְרֹחֶיהָ אֶת־מִזְבְּחוֹתֶיךָ יְיָ צְבָאוֹת, מַלְכִּי וֵאלֹהָי.") }
  if k("5") { stanza("Ashrei yoshvei veitecha, od y’hal’lucha sela.",
    "אַשְׁרֵי יוֹשְׁבֵי בֵיתֶךָ, עוֹד יְהַלְלוּךָ סֶּלָה.") }
  if k("6") { stanza("Ashrei adam oz-lo vach, m’silot bilvavam.",
    "אַשְׁרֵי אָדָם עוֹז־לוֹ בָךְ, מְסִלּוֹת בִּלְבָבָם.") }
  if k("7") { stanza("Ovrei b’emek habacha ma’yan y’shituhu, gam-b’rachot ya’teh moreh.",
    "עֹבְרֵי בְּעֵמֶק הַבָּכָא מַעְיָן יְשִׁיתוּהוּ, גַּם־בְּרָכוֹת יַעְטֶה מוֹרֶה.") }
  if k("8") { stanza("Yelchu mechayil el-chayil, yera’eh el-Elohim b’Tziyon.",
    "יֵלְכוּ מֵחַיִל אֶל־חָיִל, יֵרָאֶה אֶל־אֱלֹהִים בְּצִיּוֹן.") }
  if k("9") { stanza("Adonai Elohim tz’va’ot shim’a t’filati, ha’azina Elohei Ya’akov sela.",
    "יְיָ אֱלֹהִים צְבָאוֹת שִׁמְעָה תְפִלָּתִי, הַאֲזִינָה אֱלֹהֵי יַעֲקֹב סֶלָה.") }
  if k("10") { stanza("Magineinu r’e Elohim, v’habet p’nei m’shichecha.",
    "מָגִנֵּנוּ רְאֵה אֱלֹהִים, וְהַבֵּט פְּנֵי מְשִׁיחֶךָ.") }
  if k("11") { stanza("Ki tov-yom bachatzerecha me’alef, bacharti histofef b’veit Elohai midur b’oholei-resha.",
    "כִּי טוֹב־יוֹם בַּחֲצֵרֶיךָ מֵאָלֶף בָּחַרְתִּי הִסְתּוֹפֵף בְּבֵית אֱלֹהַי, מִדּוּר בְּאׇהֳלֵי־רֶשַׁע.") }
  if k("12") { stanza("Ki shemesh umagen Adonai Elohim, chein v’chavod yiten Adonai, lo yimna-tov laholchim b’tamim.",
    "כִּי שֶׁמֶשׁ וּמָגֵן יְיָ אֱלֹהִים חֵן וְכָבוֹד יִתֵּן יְיָ, לֹא יִמְנַע־טוֹב לַהֹלְכִים בְּתָמִים.") }
  if k("13") { sealn("Adonai tz’va’ot, ashrei adam boteach bach.",
    "יְיָ צְבָאוֹת, אַשְׁרֵי אָדָם בֹּטֵחַ בָּךְ.") }
  if not compact and k("1") { eng("For the leader, on the gittit. Of the Korahites. A psalm.") }
  if not compact and k("2") { eng("How lovely is Your dwelling-place, Source of all being.") }
  if not compact and k("3") { eng("My soul longs, even faints, for the courts of the One; my heart and my flesh sing out to the living God.") }
  if not compact and k("4") { eng("Even the sparrow has found a home, the swallow a nest for her young — by Your altars, Source of all being, my Sovereign and my God.") }
  if not compact and k("5") { eng("Happy are those who dwell in Your house; they never stop praising You. Selah.") }
  if not compact and k("6") { eng("Happy are those whose strength is in You, the pilgrim roads set in their hearts.") }
  if not compact and k("7") { eng("Passing through the valley of tears, they make it a place of springs; the early rain wraps it in blessing.") }
  if not compact and k("8") { eng("They go from strength to strength, until each one appears before God in Zion.") }
  if not compact and k("9") { eng("Source of all being, hear my prayer; listen, God of Jacob. Selah.") }
  if not compact and k("10") { eng("Look upon our shield, O God; behold the face of Your anointed.") }
  if not compact and k("11") { eng("Better one day in Your courts than a thousand elsewhere; I would rather wait at the threshold of my God's house than dwell in the tents of wrong.") }
  if not compact and k("12") { eng("For the One is sun and shield, giving grace and glory, withholding no good thing from those who walk with integrity.") }
  if not compact and k("13") { engn("Source of all being — happy is the one who trusts in You.",
    [A pilgrim's song of longing for the sanctuary — its most beloved image is the sparrow who has found a nest by the altar, as if to say even the smallest, most overlooked life has a home in the presence of the One. Its turning point makes a promise about grief: those who pass through "the valley of tears" can make it a place of springs.]) }
}
#psalm-84()

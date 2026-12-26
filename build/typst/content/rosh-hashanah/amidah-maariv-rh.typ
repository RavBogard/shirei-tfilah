#import "../../book.typ": *
#import "../shared/amidah-fragments.typ": kdushat-hashem-hhd

// ============================================================================
// EREV MA'ARIV · THE FESTIVAL AMIDAH — Day of Remembrance (HANDOFF-MACHZOR-
// DRAFTING Wave 2, part 2). Transplanted from the morning silent Amidah
// (amidah-silent-rh.typ) with THREE ruled changes:
//   · Un'taneh Tokef is DROPPED — it belongs to the morning Kedushah only, never
//     Ma'ariv (trap #1 / RH-MIN-5).
//   · The 7th blessing is Shalom Rav (the evening peace-blessing body) rather
//     than Sim Shalom, sealed with the HHD oseh-hashalom seal (RH-MAAR-7).
//   · Section + AR-3 stems are evening-specific ("Ma'ariv · Amidah",
//     "emamidah." stem, @rh1-maariv) so nothing collides with the morning Amidah
//     under CHECK-G (the multi-service reuse rule).
// K'dushat HaShem still calls the SHARED kdushat-hashem-hhd() fragment (RH-DEF-2)
// and seals HaMelech HaKadosh; K'dushat HaYom (Yom HaZikaron) is the fixed
// festival middle blessing, identical across the day's services. Divine Name →
// house יְיָ.
// ============================================================================

// R-0803-512 (Daniel, 2026-08-24, READ-WAVE-2): Vatodi'einu MOVES to the back-matter
// addendum. Lifted out of the K'dushat HaYom flow as an exact slice of this file's own
// bytes and bound here; the addendum calls it. Not one character of the stanza, the
// translation or the teaching note changed. Its old seat carries a one-line reference,
// which also closes the folio-23 confusion Daniel named at the read (RN-4).
#let vatodieinu-rh() = [
#startprayer("Vatodi’einu", "וַתּוֹדִיעֵנוּ", sec: "Shabbat Additions",
  id: "addendum.vatodieinu@rh-shabbat")
// Vatodi'einu (MAAR-2 / RH-SHAB, Wave 6) — the havdalah folded into the Amidah,
// said ONLY when the festival night follows Shabbat (Day-2 Ma'ariv on Motzaei
// Shabbat). Bracketed alternate. Hebrew: Metsudah RH Ashkenaz, Maariv, Amidah 22
// (meteg stripped, Name -> house YY, choshech holam restored). English/translit -> gate #3.
// RH-1CD-12: Vatodi'einu is SECOND night only — the first night's eve is never
// motza'ei Shabbat (lo ADU rosh: Rosh Hashanah never falls on Sunday).
// R-0803-207 (2026-08-11): with Ma'ariv Day 2 cut, this second-night-only block is no
// longer reachable via a `night == 2` call (none remains) — it is surfaced here as a
// bracketed second-night insert in the day-1 render instead, since the day-1 service
// now serves both nights. Mechanism: the `night == 2` guard is dropped (render
// unconditionally); the rubric's own wording already reads as a second-night
// conditional ("When the second night... follows Shabbat"), so no rewording was
// needed — WAVE-M2H.
// R-0803-471(5): the condition rides on the line as a terse label; the block is retired.
#stanza("Vatodi’einu Adonai Eloheinu et mishp’tei tzidkecha, vat’lam’deinu la’asot chukei r’tzonecha, vatiten lanu Adonai Eloheinu mishpatim y’sharim v’torot emet, chukim umitzvot tovim, vatanchileinu z’manei sason umo’adei kodesh v’chagei n’dava, vatorisheinu k’dushat Shabbat uch’vod mo’ed vachagigat haregel, vatavdel Adonai Eloheinu bein kodesh l’chol, bein or l’choshech, bein Yisra’el la’amim, bein yom hash’vi’i l’sheshet y’mei hama’aseh, bein k’dushat Shabbat likdushat yom tov hivdalta, v’et yom hash’vi’i misheshet y’mei hama’aseh kidashta, hivdalta v’kidashta et am’cha Yisra’el bikdushatecha.",
  "וַתּוֹדִיעֵנוּ יְיָ אֱלֹהֵינוּ אֶת מִשְׁפְּטֵי צִדְקֶךָ, וַתְּלַמְּדֵנוּ לַעֲשׂוֹת חֻקֵּי רְצוֹנֶךָ, וַתִּתֶּן לָנוּ יְיָ אֱלֹהֵינוּ מִשְׁפָּטִים יְשָׁרִים וְתוֹרוֹת אֱמֶת, חֻקִּים וּמִצְוֹת טוֹבִים, וַתַּנְחִילֵנוּ זְמַנֵּי שָׂשׂוֹן וּמוֹעֲדֵי קֹדֶשׁ וְחַגֵּי נְדָבָה, וַתּוֹרִישֵׁנוּ קְדֻשַּׁת שַׁבָּת וּכְבוֹד מוֹעֵד וַחֲגִיגַת הָרֶגֶל, וַתַּבְדֵּל יְיָ אֱלֹהֵינוּ בֵּין קֹדֶשׁ לְחוֹל, בֵּין אוֹר לְחֹשֶׁךְ, בֵּין יִשְׂרָאֵל לָעַמִּים, בֵּין יוֹם הַשְּׁבִיעִי לְשֵׁשֶׁת יְמֵי הַמַּעֲשֶׂה, בֵּין קְדֻשַּׁת שַׁבָּת לִקְדֻשַּׁת יוֹם טוֹב הִבְדַּלְתָּ, וְאֶת יוֹם הַשְּׁבִיעִי מִשֵּׁשֶׁת יְמֵי הַמַּעֲשֶׂה קִדַּשְׁתָּ, הִבְדַּלְתָּ וְקִדַּשְׁתָּ אֶת עַמְּךָ יִשְׂרָאֵל בִּקְדֻשָּׁתֶךָ.",

  // Vayechulu already carries. The rubric above says the condition, but the rubric can
  // fall on the page before — the band travels with the block it governs, so a reader
  // who turns into the middle of Vatodi'einu can still see it is a branch.
  label: "Motza’ei Shabbat", cond: true)
#engn(translates: 1, "You made known to us, Eternal our God, the ways of Your justice, and taught us to carry out what Your will asks; You gave us upright laws and teachings of truth, good statutes and mitzvot; You gave us as our inheritance seasons of gladness, holy festivals, and freely-offered feasts, and handed down to us the holiness of Shabbat, the honor of the festival, and the joy of the pilgrimage. You set apart the holy from the ordinary, light from darkness, Israel from the peoples, the seventh day from the six days of making; You set apart the holiness of Shabbat from the holiness of the festival, and made the seventh day holy above the six days of making — setting apart and making holy Your people Israel in Your holiness.",
  [When the second night of Rosh Hashanah falls just after Shabbat, the evening Amidah folds Havdalah into the blessing of the day: before it names the festival, it names the seam we are crossing — from the holiness of Shabbat to the holiness of the festival, _bein kodesh l’kodesh_, "between holy and holy." Only then does "And You gave us … this Day of Remembrance" follow.])
#rubric([Return to K’dushat HaYom — p. #folio-of("emamidah.kdushat-hayom@rh1-maariv").])
]

#let amidah-maariv-rh(
  sec: "Amidah",
  stem: "emamidah.",
  occ: "@rh1-maariv",
  night: 1,
) = [
// shb(s) prints s on the FIRST night only — the only night of Rosh Hashanah that can
// be Shabbat (Day 1 falls Mon/Tue/Thu/Shabbat, so night 2 is never erev Shabbat).
#let shb(s) = if night == 1 { s } else { "" }
// R-0803-361 (amends R-0803-354, knowingly touching R-334's frozen line): the rail
// groups the Amidah into more than seven entries, so "these seven blessings" was
// false against the book's own map. The sentence rewords; the rail stays as built.
// R-0803-458(7) (Daniel, 2026-08-18): THE LINE GOES. R-0803-389's redundancy ban ("never
// repeat what the page already shows") reaches this sentence and always did: the page's own
// lockup says Amidah, the rail's current tab says AMIDAH, and the unit under it is named
// deleted only its tail clause ("each at our own pace") and left the half its own parent
// ruling bans. Daniel, on renders: "there is still the stupid line ... i thought we got rid
// of ALL of these lines everywhere."

// ===================== OPENING · Adonai s'fatai =====================
// R-0803-196 (2026-08-11): heading "We Open Our Lips" → "Adonai S'fatai" per ruling Q-3 ("just have
// it be 'Adonai S'fatai'"); the literal-translation English line is dropped as redundant with the
// heading (the unit is a label, not a translation). unit: override keeps the manifest lookup on
#startprayer("Adonai S’fatai", "אֲדֹנָי שְׂפָתַי", sec: sec, unit: "The Amidah", id: stem + "the-silent-amidah" + occ)
#stanza("Adonai, s’fatai tiftach, ufi yagid t’hilatecha.",
  "אֲדֹנָי, שְׂפָתַי תִּפְתָּח, וּפִי יַגִּיד תְּהִלָּתֶךָ.")
// R-0803-394(6), landed at last: the missing translation. The line is MOVED, not composed —
// these are the Shabbat volume's own bytes (content/shabbat/amidah-silent.typ:11), so the
// two books say the verse the same way.
#eng(translates: 1, "Adonai, open my lips, that my mouth may declare Your praise.")

// ===================== 1 · AVOT V'IMAHOT (+ Zochreinu) =====================
// R-0803-196 (2026-08-11): English label "Our Fathers and Mothers" → "Avot v'Imahot" (heading only, like G'vurot) per ruling — WAVE-M1.
#startprayer("Imahot v’Avot", "אִמָּהוֹת וְאָבוֹת", sec: sec, id: stem + "avot-vimahot" + occ)
#stanza("Baruch ata Adonai, Eloheinu ve’lohei imoteinu va’avoteinu,",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ,")
#stanza("Elohei Sara, Elohei Rivka, Elohei Le’a, ve’lohei Rachel, Elohei Bilha, ve’lohei Zilpa;",
  "אֱלֹהֵי שָׂרָה, אֱלֹהֵי רִבְקָה, אֱלֹהֵי לֵאָה, וֵאלֹהֵי רָחֵל, אֱלֹהֵי בִּלְהָה, וֵאלֹהֵי זִלְפָּה;")
#stanza("Elohei Avraham, Elohei Yitzchak, ve’lohei Ya’akov.",
  "אֱלֹהֵי אַבְרָהָם, אֱלֹהֵי יִצְחָק, וֵאלֹהֵי יַעֲקֹב.")
#stanza("Ha’El hagadol hagibor v’hanora, El elyon, gomel chasadim tovim, v’koneh hakol, v’zocher chasdei imahot v’avot, umevi go’el livnei v’neihem l’ma’an sh’mo b’ahava.",
  "הָאֵל הַגָּדוֹל הַגִּבּוֹר וְהַנּוֹרָא, אֵל עֶלְיוֹן, גּוֹמֵל חֲסָדִים טוֹבִים, וְקוֹנֵה הַכֹּל, וְזוֹכֵר חַסְדֵי אִמָּהוֹת וְאָבוֹת, וּמֵבִיא גוֹאֵל לִבְנֵי בְנֵיהֶם לְמַעַן שְׁמוֹ בְּאַהֲבָה.")
// HHD insert 1 — Zochreinu (after the ha-El ha-gadol line):
#stanza("Zochreinu l’chayim, melech chafetz bachayim, v’chotveinu b’sefer hachayim, l’ma’ancha Elohim chayim.",
  "זָכְרֵנוּ לְחַיִּים, מֶלֶךְ חָפֵץ בַּחַיִּים, וְכָתְבֵנוּ בְּסֵפֶר הַחַיִּים, לְמַעַנְךָ אֱלֹהִים חַיִּים.", label: "Ten Days of Awe", cond: true)
#chatimah("Melech ozer umoshi’a umagen. Baruch ata Adonai, ezrat Sara umagen Avraham.",
  "מֶלֶךְ עוֹזֵר וּמוֹשִׁיעַ וּמָגֵן. בָּרוּךְ אַתָּה יְיָ, עֶזְרַת שָׂרָה וּמָגֵן אַבְרָהָם.")
#eng(translates: (1, 3), "Blessed are You, Eternal our God, God of our ancestors — God of Sarah, God of Rebecca, God of Leah, God of Rachel, God of Bilhah, and God of Zilpah; God of Abraham, God of Isaac, and God of Jacob.")
// variant: 'redemption' for go'el — de-messianizing kept + disclosed per R-0803-316, same ruled move as ben Yishai (lcha-dodi.typ:44).
#eng(translates: 4, "Great, mighty, and awesome God, God Most High, who acts with love, who creates all, who remembers the faithfulness of our ancestors, and who lovingly brings redemption to their children’s children for the sake of Your Name.")
#eng(translates: 5, "Remember us for life, You who delight in life, and write us in the Book of Life — for Your own sake, Source of life.")
#engn(translates: 6, "You are our help, our rescue, our shield. Blessed are You, Eternal One, help of Sarah and shield of Abraham.",

  // of 2026-08-18 did not carry it): "handmaids" for "the enslaved women", the four sons
  // NAMED, and the trailing sentence cut.
  [We name six mothers, not four — reclaiming Bilhah and Zilpah, the handmaids (Genesis 30),
  whose sons Dan, Naphtali, Gad and Asher became four of the twelve tribes, and whom the
  tradition long left unnamed. As handmaids they stood a rung lower in the household —
  wives of secondary status — and it is that standing, not their motherhood, that kept the
  traditional list at four. And already, in the year’s first blessing, the day’s refrain
  begins: _remember us for life_.])

// ===================== 2 · G'VUROT (+ Mi chamocha av harachamim) =====================
// R-0803-491(2) (Daniel, 2026-08-20) — THE THREE NAMED BRACHOT TAKE FRESH PAGES.
// E2 of the gathering sitting: G'vurot, K'dushat HaShem and K'dushat HaYom each begin
// their own page, in ALL THREE machzor Amidahs (amidah-silent-rh.typ's function serves
// rh-shacharit AND rh1-mincha; amidah-maariv-rh.typ carries rh1-maariv). The three named
// brachot ONLY — no other bracha in the Amidah gains a break. The mechanism is
// startprayer's `newpage:` (a weak pagebreak, so nothing is inserted when the bracha
// already starts a page), NOT the manifest's `_spread` verso pin: R-0803-472(8) cleared
// every `true` in that dict, and this is a page break, not a spread opening.
//
// AND IT CLOSES THE G'VUROT SPLIT BY CONSTRUCTION. G'vurot split mid-unit across a leaf
// turn in all three Amidahs (folio 17->18, 82->83, 164->165). R-0803-492(2) deferred a
// standalone fix for it; that deferred item DISSOLVES into this ruling's execution — there
// is no second fix, and the dissolution is verified by measurement at all three sites.
#startprayer("G’vurot", "גְּבוּרוֹת", sec: sec, id: stem + "gvurot" + occ, newpage: true)
// R-0803-471(9) (Daniel, 2026-08-18): MORID HATAL IS FOLDED IN. It was set apart behind a
// gold hairline as though the reader had a choice to make; on Rosh Hashanah there is no other
// branch. The two words now read straight through in the paragraph they belong to, which is
// what the tradition does with an insertion. Daniel ruled the fold explicitly, on the record,
// because it moves a sacred string rather than a wrapper.
// AND IT FITS THAT PAGE — the second half of census item 1, derived not stated.
// The fresh page alone did not close the G'vurot split; it moved it. Measured with the
// fresh page in place and nothing else: G'vurot ran TWO pages in all three Amidahs, the
// second carrying only this chatimah's English, 245 characters, alone. That is the same
// tear one page further on, and the same single-block page §1 clears at Aleinu, Adon Olam
// and Havdalah. So the same primitive closes it: R-0803-205's — set block/par spacing
// only, existing primitives, nothing in book.typ touched, not one word of text changed.
// Bisected at this tree, both machzor files at once: the unit fits ONE page at 10pt and
// not at 11pt, so 9pt is taken, one step of margin below the threshold. -1 page per
// Amidah, three Amidahs, 205pp -> 202pp. NOW the split is closed at all three sites.
#[
#set block(spacing: 9pt)
#set par(spacing: 9pt)
#stanza("Ata gibor l’olam Adonai, m’chayeh hakol/meitim ata, rav l’hoshi’a. Morid hatal.",
  "אַתָּה גִּבּוֹר לְעוֹלָם אֲדֹנָי, מְחַיֵּה הַכֹּל/מֵתִים אַתָּה, רַב לְהוֹשִׁיעַ. מוֹרִיד הַטָּל.")
#stanza("M’chalkel chayim b’chesed, m’chayeh hakol/meitim b’rachamim rabim, somech nof’lim, v’rofe cholim, umatir asurim, umkayem emunato lishenei afar. Mi chamocha ba’al g’vurot, umi domeh lach, melech memit umchayeh umatzmiach y’shu’a.",
  "מְכַלְכֵּל חַיִּים בְּחֶסֶד, מְחַיֵּה הַכֹּל/מֵתִים בְּרַחֲמִים רַבִּים, סוֹמֵךְ נוֹפְלִים, וְרוֹפֵא חוֹלִים, וּמַתִּיר אֲסוּרִים, וּמְקַיֵּם אֱמוּנָתוֹ לִישֵׁנֵי עָפָר. מִי כָמוֹךָ בַּעַל גְּבוּרוֹת, וּמִי דּוֹמֶה לָּךְ, מֶלֶךְ מֵמִית וּמְחַיֶּה וּמַצְמִיחַ יְשׁוּעָה.")
// R-0803-189 (2026-08-11): English interleaved under the Hebrew paragraph it translates — WAVE-M1.
// R-0803-471(9): the dew clause travels with the words it translates — the seasonal()
// wrapper carried this English and the fold retired the wrapper.
#eng(translates: (1, 2), "You are forever mighty; You give life to all / revive the dead, and Your saving power is great. You cause the dew to fall. You sustain the living with love, giving life to all / reviving the dead with great compassion; You hold up the falling, heal the sick, free the captive, and keep faith with those who sleep in the dust.")
// HHD insert 2 — Mi chamocha av harachamim (before v'ne'eman):
#stanza("Mi chamocha av harachamim, zocher y’tzurav l’chayim b’rachamim.",
  "מִי כָמוֹךָ אַב הָרַחֲמִים, זוֹכֵר יְצוּרָיו לְחַיִּים בְּרַחֲמִים.", label: "Ten Days of Awe", cond: true)
// R-0803-189 (2026-08-11): English interleaved under the Hebrew paragraph it translates — WAVE-M1.
#eng(translates: 3, "Who is like You, Source of mercy, who in compassion remembers Your creatures for life?")
#chatimah("V’ne’eman ata l’hachayot hakol/meitim. Baruch ata Adonai, m’chayeh hakol/hameitim.",
  "וְנֶאֱמָן אַתָּה לְהַחֲיוֹת הַכֹּל/מֵתִים. בָּרוּךְ אַתָּה יְיָ, מְחַיֵּה הַכֹּל/הַמֵּתִים.")
// R-0803-189 (2026-08-11): chatimah's English kept directly under the chatimah (interleave) — WAVE-M1.
#engn(translates: 4, "Who is like You, Source of all power? Who can compare — You who bring death and life, and make rescue blossom? You are faithful to give life to all / to revive the dead. Blessed are You, Eternal One, who gives life to all / who revives the dead.",
  [This machzor prints both, side by side — מְחַיֵּה הַכֹּל / מֵתִים, "who gives life to all," "who
  revives the dead." Pray whichever speaks to you. On the Days of Awe we add a line to the
  everyday plea: _av harachamim_ — the Source of mercy — degendered here to the tenderness itself,
  remembering every creature for life.])
]

// ===================== 3 · K'DUSHAT HASHEM (+ Uv'chein + HaMelech HaKadosh) ===
#startprayer("K’dushat HaShem", "קְדֻשַּׁת הַשֵּׁם", sec: sec, id: stem + "kdushat-hashem" + occ, newpage: true)
#stanza("Ata kadosh v’shimcha kadosh, ukdoshim b’chol yom y’hal’lucha sela.",
  "אַתָּה קָדוֹשׁ וְשִׁמְךָ קָדוֹשׁ, וּקְדוֹשִׁים בְּכָל יוֹם יְהַלְלוּךָ סֶּלָה.")
#eng(translates: 1, "You are holy, and Your Name is holy, and those who seek holiness praise You every day.")

// Uv'chein — the three coronation paragraphs, inside K'dushat HaShem, before the seal:
#submark("Uv’chein", id: stem + "uvchein" + occ, sec: sec)
#stanza("Uvchein ten pachd’cha Adonai Eloheinu al kol ma’asecha, v’eimat’cha al kol ma shebarata. V’yira’ucha kol hama’asim v’yishtachavu l’fanecha kol hab’ru’im, v’ye’asu chulam aguda achat la’asot r’tzon’cha b’levav shalem. K’mo sheyadanu Adonai Eloheinu shehashilton l’fanecha, oz b’yad’cha ugvura biminecha, v’shimcha nora al kol ma shebarata.",
  "וּבְכֵן תֵּן פַּחְדְּךָ יְיָ אֱלֹהֵינוּ עַל כָּל מַעֲשֶׂיךָ, וְאֵימָתְךָ עַל כָּל מַה שֶּׁבָּרָאתָ. וְיִירָאוּךָ כָּל הַמַּעֲשִׂים וְיִשְׁתַּחֲווּ לְפָנֶיךָ כָּל הַבְּרוּאִים, וְיֵעָשׂוּ כֻלָּם אֲגֻדָּה אֶחָת לַעֲשׂוֹת רְצוֹנְךָ בְּלֵבָב שָׁלֵם. כְּמוֹ שֶׁיָּדַעְנוּ יְיָ אֱלֹהֵינוּ שֶׁהַשִּׁלְטוֹן לְפָנֶיךָ, עֹז בְּיָדְךָ וּגְבוּרָה בִּימִינֶךָ, וְשִׁמְךָ נוֹרָא עַל כָּל מַה שֶּׁבָּרָאתָ.")
// R-0803-189 (2026-08-11): English interleaved under the Hebrew paragraph it translates — WAVE-M1.
#eng(translates: 1, "And so: set the awe of You, Eternal our God, over all You have made, and the awe of You over all You have created — that every made thing hold You in awe and all creatures bow before You, and that they all become one company, to do Your will with a whole heart. For we know, Eternal our God, that the governing is Yours: strength in Your hand and power in Your right hand, and Your Name is awesome over all You have made.")
// R-0803-507(1) (Daniel, 2026-08-21) — THE PAIR IS BOUND, AND THE PAGE IS PAID FOR.
// Uv'chein's second paragraph ended a page and its English began the next, stranding
// 304 characters of translation past the leaf turn at THREE printed sites — this text
// is one English paragraph living in two source files (evening Amidah and silent
// Amidah), printed at phys 25→26, 90→91 and 171→172 of the machzor. One fix closes
// all three. `keeptail` is book.typ's own keep-together primitive, so no character of
// Hebrew, transliteration or English changes; what changes is the page count, and
// Daniel spent it knowingly. Measured ALONE this bind costs the machzor +3 (206 →
// 209); measured together with the Kdushat HaYom bind below, the two cost +3 TOGETHER,
// not +5 — they move the same leaf turns. Prices do not add; see the return.
#keeptail[
#stanza("Uvchein ten kavod Adonai l’amecha, t’hila lire’echa v’tikva tova l’dor’shecha ufitchon peh lamyachalim lach. Simcha l’artzecha v’sason l’irecha, utzmichat keren l’David avdecha va’arichat ner l’ven Yishai m’shichecha, bimheira v’yameinu.",
  "וּבְכֵן תֵּן כָּבוֹד יְיָ לְעַמֶּךָ, תְּהִלָּה לִירֵאֶיךָ וְתִקְוָה טוֹבָה לְדוֹרְשֶׁיךָ וּפִתְחוֹן פֶּה לַמְיַחֲלִים לָךְ. שִׂמְחָה לְאַרְצֶךָ וְשָׂשׂוֹן לְעִירֶךָ, וּצְמִיחַת קֶרֶן לְדָוִד עַבְדֶּךָ וַעֲרִיכַת נֵר לְבֶן יִשַׁי מְשִׁיחֶךָ, בִּמְהֵרָה בְיָמֵינוּ.")
// R-0803-189 (2026-08-11): English interleaved under the Hebrew paragraph it translates — WAVE-M1.
#engn(translates: 2, "And so: give honor, Eternal One, to Your people, praise to those who hold You in awe and good hope to those who seek You, and an open mouth to those who wait for You — joy to Your land and gladness to Your city, and the flowering of new strength for the line of David Your servant, soon, in our own days.",
  [The Hebrew closes this paragraph with _va’arichat ner l’ven Yishai m’shichecha_ — "and the
  setting of a lamp for the son of Jesse, Your anointed" — a prayer for the Davidic messiah. The
  Hebrew is printed whole; the English lets that clause fall away, keeping the flowering of
  David’s line and the hope it carries. This follows long-standing Reform practice: what we pray
  for here is a mended world, not a restored throne.])
]


#stanza("Uvchein tzadikim yir’u v’yismachu, visharim ya’alozu, vachasidim b’rina yagilu, v’olata tikpotz piha, v’chol harish’a kula k’ashan tichleh, ki ta’avir memshelet zadon min ha’aretz.",
  "וּבְכֵן צַדִּיקִים יִרְאוּ וְיִשְׂמָחוּ, וִישָׁרִים יַעֲלֹזוּ, וַחֲסִידִים בְּרִנָּה יָגִילוּ, וְעוֹלָתָה תִּקְפָּץ פִּיהָ, וְכָל הָרִשְׁעָה כֻּלָּהּ כְּעָשָׁן תִּכְלֶה, כִּי תַעֲבִיר מֶמְשֶׁלֶת זָדוֹן מִן הָאָרֶץ.")
#keeptail[
#stanza("V’timloch ata Adonai l’vadecha al kol ma’asecha, b’har Tziyon mishkan k’vodecha, uvirushalayim ir kodshecha, kakatuv b’divrei kodshecha: yimloch Adonai l’olam, Elohayich Tziyon l’dor vador, hal’luyah.",
  "וְתִמְלוֹךְ אַתָּה יְיָ לְבַדֶּךָ עַל כָּל מַעֲשֶׂיךָ, בְּהַר צִיּוֹן מִשְׁכַּן כְּבוֹדֶךָ, וּבִירוּשָׁלַיִם עִיר קָדְשֶׁךָ, כַּכָּתוּב בְּדִבְרֵי קָדְשֶׁךָ: יִמְלֹךְ יְיָ לְעוֹלָם, אֱלֹהַיִךְ צִיּוֹן לְדֹר וָדֹר, הַלְלוּיָהּ.")
// R-0803-189 (2026-08-11): this English covers Uv'chein 3 + V'timloch together — kept under V'timloch (interleave) — WAVE-M1.
#engn(translates: (3, 4), "And so: the just will see and be glad, the upright will rejoice, the faithful will delight in song — and wrongdoing will shut its mouth, and all wickedness will vanish like smoke, when You clear the rule of arrogance from the earth. And You alone, Eternal One, will be the Oneness over all You have made, on Mount Zion, the dwelling of Your glory, and in Yerushalayim, Your holy city — as it is written: The Eternal will reign forever, your God, O Zion, from generation to generation. Halleluyah.",
  [The three _Uv’chein_ paragraphs are among the oldest strata of the High Holy Day Amidah. They move from awe (all creation), to hope (a scattered people), to a mended world — and only then to the One, alone, over all of it. The Hebrew _v’timloch_ is a verb of reigning; the English on this page says _will be the Oneness_, because what the paragraphs actually describe is not a throne being taken but a world arriving at one answer. Read on the day the tradition calls the coronation of the world, they picture a oneness no one is forced into: creation becomes _one company_ that chooses it.])
]

// K'dushat HaShem seal-lead (Isa 5:16) — shared fragment so morning + evening
// can't diverge (RH-DEF-2). Stands between V'timloch above and the seal below.
#kdushat-hashem-hhd()

// The seal — HaMelech HaKadosh (RQ1 / D6):
#chatimah("Baruch ata Adonai, haMelech haKadosh.",
  "בָּרוּךְ אַתָּה יְיָ, הַמֶּלֶךְ הַקָּדוֹשׁ.")
#engn(translates: 6, "Blessed are You, Eternal One, the holy Sovereign.",
  [For most of the year this blessing seals "the holy God." From Rosh Hashanah through Yom Kippur
  the tradition changes one word — "the holy Sovereign" — the one change to a blessing’s seal that the tradition treats as required: forget it, and one begins the Amidah again. This
  book adopts it as the Rosh Hashanah default.])

// Un'taneh Tokef is DELIBERATELY OMITTED here — at Ma'ariv it has no place
// (trap #1 / RH-MIN-5); it belongs only to the morning Kedushah.

// ===================== 4 · K'DUSHAT HAYOM · Yom HaZikaron =====================
#startprayer("K’dushat HaYom", "קְדֻשַּׁת הַיּוֹם", sec: sec, id: stem + "kdushat-hayom" + occ, newpage: true)
#stanza("Ata v’chartanu mikol ha’amim, ahavta otanu v’ratzita banu, v’romamtanu mikol hal’shonot, v’kidashtanu b’mitzvotecha, v’keiravtanu malkeinu la’avodatecha, v’shimcha hagadol v’hakadosh aleinu karata.",
  "אַתָּה בְחַרְתָּנוּ מִכָּל הָעַמִּים. אָהַבְתָּ אוֹתָנוּ וְרָצִיתָ בָּנוּ. וְרוֹמַמְתָּנוּ מִכָּל הַלְּשׁוֹנוֹת. וְקִדַּשְׁתָּנוּ בְּמִצְוֹתֶיךָ. וְקֵרַבְתָּנוּ מַלְכֵּנוּ לַעֲבוֹדָתֶךָ. וְשִׁמְךָ הַגָּדוֹל וְהַקָּדוֹשׁ עָלֵינוּ קָרָאתָ.")
// R-0803-189 (2026-08-11): English interleaved under the Hebrew paragraph it translates — WAVE-M1.
#engn(translates: 1, "You chose us from among all peoples, and loved us, and wanted us; You lifted us up among all tongues and made us holy through Your mitzvot, and drew us near to Your service, and called Your great and holy Name over us.",
  [#emph[Romamtanu mikol hal’shonot] is comparative in the Hebrew — lifted up *from among* all tongues, and, read the other way, *above* them. This book translates the first reading and not the second: chosenness here is a calling, not a rank. On the language of chosenness, see also the note at the Torah blessing, page #folio-of("torah.blessing-before-the-torah@rh-shacharit").])
#rubric([Motza’ei Shabbat: Vatodi’einu is at the back — p. #folio-of("addendum.vatodieinu@rh-shabbat").])

#stanza("Vatiten lanu Adonai Eloheinu b’ahava " + shb("(et yom haShabbat hazeh v’) ") + "et yom haZikaron hazeh, yom " + shb("(zichron) ") + "t’ru’a " + shb("(b’ahava) ") + "mikra kodesh, zecher litzi’at Mitzrayim.",
  "וַתִּתֶּן לָנוּ יְיָ אֱלֹהֵינוּ בְּאַהֲבָה " + shb("(אֶת יוֹם הַשַּׁבָּת הַזֶּה וְ) ") + "אֶת יוֹם הַזִּכָּרוֹן הַזֶּה, יוֹם " + shb("(זִכְרוֹן) ") + "תְּרוּעָה " + shb("(בְּאַהֲבָה) ") + "מִקְרָא קֹדֶשׁ, זֵכֶר לִיצִיאַת מִצְרָיִם.")
// R-0803-189 (2026-08-11): English interleaved under the Hebrew paragraph it translates — WAVE-M1.
#engn(translates: 2, "And You gave us, Eternal our God, in love " + shb("(this Shabbat day and) ") + "this Day of Remembrance — a day of " + shb("(the remembrance of) ") + "the shofar-blast" + shb(" (in love)") + ", a holy calling, a remembrance of the going-out from Egypt.",
  [On a festival night that follows Shabbat the separation is not said over a cup at all — it is folded into the Amidah’s blessing for the day, so the room crosses out of Shabbat inside the prayer it is already standing in.])
// R-0803-507(2) (Daniel, 2026-08-21) — THE PAIR IS BOUND, AND THE PAGE IS PAID FOR.
// Ya'aleh V'yavo's Hebrew ended phys 30 and its 693 characters of English began phys
// 31: the largest ordinary severance in the corpus, and the one a reader is most
// likely to be mid-sentence in when the leaf turns. Bound with `keeptail`, book.typ's
// own keep-together primitive — not one character of text moves. Measured ALONE the
// bind costs +2; measured on top of the uvchein bind it costs NOTHING, because the
// leaf turn it needed had already moved. The evening Amidah is the flagged site; the
// silent Amidah's copy of this text does not sever and is left exactly as it stands.
#keeptail[
#stanza("Eloheinu ve’lohei imoteinu va’avoteinu, ya’aleh v’yavo v’yagia v’yera’eh v’yeratzeh v’yishama v’yipaked v’yizacher zichroneinu ufikdoneinu, v’zichron imoteinu va’avoteinu, v’zichron mashiach ben David avdecha, v’zichron Yerushalayim ir kodshecha, v’zichron kol am’cha beit Yisra’el l’fanecha, lifleita l’tova, l’chein ulchesed ulrachamim, l’chayim ulshalom b’yom haZikaron hazeh. Zochreinu Adonai Eloheinu bo l’tova, ufokdeinu vo livracha, v’hoshi’einu vo l’chayim. Uvidvar y’shu’a v’rachamim chus v’chaneinu, v’rachem aleinu v’hoshi’einu. Ki eilecha eineinu, ki El melech chanun v’rachum ata.",
  "אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, יַעֲלֶה וְיָבֹא וְיַגִּיעַ וְיֵרָאֶה וְיֵרָצֶה וְיִשָּׁמַע וְיִפָּקֵד וְיִזָּכֵר זִכְרוֹנֵנוּ וּפִקְדוֹנֵנוּ, וְזִכְרוֹן אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, וְזִכְרוֹן מָשִׁיחַ בֶּן דָּוִד עַבְדֶּךָ, וְזִכְרוֹן יְרוּשָׁלַיִם עִיר קָדְשֶׁךָ, וְזִכְרוֹן כָּל עַמְּךָ בֵּית יִשְׂרָאֵל לְפָנֶיךָ, לִפְלֵיטָה לְטוֹבָה, לְחֵן וּלְחֶסֶד וּלְרַחֲמִים, לְחַיִּים וּלְשָׁלוֹם בְּיוֹם הַזִּכָּרוֹן הַזֶּה. זָכְרֵנוּ יְיָ אֱלֹהֵינוּ בּוֹ לְטוֹבָה, וּפָקְדֵנוּ בוֹ לִבְרָכָה, וְהוֹשִׁיעֵנוּ בוֹ לְחַיִּים. וּבִדְבַר יְשׁוּעָה וְרַחֲמִים חוּס וְחָנֵּנוּ, וְרַחֵם עָלֵינוּ וְהוֹשִׁיעֵנוּ, כִּי אֵלֶיךָ עֵינֵינוּ, כִּי אֵל מֶלֶךְ חַנּוּן וְרַחוּם אָתָּה.")
// R-0803-189 (2026-08-11): English interleaved under the Hebrew paragraph it translates — WAVE-M1.
#eng(translates: 3, "Our God and God of our ancestors: may there rise and come, reach and be seen, be wanted and heard, counted and remembered — the remembrance of us and of our ancestors, and the remembrance of the anointed one of the house of David Your servant, and the remembrance of Yerushalayim Your holy city, and of all Your people the house of Israel — for deliverance and good, for grace and love and mercy, for life and peace, on this Day of Remembrance. Remember us on it for good; take account of us for blessing; save us for life. And with a word of rescue and mercy, spare us and be gracious to us; have compassion on us and save us. For our eyes are turned to You — You are God, gracious and merciful.")
]

#stanza("Eloheinu ve’lohei imoteinu va’avoteinu, m’loch al kol ha’olam kulo bichvodecha, v’hinasei al kol ha’aretz bikarecha, v’hofa bahadar g’on uzecha al kol yoshvei tevel artzecha. V’yeda kol pa’ul ki ata f’alto, v’yavin kol y’tzur ki ata y’tzarto, v’yomar kol asher n’shama v’apo: Adonai Elohei Yisra’el melech, umalchuto bakol mashala.",
  "אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ, מְלוֹךְ עַל כָּל הָעוֹלָם כֻּלּוֹ בִּכְבוֹדֶךָ, וְהִנָּשֵׂא עַל כָּל הָאָרֶץ בִּיקָרֶךָ, וְהוֹפַע בַּהֲדַר גְּאוֹן עֻזֶּךָ עַל כָּל יוֹשְׁבֵי תֵבֵל אַרְצֶךָ. וְיֵדַע כָּל פָּעוּל כִּי אַתָּה פְעַלְתּוֹ, וְיָבִין כָּל יְצוּר כִּי אַתָּה יְצַרְתּוֹ, וְיֹאמַר כֹּל אֲשֶׁר נְשָׁמָה בְאַפּוֹ: יְיָ אֱלֹהֵי יִשְׂרָאֵל מֶלֶךְ, וּמַלְכוּתוֹ בַּכֹּל מָשָׁלָה.")
// R-0803-189 (2026-08-11): English interleaved under the Hebrew paragraph it translates — WAVE-M1.
#eng(translates: 4, "Our God and God of our ancestors: let Your glory fill all the world; be lifted up over all the earth in Your splendor; shine out in the majesty of Your strength over all who dwell on the earth You made — and let every made thing know that You made it, and every creature understand that You formed it, and all that breathes say: HaShem, God of Israel, is One, and that Oneness holds all things.")
// R-0803-458(8): the notation note becomes a footnote on the line it describes.
#stanza("" + shb("(Eloheinu ve’lohei imoteinu va’avoteinu r’tzeh vimnuchateinu.) ") + "Kad’sheinu b’mitzvotecha v’ten chelkeinu b’toratecha, sab’einu mituvecha v’samcheinu bishu’atecha, " + shb("(v’hanchileinu Adonai Eloheinu b’ahava uvratzon Shabbat kodshecha, v’yanuchu vo Yisra’el m’kad’shei sh’mecha,) ") + "v’taher libeinu l’ovd’cha be’emet, ki ata Elohim emet, ud’varcha emet v’kayam la’ad.",
  "" + shb("(אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ רְצֵה בִמְנוּחָתֵנוּ.) ") + "קַדְּשֵׁנוּ בְּמִצְוֹתֶיךָ וְתֵן חֶלְקֵנוּ בְּתוֹרָתֶךָ, שַׂבְּעֵנוּ מִטּוּבֶךָ וְשַׂמְּחֵנוּ בִּישׁוּעָתֶךָ, " + shb("(וְהַנְחִילֵנוּ יְיָ אֱלֹהֵינוּ בְּאַהֲבָה וּבְרָצוֹן שַׁבַּת קָדְשֶׁךָ, וְיָנוּחוּ בוֹ יִשְׂרָאֵל מְקַדְּשֵׁי שְׁמֶךָ,) ") + "וְטַהֵר לִבֵּנוּ לְעָבְדְּךָ בֶּאֱמֶת, כִּי אַתָּה אֱלֹהִים אֱמֶת, וּדְבָרְךָ אֱמֶת וְקַיָּם לָעַד.")
#chatimah("Baruch ata Adonai, melech al kol ha’aretz, m’kadesh " + shb("(haShabbat v’)") + "Yisra’el v’Yom haZikaron.",
  "בָּרוּךְ אַתָּה יְיָ, מֶלֶךְ עַל כָּל הָאָרֶץ, מְקַדֵּשׁ " + shb("(הַשַּׁבָּת וְ)") + "יִשְׂרָאֵל וְיוֹם הַזִּכָּרוֹן.")
// R-0803-189 (2026-08-11): this English covers the Kad'sheinu paragraph + the seal together — kept under the chatimah (interleave) — WAVE-M1.
#engn(translates: (5, 6), "" + shb("(Our God and God of our ancestors, take pleasure in our rest.) ") + "Make us holy through Your mitzvot and give us our portion in Your Torah; fill us with Your goodness and gladden us with Your saving help; " + shb("(in love and favor, grant us Your holy Shabbat as our inheritance, and let Israel, who make Your Name holy, rest on it;) ") + "and make our hearts pure to serve You in truth — for You are the God of truth, and Your word is truth, enduring forever. Blessed are You, Eternal One over all the earth, who makes holy " + shb("(Shabbat and) ") + "Israel and the Day of Remembrance.",
  [The middle blessing of every Amidah changes with the day; today it names the day itself. Rosh
  Hashanah’s name in the liturgy is not "new year" but _Yom HaZikaron_, the Day of Remembrance.])

// ===================== 5 · AVODAH / R'TZEH =====================
// R-0803-196 (2026-08-11): English heading "Draw Near" → "R'tzei" per ruling — WAVE-M1. unit: "Avodah"
// keeps registry/rail resolution intact (the manifest aliases "draw near"→Avodah; no "r'tzei" alias exists,
// and the edition manifest is outside this order's file scope).
#startprayer("R’tzei", "עֲבוֹדָה", sec: sec, unit: "Avodah", id: stem + "avodah" + occ)
#stanza("R’tzeh Adonai Eloheinu b’am’cha Yisra’el. Utfilatam b’ahava t’kabel b’ratzon, ut’hi l’ratzon tamid avodat Yisra’el amecha. El karov l’chol kor’av, p’neh el avadecha v’chaneinu. Sh’foch ruchacha aleinu,",
  "רְצֵה יְיָ אֱלֹהֵינוּ בְּעַמְּךָ יִשְׂרָאֵל. וּתְפִלָּתָם בְּאַהֲבָה תְקַבֵּל בְּרָצוֹן, וּתְהִי לְרָצוֹן תָּמִיד עֲבוֹדַת יִשְׂרָאֵל עַמֶּךָ. אֵל קָרוֹב לְכָל קֹרְאָיו, פְּנֵה אֶל עֲבָדֶיךָ וְחָנֵּנוּ. שְׁפֹךְ רוּחֲךָ עָלֵינוּ,")
#chatimah("V’techezena eineinu b’shuvcha l’Tziyon b’rachamim. Baruch ata Adonai, hamachazir sh’chinato l’Tziyon.",
  "וְתֶחֱזֶינָה עֵינֵינוּ בְּשׁוּבְךָ לְצִיּוֹן בְּרַחֲמִים. בָּרוּךְ אַתָּה יְיָ, הַמַּחֲזִיר שְׁכִינָתוֹ לְצִיּוֹן.")
#eng(translates: 1, "Take pleasure, Eternal our God, in Your people Israel and in their prayer; in love receive that prayer with favor, and may the service of Your people Israel always be, in truth, for the good. God near to all who call, turn to those who serve You, and be gracious to us. Pour out Your spirit upon us.")
#engn(translates: 2, "May our eyes behold Your loving return to Zion. Blessed are You, Eternal One, who returns Your presence to Zion.",
  [This blessing once pleaded for the restoration of the Temple offerings; here that language is
  set aside, keeping the deeper longing beneath it — that the _Shechinah_, the indwelling
  Presence, come home, and that our own prayer be received as an offering of the heart.])

// ===================== 6 · MODIM (+ Uch'tov) =====================
#[
#set block(spacing: 4pt)
#set par(spacing: 4pt)
#startprayer("Modim", "מוֹדִים", sec: sec, id: stem + "modim" + occ, newpage: true)
#stanza("Modim anachnu lach, sha’ata hu Adonai Eloheinu ve’lohei imoteinu va’avoteinu l’olam va’ed. Tzur chayeinu, magen yish’einu ata hu l’dor vador. Nodeh l’cha unsaper t’hilatecha, al chayeinu ham’surim b’yadecha, v’al nishmoteinu hap’kudot lach, v’al nisecha sheb’chol yom imanu, v’al nifl’otecha v’tovotecha sheb’chol et, erev vavoker v’tzohorayim.",
  "מוֹדִים אֲנַחְנוּ לָךְ, שָׁאַתָּה הוּא יְיָ אֱלֹהֵינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵינוּ לְעוֹלָם וָעֶד. צוּר חַיֵּינוּ, מָגֵן יִשְׁעֵנוּ אַתָּה הוּא לְדוֹר וָדוֹר. נוֹדֶה לְּךָ וּנְסַפֵּר תְּהִלָּתֶךָ, עַל חַיֵּינוּ הַמְּסוּרִים בְּיָדֶךָ, וְעַל נִשְׁמוֹתֵינוּ הַפְּקוּדוֹת לָךְ, וְעַל נִסֶּיךָ שֶׁבְּכָל יוֹם עִמָּנוּ, וְעַל נִפְלְאוֹתֶיךָ וְטוֹבוֹתֶיךָ שֶׁבְּכָל עֵת, עֶרֶב וָבֹקֶר וְצָהֳרָיִם.")
#stanza("Hatov ki lo chalu rachamecha, v’hamrachem ki lo tamu chasadecha, me’olam kivinu lach.",
  "הַטּוֹב כִּי לֹא כָלוּ רַחֲמֶיךָ, וְהַמְרַחֵם כִּי לֹא תַמּוּ חֲסָדֶיךָ, מֵעוֹלָם קִוִּינוּ לָךְ.")
// HHD insert 3 — Uch'tov (in V'al kulam):
#block(breakable:false)[
  #stanza("V’al kulam yitbarach v’yitromam shimcha malkeinu tamid l’olam va’ed. Uch’tov l’chayim tovim kol b’nei v’ritecha.",
    "וְעַל כֻּלָּם יִתְבָּרַךְ וְיִתְרוֹמַם שִׁמְךָ מַלְכֵּנוּ תָּמִיד לְעוֹלָם וָעֶד. וּכְתוֹב לְחַיִּים טוֹבִים כָּל בְּנֵי בְרִיתֶךָ.")
  #chatimah("V’chol hachayim yoducha sela, vihal’lu et shimcha be’emet, ha’El y’shu’ateinu v’ezrateinu sela. Baruch ata Adonai, hatov shimcha ulcha na’eh l’hodot.",
    "וְכֹל הַחַיִּים יוֹדוּךָ סֶּלָה, וִיהַלְלוּ אֶת שִׁמְךָ בֶּאֱמֶת, הָאֵל יְשׁוּעָתֵנוּ וְעֶזְרָתֵנוּ סֶּלָה. בָּרוּךְ אַתָּה יְיָ, הַטּוֹב שִׁמְךָ וּלְךָ נָאֶה לְהוֹדוֹת.")
]
//
#eng(translates: 1, "We thank You, for You are the One, our God and the God of our ancestors, forever. Rock of our life, shield of our rescue — so You are, in every generation. We give thanks and tell Your praise: for our lives, held in Your hand; for our souls, entrusted to You; for Your miracles that are with us every day; and for Your wonders and Your gifts at every moment — evening, morning, and noon.")
#keeptail[
#eng(translates: 2, "You are the Good, whose mercies never end; the Compassionate, whose kindnesses never fail, forever we have placed our hope in You.")
#eng(translates: (3, 4), "For all these things may Your Name be blessed and raised up, always and forever. And write down for a good life all the children of Your covenant. Let all that lives give thanks to You, and praise Your Name in truth, God of our rescue and our help. Blessed are You, Eternal One, whose Name is Goodness, and to whom thanks are due.")
]
]   // SN-3: close the Modim compaction scope

// ===================== 7 · BIRKAT SHALOM · Shalom Rav (+ B'Sefer Chayim) ======
// RH-MAAR-7: the evening peace-blessing body (Shalom Rav, from the shipped
// evening book) sealed with the HHD oseh-hashalom seal — not the morning's Sim
// Shalom. B'sefer chayim (HHD insert 4) is kept inline, as in the morning.
#[
#set block(spacing: 4pt)
#set par(spacing: 4pt)
#startprayer("Shalom Rav", "שָׁלוֹם רָב", sec: sec, id: stem + "shalom-rav" + occ, newpage: true)
#stanza("Shalom rav al Yisra’el am’cha tasim l’olam, ki ata hu melech adon l’chol hashalom. V’tov b’einecha l’varech et am’cha Yisra’el b’chol et uvchol sha’a bishlomecha.",
  "שָׁלוֹם רָב עַל יִשְׂרָאֵל עַמְּךָ תָּשִׂים לְעוֹלָם, כִּי אַתָּה הוּא מֶלֶךְ אָדוֹן לְכָל הַשָּׁלוֹם. וְטוֹב בְּעֵינֶיךָ לְבָרֵךְ אֶת עַמְּךָ יִשְׂרָאֵל בְּכָל עֵת וּבְכָל שָׁעָה בִּשְׁלוֹמֶךָ.")
// HHD insert 4 — B'Sefer Chayim:
#stanza("B’sefer chayim, b’racha v’shalom, ufarnasa tova, nizacher v’nikatev l’fanecha, anachnu v’chol am’cha beit Yisra’el, l’chayim tovim ulshalom.",
  "בְּסֵפֶר חַיִּים, בְּרָכָה וְשָׁלוֹם, וּפַרְנָסָה טוֹבָה, נִזָּכֵר וְנִכָּתֵב לְפָנֶיךָ, אֲנַחְנוּ וְכָל עַמְּךָ בֵּית יִשְׂרָאֵל, לְחַיִּים טוֹבִים וּלְשָׁלוֹם.", label: "Ten Days of Awe", cond: true)
#keeptail[
#v(8pt)
#chatimah("Baruch ata Adonai, oseh hashalom.",
  "בָּרוּךְ אַתָּה יְיָ, עֹשֶׂה הַשָּׁלוֹם.")
#v(8pt)
#engn(translates: 1, "Grant abundant peace to Your people Israel forever, for You are the Source of all peace. May it be good in Your eyes to bless Your people Israel, in every season and at every hour, with Your peace.",
  [_Sim Shalom_ and _Shalom Rav_ are two versions of one blessing, and Ashkenazi practice
  divides them by where the priestly blessing was said: _Sim Shalom_ at services that had
  it, _Shalom Rav_ — the later composition — everywhere else (Rema, _Shulchan Arukh, Orach
  Chayim_ 127:2). Sephardi rites use _Sim Shalom_ at every service. In the Ten Days the
  closing line becomes _Oseh hashalom_.])
#eng(translates: 2, "May we all be written in the book of life, for blessing, for peace, and for a good living: us, and all Your people, Israel, for a good life and for shalom.")
#engn-near(translates: 3, "Blessed are You, Adonai, who calls us to create a world of peace.",
  [The evening Amidah ends where it has been reaching all along — _shalom_, peace, from the root
  meaning wholeness.])
]
]   // SN-4: close the Shalom Rav compaction scope

// ===================== CLOSING · Elohai N'tzor =====================
#[
#set block(spacing: 4pt)
#set par(spacing: 4pt)
#startprayer("Elohai N’tzor", "אֱלֹהַי נְצוֹר", sec: sec, id: stem + "elohai-ntzor" + occ, newpage: true)
#stanza("Elohai, n’tzor l’shoni mera, usfatai midaber mirma, v’limkal’lai nafshi tidom, v’nafshi ke’afar lakol tihyeh. P’tach libi b’toratecha, uvmitzvotecha tirdof nafshi.",
  "אֱלֹהַי, נְצוֹר לְשׁוֹנִי מֵרָע, וּשְׂפָתַי מִדַּבֵּר מִרְמָה, וְלִמְקַלְלַי נַפְשִׁי תִדּוֹם, וְנַפְשִׁי כֶּעָפָר לַכֹּל תִּהְיֶה. פְּתַח לִבִּי בְּתוֹרָתֶךָ, וּבְמִצְוֹתֶיךָ תִּרְדֹּף נַפְשִׁי.")
#stanza("V’chol hachosh’vim alai ra’a, m’hera hafer atzatam v’kalkel machashavtam. Aseh l’ma’an sh’mecha, aseh l’ma’an y’minecha, aseh l’ma’an k’dushatecha, aseh l’ma’an toratecha. L’ma’an yechal’tzun y’didecha, hoshi’a y’min’cha va’aneni.",
  "וְכֹל הַחוֹשְׁבִים עָלַי רָעָה, מְהֵרָה הָפֵר עֲצָתָם וְקַלְקֵל מַחֲשַׁבְתָּם. עֲשֵׂה לְמַעַן שְׁמֶךָ, עֲשֵׂה לְמַעַן יְמִינֶךָ, עֲשֵׂה לְמַעַן קְדֻשָּׁתֶךָ, עֲשֵׂה לְמַעַן תּוֹרָתֶךָ. לְמַעַן יֵחָלְצוּן יְדִידֶיךָ, הוֹשִׁיעָה יְמִינְךָ וַעֲנֵנִי.")
#stanza("Yihyu l’ratzon imrei fi v’hegyon libi l’fanecha, Adonai tzuri v’go’ali.",
  "יִהְיוּ לְרָצוֹן אִמְרֵי פִי וְהֶגְיוֹן לִבִּי לְפָנֶיךָ, יְיָ צוּרִי וְגוֹאֲלִי.")
#stanza("Oseh hashalom bimromav, hu ya’aseh shalom aleinu, v’al kol Yisra’el, v’al kol yosh’vei tevel, v’imru: Amen.",
  "עֹשֶׂה הַשָּׁלוֹם בִּמְרוֹמָיו, הוּא יַעֲשֶׂה שָׁלוֹם עָלֵינוּ, וְעַל כָּל יִשְׂרָאֵל, וְעַל כָּל יוֹשְׁבֵי תֵבֵל, וְאִמְרוּ אָמֵן.")
#eng(translates: 1, "My God, guard my tongue from evil and my lips from speaking deceit. To those who curse me, let my soul stay silent; let my soul be humble as the dust before all. Open my heart to Your Torah, that my soul may pursue Your mitzvot.")
#eng(translates: 2, "And all who plan evil against me — quickly undo their designs and unravel their schemes. Act for the sake of Your Name; act for the sake of Your right hand; act for the sake of Your holiness; act for the sake of Your Torah. That those You love may be freed, let Your right hand save — answer me.")
#eng(translates: 3, "May the words of my mouth and the meditation of my heart be acceptable before You, Eternal One, my Rock and my Redeemer.")
#engn(translates: 4, "May the One who makes the peace in the high places make peace for us, for all Israel, and for all who dwell on earth — and say: Amen.",
  [The Amidah closes not with a fixed blessing but with a private meditation (Berakhot 17a) — a
  turn inward from the grand "we" to a single, vulnerable "I." _Oseh haShalom_, the same plea that
  seals the Kaddish, walks us gently back into the room. Here we may add our own words, in silence.])
]   // SN-5: close the Elohai N'tzor compaction scope


]

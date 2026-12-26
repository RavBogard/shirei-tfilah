#import "../../book.typ": *
#import "../shared/maariv-shma.typ": maariv-shma

// ============================================================================
// EREV MA’ARIV (Day 1) · Sh’ma & Its Blessings
// HANDOFF-MACHZOR-DRAFTING Wave 2. Reuses the evening skeleton verbatim from
// content/shabbat/maariv-{before,after}.typ (Bar’chu → Chatzi Kaddish), with V’shamru
// bracketed to the FIRST night only (RH-1CD-10 — Day 2 is never Shabbat). Hashkivenu is
// already the long "pores sukat shalom" form festivals use. Sh’ma+V’ahavta come from the shared
// parameterized maariv-shma. Section + ids are evening-specific (@rh1-maariv,
// "emaariv." stem) so nothing collides with the morning service.
// ============================================================================

// ===================== BAR’CHU =====================
// ===================== V’SHAMRU · the addendum mover =====================
// R-0803-512 as amended by R-0803-519(4) and R-0803-520(3): V’shamru is the FIFTH block to
// leave the evening flow for the back-matter addendum, and it sits FIRST there. Bound here,
// where it has always lived, and CALLED from the addendum -- vatodieinu-rh()’s precedent, so
// not one byte of liturgy changes file. Only two things differ from the seat it left: the
// section is the addendum’s, and the AR-3 id is addendum.vshamru@rh-shabbat.
// THE LABEL STAYS A LABEL (R-0803-471(5)): "On Shabbat" rides on the line as a terse #ts
// label and is NOT promoted to conditional(), so the gate’s P6 frozen closed set does not
// move and no third frozen literal is needed.
#let vshamru-rh() = [
#startprayer("V’shamru", "וְשָׁמְרוּ", sec: "Shabbat Additions",
  id: "addendum.vshamru@rh-shabbat")
#ts(label: "On Shabbat", cond: true, "V’shamru v’nei Yisra’el et haShabbat, la’asot et haShabbat l’dorotam b’rit olam.",
  "וְשָׁמְר֥וּ בְנֵֽי־יִשְׂרָאֵ֖ל אֶת־הַשַּׁבָּ֑ת לַעֲשׂ֧וֹת אֶת־הַשַּׁבָּ֛ת לְדֹרֹתָ֖ם בְּרִ֥ית עוֹלָֽם׃")
#ts("Beini uvein b’nei Yisra’el ot hi l’olam, ki sheshet yamim asa Adonai et hashamayim v’et ha’aretz, uvayom hash’vi’i shavat vayinafash.",
  "בֵּינִ֗י וּבֵין֙ בְּנֵ֣י יִשְׂרָאֵ֔ל א֥וֹת הִ֖וא לְעֹלָ֑ם כִּי־שֵׁ֣שֶׁת יָמִ֗ים עָשָׂ֤ה יְיָ֙ אֶת־הַשָּׁמַ֣יִם וְאֶת־הָאָ֔רֶץ וּבַיּוֹם֙ הַשְּׁבִיעִ֔י שָׁבַ֖ת וַיִּנָּפַֽשׁ׃")
#eng(translates: 1, "The people of Israel shall keep Shabbat, observing Shabbat in every generation as a covenant for all time.")
#eng(translates: 2, "It is a sign forever between Me and the people of Israel, for in six days the Eternal made heaven and earth, and on the seventh day rested and drew breath.")
#rubric([Return to Tik’u vaChodesh — p. #folio-of("emaariv.tiku@rh1-maariv").])
]

#let maariv-rh(
  sec: "Sh’ma & Its Blessings",
  stem: "emaariv.",
  occ: "@rh1-maariv",
  night: 1,
) = [
#startprayer("Bar’chu", "בָּרְכוּ", sec: sec, id: stem + "barchu" + occ)

// R-0803-458(2): mark re-seated onto the line it governs (was a standalone gutter call).
#stanza("Barchu et Adonai ham’vorach.",
  "בָּרְכוּ אֶת יְיָ הַמְבֹרָךְ.")
// R-0803-189 (2026-08-11): translations interleaved under their stanzas — WAVE-M1.
#eng(translates: 1, "Bless the Eternal, Source of blessing.")
#stanza("Baruch Adonai ham’vorach l’olam va’ed.",
  "בָּרוּךְ יְיָ הַמְבֹרָךְ לְעוֹלָם וָעֶד.", label: "All")
#engn(translates: 2, "Blessed is the Eternal, Source of blessing, now and forever.",
  [Bar’chu is the formal call to public prayer — the moment the gathering becomes a community. The Talmud teaches that these words require a minyan — a person praying alone cannot say them (Mishnah Megillah 4:3 and Megillah 23b: ein por’sin al Sh’ma with fewer than ten); Berakhot 21b makes the same point about the individual and the K’dushah.])

// ===================== MA’ARIV ARAVIM =====================
#startprayer("Ma’ariv Aravim", "מַעֲרִיב עֲרָבִים", sec: sec, id: stem + "maariv-aravim" + occ, newpage: true)
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, asher bidvaro ma’ariv aravim, b’chochma poteach sh’arim, uvitvuna m’shaneh itim umachalif et haz’manim, umsader et hakochavim b’mishm’roteihem baraki’a kirtzono.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר בִּדְבָרוֹ מַעֲרִיב עֲרָבִים, בְּחָכְמָה פּוֹתֵחַ שְׁעָרִים, וּבִתְבוּנָה מְשַׁנֶּה עִתִּים וּמַחֲלִיף אֶת־הַזְּמַנִּים, וּמְסַדֵּר אֶת־הַכּוֹכָבִים בְּמִשְׁמְרוֹתֵיהֶם בָּרָקִיעַ כִּרְצוֹנוֹ.")
#stanza("Borei yom valayla, golel or mipnei choshech v’choshech mipnei or, uma’avir yom umevi layla, umavdil bein yom uvein layla, Adonai tz’va’ot sh’mo.",
  "בּוֹרֵא יוֹם וָלָיְלָה, גּוֹלֵל אוֹר מִפְּנֵי חֹשֶׁךְ וְחֹשֶׁךְ מִפְּנֵי אוֹר, וּמַעֲבִיר יוֹם וּמֵבִיא לָיְלָה, וּמַבְדִּיל בֵּין יוֹם וּבֵין לָיְלָה, יְיָ צְבָאוֹת שְׁמוֹ.")
#chatimah("El chai v’kayam tamid yimloch aleinu l’olam va’ed. Baruch ata Adonai, hama’ariv aravim.",
  "אֵל חַי וְקַיָּם תָּמִיד יִמְלֹךְ עָלֵינוּ לְעוֹלָם וָעֶד. בָּרוּךְ אַתָּה יְיָ, הַמַּעֲרִיב עֲרָבִים.")
#eng(translates: 1, "Blessed are You, Eternal our God, Source of the universe, who brings on evening with a word. Wisdom opens the gates of the sky; understanding turns the seasons, setting the stars in their courses across the dome of the heavens.")
#eng(translates: 2, "Day becomes night, light rolling away before darkness and darkness before light, as day passes and night comes on — a line drawn between them. Source of all being is that Name.")
#engn(translates: 3, "Living and enduring God, unchanging through all time — may that Oneness hold over us, now and forever. Blessed are You, Eternal One, who brings on the evening.",
  [The first blessing before the Sh’ma is a song of praise for the daily miracle of nightfall. Its rabbinic authors chose to praise God not for a single act of creation long ago but for the ongoing turning of the sky — evening after evening — insisting that the natural order itself is a continuing gift.])

// ===================== AHAVAT OLAM =====================
#startprayer("Ahavat Olam", "אַהֲבַת עוֹלָם", sec: sec, id: stem + "ahavat-olam" + occ, newpage: true)
#stanza("Ahavat olam beit Yisra’el am’cha ahavta, Torah umitzvot, chukim umishpatim otanu limadta.",
  "אַהֲבַת עוֹלָם בֵּית יִשְׂרָאֵל עַמְּךָ אָהָבְתָּ, תּוֹרָה וּמִצְוֹת, חֻקִּים וּמִשְׁפָּטִים אוֹתָנוּ לִמַּדְתָּ.")
#stanza("Al ken Adonai Eloheinu b’shochveinu uvkumeinu nasiach b’chukecha, v’nismach b’divrei Toratecha uvmitzvotecha l’olam va’ed.",
  "עַל כֵּן יְיָ אֱלֹהֵינוּ בְּשָׁכְבֵנוּ וּבְקוּמֵנוּ נָשִׂיחַ בְּחֻקֶּיךָ, וְנִשְׂמַח בְּדִבְרֵי תוֹרָתֶךָ וּבְמִצְוֹתֶיךָ לְעוֹלָם וָעֶד.")
#chatimah("Ki hem chayeinu v’orech yameinu, uvahem neh’ge yomam valayla. V’ahavatcha al tasir mimenu l’olamim. Baruch ata Adonai, ohev amo Yisra’el.",
  "כִּי הֵם חַיֵּינוּ וְאֹרֶךְ יָמֵינוּ, וּבָהֶם נֶהְגֶּה יוֹמָם וָלָיְלָה. וְאַהֲבָתְךָ אַל תָּסִיר מִמֶּנּוּ לְעוֹלָמִים. בָּרוּךְ אַתָּה יְיָ, אוֹהֵב עַמּוֹ יִשְׂרָאֵל.")
#eng(translates: 1, "With everlasting love You have loved the house of Israel, Your people — teaching us Torah and mitzvot, the obligations and just ways that bind us to one another.")
#eng(translates: 2, "And so, lying down and rising up, we will speak of what You ask of us and delight in the words of Your Torah — bound to those who came before us, to those beside us, and most of all to those still to come.")
#engn(translates: 3, "For they are our life and the length of our days; on them we will meditate day and night. May Your love never leave us. Blessed are You, Eternal One, who loves Your people Israel.",
  [The second blessing reframes revelation as intimacy: the gift of Torah is named as an act of love. Placed just before the Sh’ma, it teaches that the commandment to love God (which the Sh’ma will soon demand) is a response — we love because we have first been loved.])

// Sh’ma + V’ahavta — the SAME shared core (parameterized ee7bd3b), under the
// evening service section with distinct ids so it never drifts from the Shabbat copy.
// R-0803-189 (2026-08-11): translations interleaved under their stanzas — WAVE-M1.
// R-0803-513(2): this volume's evening Sh'ma opens its own page (RN-2/RN-6).
#maariv-shma(sec: sec, shma-id: stem + "the-shma" + occ, vahavta-id: stem + "vahavta-tzitzit" + occ, interleave: true, newpage: true, head-lift: 12pt, pair-spacing: 12pt,
  hide-markers: true, second-par-note: false, jps: true)

// ===================== EMET V’EMUNAH → MI CHAMOCHA =====================
#startprayer("Emet v’Emunah", "אֱמֶת וֶאֱמוּנָה", sec: sec, id: stem + "emet-vemunah" + occ)
// R-0803-189 (2026-08-11): translations interleaved under their stanzas — WAVE-M1.
#stanza("Emet ve’emuna kol zot v’kayam aleinu, ki hu Adonai Eloheinu v’ein zulato, va’anachnu Yisra’el amo. Hapodeinu miyad m’lachim malkeinu, hago’aleinu mikaf kol he’aritzim.",
  "אֱמֶת וֶאֱמוּנָה כָּל־זֹאת וְקַיָּם עָלֵינוּ, כִּי הוּא יְיָ אֱלֹהֵינוּ וְאֵין זוּלָתוֹ, וַאֲנַחְנוּ יִשְׂרָאֵל עַמּוֹ. הַפּוֹדֵנוּ מִיַּד מְלָכִים מַלְכֵּנוּ, הַגּוֹאֲלֵנוּ מִכַּף כָּל־הֶעָרִיצִים.")
#eng(translates: 1, "All this we hold true and faithful, binding upon us: there are no other gods other than HaShem above us, and we are Your people. May we be redeemed from the hand of kings; may we be freed from the grasp of every tyrant.")
#stanza("Ha’oseh g’dolot ad ein cheker, v’nifla’ot ad ein mispar. Hasam nafsheinu bachayim, v’lo natan lamot ragleinu.",
  "הָעֹשֶׂה גְדוֹלוֹת עַד־אֵין חֵקֶר, וְנִפְלָאוֹת עַד־אֵין מִסְפָּר. הַשָּׂם נַפְשֵׁנוּ בַּחַיִּים, וְלֹא־נָתַן לַמּוֹט רַגְלֵנוּ.")
#eng(translates: 2, "You do great things beyond all searching, wonders beyond number. Keep our souls amongst the living, and do not let our feet give way.")
#stanza("Ha’oseh lanu nisim b’Far’o, otot umoftim b’admat b’nei Cham, vayotze et amo Yisra’el mitocham l’cherut olam.",
  "הָעֹשֶׂה לָּנוּ נִסִּים בְּפַרְעֹה, אוֹתוֹת וּמוֹפְתִים בְּאַדְמַת בְּנֵי חָם, וַיּוֹצֵא אֶת־עַמּוֹ יִשְׂרָאֵל מִתּוֹכָם לְחֵרוּת עוֹלָם.")
#eng(translates: 3, "You worked wonders for us before Pharaoh, signs and marvels in the land of the children of Ham, and brought Your people Israel out from among them into lasting freedom.")
#stanza("Hama’avir banav bein gizrei yam suf. V’ra’u vanav g’vurato, shib’chu v’hodu lishmo. L’cha anu shira b’simcha raba, v’amru chulam:",
  "הַמַּעֲבִיר בָּנָיו בֵּין גִּזְרֵי יַם סוּף. וְרָאוּ בָנָיו גְּבוּרָתוֹ, שִׁבְּחוּ וְהוֹדוּ לִשְׁמוֹ. לְךָ עָנוּ שִׁירָה בְּשִׂמְחָה רַבָּה, וְאָמְרוּ כֻלָּם:")
#eng(translates: 4, "You led us through the parted seas. Beholding that power, we praised and gave thanks, and with great joy we all sang out:")
#submark("Mi Chamocha", id: stem + "mi-chamocha" + occ, sec: sec)
// R-0803-472(6): the Song at the Sea is one display group — the Mi Chamocha verse, the
// Malchut'cha verse, Adonai yimloch and their translations. Bound, it is taller than any
// page-tail, so it moves whole to the next page instead of opening in the last inch of
// this one. This is the convergent form of the rule; see the doctrine note in book.typ.
#keeptail[
#ts("Mi chamocha ba’elim Adonai, mi kamocha nedar bakodesh, nora t’hilot oseh fele.",
  "מִֽי־כָמֹ֤כָה בָּֽאֵלִם֙ יְיָ֔ מִ֥י כָּמֹ֖כָה נֶאְדָּ֣ר בַּקֹּ֑דֶשׁ נוֹרָ֥א תְהִלֹּ֖ת עֹ֥שֵׂה פֶֽלֶא׃", label: "The Song at the Sea")
#eng(translates: 1, "Who is like You among the mighty, O Source of freedom? Who is like You — glorious in holiness, awesome in praises, working wonders!")
#ts("Malchut’cha ra’u vanecha, bokea yam lifnei Moshe uMiryam, zeh Eli anu v’amru:",
  "מַלְכוּתְךָ רָאוּ בָנֶיךָ, בּוֹקֵעַ יָם לִפְנֵי מֹשֶׁה וּמִרְיָם, זֶה אֵלִי עָנוּ וְאָמְרוּ:")
#eng(translates: 2, "Your children beheld Your majesty as You split the sea before Moses and Miriam; “This is my God!” they answered, and said:")
#ts("Adonai yimloch l’olam va’ed.",
  "יְיָ֥ ׀ יִמְלֹ֖ךְ לְעֹלָ֥ם וָעֶֽד׃")
#eng(translates: 3, "The Eternal will reign forever and ever.")
]
#chatimah("V’ne’emar: ki fada Adonai et Ya’akov, ug’alo miyad chazak mimenu. Baruch ata Adonai, ga’al Yisra’el.",
  "וְנֶאֱמַר כִּי־פָדָה יְיָ אֶת יַעֲקֹב, וּגְאָלוֹ מִיַּד חָזָק מִמֶּנּוּ. בָּרוּךְ אַתָּה יְיָ, גָּאַל יִשְׂרָאֵל.")
#engn-near(translates: 4, "And it is said: the Eternal has redeemed Jacob, and set him free from a hand stronger than his own. Blessed are You, Eternal One, who redeemed Israel.",
  [This blessing links the Sh’ma to memory: having declared God’s oneness, we recall the Exodus as proof that oneness acts in history. Mi Chamocha is the song at the sea (Exodus 15:11, 18); Miriam’s own refrain follows at 15:21. We add her name to the received Hebrew here — and in the morning service too — the liturgy places the redemption song here so that every evening ends by recalling the move from slavery to freedom.])

// ===================== HASHKIVENU =====================
// R-0803-513(10) (Daniel, RN-3, 2026-08-24): THE WHOLE TRANSLATION ON ONE PAGE. It
// crossed the leaf: two English paragraphs sat under the Hebrew on folio 12 and the
// third -- the seal, with its teaching footnote -- turned the page alone.
// THE ORDER EXPECTED THE STANDARD PRIMITIVE TO BE INERT HERE and asked for
// line-leading-class levers instead. MEASURED AT THIS TREE, IT IS NOT INERT: R-0803-205's
// compaction primitive, scoped to this unit, brings the seal and its footnote back onto
// folio 12. Bisected: the unit came whole at 12pt and not at 13pt; 11pt is taken, one
// step of margin below the threshold. 0pp; folio 13 now opens on V'shamru. No leading
// lever was needed and none is applied. Not one word of text changes.
#[
#set block(spacing: 11pt)
#set par(spacing: 11pt)
// Adapted: the v'haser-satan clause is not printed; malkeinu → shomreinu (Daniel, 2026-07-08). Logged in DECISIONS-LOG.
#startprayer("Hashkivenu", "הַשְׁכִּיבֵנוּ", sec: sec, newpage: true, id: stem + "hashkivenu" + occ)
#stanza("Hashkiveinu Adonai Eloheinu l’shalom, v’ha’amideinu shomreinu l’chayim, ufros aleinu sukat sh’lomecha, v’takneinu b’etza tova mil’fanecha, v’hoshi’einu l’ma’an sh’mecha.",
  "הַשְׁכִּיבֵנוּ יְיָ אֱלֹהֵינוּ לְשָׁלוֹם, וְהַעֲמִידֵנוּ שׁוֹמְרֵנוּ לְחַיִּים, וּפְרוֹשׂ עָלֵינוּ סֻכַּת שְׁלוֹמֶךָ, וְתַקְּנֵנוּ בְּעֵצָה טוֹבָה מִלְּפָנֶיךָ, וְהוֹשִׁיעֵנוּ לְמַעַן שְׁמֶךָ.")
#stanza("V’hagen ba’adeinu, v’haser me’aleinu oyev, dever v’cherev, v’ra’av v’yagon, uvtzel k’nafecha tastireinu, ki El shomreinu umatzileinu ata, ki El melech chanun v’rachum ata.",
  "וְהָגֵן בַּעֲדֵנוּ, וְהָסֵר מֵעָלֵינוּ אוֹיֵב, דֶּבֶר וְחֶרֶב, וְרָעָב וְיָגוֹן, וּבְצֵל כְּנָפֶיךָ תַּסְתִּירֵנוּ, כִּי אֵל שׁוֹמְרֵנוּ וּמַצִּילֵנוּ אָתָּה, כִּי אֵל מֶלֶךְ חַנּוּן וְרַחוּם אָתָּה.")
#stanza("Ushmor tzeteinu uvo’einu l’chayim ulshalom me’ata v’ad olam. Ufros aleinu sukat sh’lomecha.",
  "וּשְׁמוֹר צֵאתֵנוּ וּבוֹאֵנוּ לְחַיִּים וּלְשָׁלוֹם מֵעַתָּה וְעַד עוֹלָם. וּפְרוֹשׂ עָלֵינוּ סֻכַּת שְׁלוֹמֶךָ.")
#chatimah("Baruch ata Adonai, hapores sukat shalom aleinu v’al kol amo Yisra’el v’al Yerushalayim.",
  "בָּרוּךְ אַתָּה יְיָ, הַפּוֹרֵשׂ סֻכַּת שָׁלוֹם עָלֵינוּ וְעַל כָּל עַמּוֹ יִשְׂרָאֵל וְעַל יְרוּשָׁלָיִם.")
#eng(translates: 1, "Allow us to lie down in peace, Eternal our God, and to rise in peace, protected to life. Spread over us a shelter of peace; set us right with good counsel, and help us for the sake of Your Name.")
#eng(translates: 2, "Shield us: turn away from us the enemy, plague and sword, famine and grief. Hide us in the shadow of Your wings, for You are the One who guards and rescues us — God, gracious and compassionate.")
// R-0803-364: engn-near TRULY dissolves this one -- folio 13 no longer exists as a page
// carrying only the Hashkivenu note; the note comes back in-flow under its own prayer and
// the leaf goes with it. Verified two ways, because the tail gate alone can be fooled here:
// footnote_tail_gate reports no TAIL, AND no unclaimed folio holds this note's text.
#engn-near(translates: (3, 4), "Watch over our going out and our coming in, for life and for peace, now and forever. Spread over us Your shelter of peace. Blessed are You, Eternal One, who spreads a shelter of peace over us, over all Your people Israel, and over Yerushalayim.",
  [Hashkivenu is the prayer of nightfall’s vulnerability — sleep as a small rehearsal of trust. Its image of the sukkat shalom, the "shelter of peace" spread overhead, gives this longer evening form its name; on the nights of Shabbat and festivals — Rosh Hashanah among them — the blessing ends not with a plea for protection but with the serene canopy of peace.])

]

// ===================== V’SHAMRU — MOVED, a reference stands here =====================
// R-0803-520(1)(2)(3), amending R-0803-512 per R-0803-519(4): the block itself now lives in
// the back-matter addendum and is bound as vshamru-rh() above; what stands at its old seat is
// the one-line reference below, carrying the live page number through folio-of().
// THE SEAT COMMENT THAT STOOD HERE WAS FALSE IN BOTH HALVES and is replaced rather than
// patched. It called V’shamru "an in-flow bracketed alternate with no rail unit of its own":
//   (a) V’shamru GAINED a real unit -- id, rail entry and caption -- at HANDOFF-CODE-LAYOUT
//       §2b (census item 7), so it had not been rail-less for four waves; and
//   (b) it named "the same convention as Vayechulu in the Kiddush (RH-SHAB-4a)" as its
//       warrant, but R-0803-512 REVERSED that convention when the Kiddush Vayechulu moved to
//       the addendum -- the cited precedent now says the opposite of what it was cited for.
// The received order (RH-1CD-10 / RH-LITURGY-010 / RH-COVERAGE-005) is unchanged and is why
// the reference sits HERE: V’shamru and THEN Tik’u, before the Chatzi Kaddish, as Metsudah’s
// own RH Ma’ariv prints it (Borechu 25).
// The gate stays at the seat: `night` is a parameter of maariv-rh() and is not in scope in a
// top-level #let, and keeping it read here is also what keeps the gate’s P11 unread-parameter
// check from firing. The second night is never Shabbat.
#if night == 1 [
#rubric([On Shabbat: V'shamru is at the back — p. #folio-of("addendum.vshamru@rh-shabbat").])
]

// ===================== TIK’U VACHODESH =====================
// Weekday-RH replacement for the Shabbat-only V’shamru (MAAR-1, Wave 6). The RH
// proof-text (Ps 81:4-5; Beitzah 16a), chanted, said every RH night before the
// Chatzi Kaddish. MAM verbatim (no Tetragrammaton); #ts ta’amim like V’shamru /
// Mi Chamocha in the same slot. English/translit → gate-#3.
#startprayer("Tik’u vaChodesh", "תִּקְעוּ בַחֹדֶשׁ", sec: sec, id: stem + "tiku" + occ)
#ts("Tik’u vachodesh shofar, bakeseh l’yom chageinu.",
  "תִּקְע֣וּ בַחֹ֣דֶשׁ שׁוֹפָ֑ר בַּ֝כֵּ֗סֶה לְי֣וֹם חַגֵּֽנוּ׃", label: "The Shofar Psalm")
#ts("Ki chok l’Yisra’el hu, mishpat lelohei Ya’akov.",
  "כִּ֤י חֹ֣ק לְיִשְׂרָאֵ֣ל ה֑וּא מִ֝שְׁפָּ֗ט לֵאלֹהֵ֥י יַעֲקֹֽב׃")
#engn(translates: 1, "Sound the shofar at the new moon, when the moon lies hidden, for the day of our festival.",
  [Psalm 81 is the psalm of the day for Rosh Hashanah in the Temple’s cycle (Mishnah Tamid 7:4) — #emph[tik’u vachodesh shofar], "sound the shofar at the new moon." It names the day’s own mitzvah on an evening when the shofar is not yet sounded.])
#engn(translates: 2, "For it is a law for Israel, a ruling of the God of Jacob.",
  [Psalms 81:4–5 — the Talmud’s proof-text that Rosh Hashanah is the day “when the moon is covered” (_bakeseh_): the one festival that falls on the new moon, its light not yet returned (Beitzah 16a; Rosh Hashanah 8a). Traditionally this verse holds the seam the Shabbat liturgy gives to V’shamru — the pause between the Sh’ma and its blessings and the Amidah — each marking the day whose evening this is. When the first night of the year is itself Shabbat, both are said, V’shamru first. CRC’s own siddur prints it instead at the very head of Rosh Hashanah; this book keeps it in the seam, where the tradition set it.])

// ===================== CHATZI KADDISH =====================
#startprayer("Chatzi Kaddish", "חֲצִי קַדִּישׁ", sec: sec, newpage: true, id: stem + "chatzi-kaddish" + occ)

#stanza("Yitgadal v’yitkadash sh’meh raba. (Amen.) B’alma di v’ra chir’uteh, v’yamlich malchuteh b’chayeichon uvyomeichon uvchayei d’chol beit Yisra’el, ba’agala uvizman kariv, v’imru: Amen.",
  "יִתְגַּדַּל וְיִתְקַדַּשׁ שְׁמֵהּ רַבָּא. (אָמֵן.) בְּעָלְמָא דִּי־בְרָא כִרְעוּתֵהּ, וְיַמְלִיךְ מַלְכוּתֵהּ בְּחַיֵּיכוֹן וּבְיוֹמֵיכוֹן וּבְחַיֵּי דְכָל־בֵּית יִשְׂרָאֵל, בַּעֲגָלָא וּבִזְמַן קָרִיב, וְאִמְרוּ אָמֵן.")
#stanza("Y’he sh’meh raba m’varach l’alam ulalmei almaya.",
  "יְהֵא שְׁמֵהּ רַבָּא מְבָרַךְ לְעָלַם וּלְעָלְמֵי עָלְמַיָּא.", label: "All")
#stanza("Yitbarach v’yishtabach v’yitpa’ar v’yitromam v’yitnase v’yit’hadar v’yit’aleh v’yit’halal sh’meh d’kudsha b’rich hu, l’eila ul’eila mikol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma, v’imru: Amen.",
  "יִתְבָּרַךְ וְיִשְׁתַּבַּח וְיִתְפָּאַר וְיִתְרוֹמַם וְיִתְנַשֵּׂא וְיִתְהַדָּר וְיִתְעַלֶּה וְיִתְהַלָּל שְׁמֵהּ דְקוּדְשָׁא בְּרִיךְ הוּא, לְעֵלָּא וּלְעֵלָּא מִכָּל בִּרְכָתָא וְשִׁירָתָא, תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא, וְאִמְרוּ אָמֵן.")
#eng(translates: 1, "May the great Name be made great and holy in the world that was created by divine will. May a world made whole take hold in your lifetime and in your days and in the life of all the house of Israel, swiftly and soon — and say: Amen.")
#engn(translates: (2, 3), "May the great Name be blessed forever and to all eternity. Blessed and praised, glorified and exalted, raised and honored, uplifted and celebrated be the Name of the Holy One of blessing — far, far beyond any blessing or song, any praise or consolation that can be spoken in the world — and say: Amen.",
  [The Chatzi (Half) Kaddish marks a seam in the service, closing the Sh’ma and its blessings before the Amidah begins. And through these Ten Days, every Kaddish in this book climbs one step higher — _l’eila ul’eila_, “far, far beyond” every blessing and song — for the days the Book of Life lies open.])
]

#import "../../book.typ": *

// ============================================================================
// HAVDALAH · The Parting of the Days (HANDOFF-MACHZOR-DRAFTING Wave 4,
// RH-HAV-1..4). The close of the two days of Rosh Hashanah. RH-HAV-1: the SHORT
// festival→weekday form is the MAIN text — wine + the Hamavdil blessing only,
// NO spices, NO flame (Shulchan Arukh OC 491:1). RH-HAV-2: the comfort verses
// (Hinei El y'shuati…) open it. RH-HAV-3: BOTH closing songs — the Hamavdil
// piyut AND Eliyahu HaNavi. RH-HAV-4: the fuller Shabbat-style form (adding
// spices + fire) is offered as a BRACKETED fallback, and a one-line rubric
// covers the Day-2-into-Friday corner case.
//
// Hebrew provenance (Name→house יְיָ; nikud intact; NO hand-retyping — placed by
// scratchpad/build_havdalah.py from verified sources):
//   · intro verses + spices + fire + Hamavdil blessing + Eliyahu refrain —
//     research/MACHZOR-COMPLETION-SCOPING.md §Havdalah (Sefaria-sourced,
//     cross-checked this wave vs Machzor Yom Kippur Sefard, Havdalah).
//   · wine blessing (borei p'ri hagafen) — reused verbatim from
//     content/rosh-hashanah/kiddush-maariv-rh.typ.
//   · Hamavdil PIYUT refrain — Sefaria "Siddur Sefard, Motzaei Shabbat, Hamavdil"
//     (verbatim; keeps the sung "v'chakochavim balayla").
// English/translit/footnotes: RATIFIED by Daniel — RH-1B2-6, 2026-07-29. The four
//    flagged judgment calls are resolved: (b) the intro's Name STAYS "the One", no
//    change; (c) the piyut's hu yimchol is a STATEMENT, not a wish — "pardons our
//    sins" — and its footnote no longer defends the wish reading via Ne'ilah;
//    (d) Mashiach ben David STAYS in the Hebrew, the footnote carrying its meaning;
//    (e) the piyut's opening word is NORMALIZED to the blessing's dagesh form
//    הַמַּבְדִּיל, byte-copied from the blessing above in this same file.
//    PROVENANCE, so no later sweep undoes it: the piyut's source (Siddur Sefard,
//    Motzaei Shabbat) points it הַמַּבְדִיל without dagesh-lene. The dagesh here
//    is DELIBERATE house normalization under RH-1B2-6(e) — do NOT revert it to the
//    source pointing.
// ============================================================================

// R-0803-208 (2026-08-11) — WAVE-M2H. Checked whether this startprayer needs
// newpage:true per the ruling ("it just needs to start on a new page"): it does NOT,
// and adding it is a REGRESSION, not a no-op — measured by compiling both ways. The
// preceding #sectionopener(13, ...) above already emits pagebreak(weak:true) before
// the bare "Havdalah" heading, which places content on that page (the heading itself),
// so a following weak break from newpage:true is no longer a no-op — weak only skips
// when the page is still empty — and forces a SECOND break, orphaning the bare heading
// alone on its own page and pushing "Havdalah" + all the
// blessings to the next page (+1 page, confirmed: 262 vs 261 with newpage:true on/off).
// Without it, the section opener's break already lands the bare heading AND this
// startprayer's content together on one fresh page — Havdalah already "starts on a new
// page" as its own liturgy, which is what the ruling asked for. Left as-is.
#startprayer("Havdalah", "הַבְדָּלָה", sec: "Havdalah", unit: "Havdalah", id: "havdalah.parting@rh-havdalah")

// HANDOFF-CODE-LAYOUT §1 census item 10 (2026-08-20) — HAVDALAH'S PARTING TAIL COMPACTS.
// THE COMPACTION PRIMITIVE, R-0803-205's: set block/par spacing only, existing
// primitives, nothing in book.typ touched, not one word of text changed. Bisected at
// this tree: the Eliyahu tail moved up at 11pt and not at 12pt. Taken with one step of margin so an ordinary
// reflow does not tip the page straight back. A very mild tightening — two and a half points off the default. Havdalah: 4 pages -> 3.
#[
#set block(spacing: 10pt)
#set par(spacing: 10pt)
#conditional([On a weekday: wine and the blessing of separation only.])
#conditional([Not said if Shabbat follows.])

// ===================== VERSES OF COMFORT (Hinei El y'shuati; sung) =====================
#stanza("Hineh El y’shuati evtach v’lo efchad, ki ozi v’zimrat Yah Adonai, vay’hi li lishua. Ush’avtem mayim b’sason mima’aynei hay’shua. La’Adonai hay’shua, al am’cha virchatecha sela. Adonai tz’va’ot imanu, misgav lanu Elohei Ya’akov sela. Adonai tz’va’ot, ashrei adam botei’ach bach. Adonai hoshi’a, hamelech ya’aneinu v’yom kor’einu. LaY’hudim hayta ora v’simcha v’sason vikar. Ken tihyeh lanu. Kos y’shu’ot esa, uvshem Adonai ekra.",
  "הִנֵּה אֵל יְשׁוּעָתִי אֶבְטַח וְלֹא אֶפְחָד, כִּי־עׇזִּי וְזִמְרָת יָהּ יְיָ, וַיְהִי־לִי לִישׁוּעָה. וּשְׁאַבְתֶּם־מַיִם בְּשָׂשׂוֹן מִמַּעַיְנֵי הַיְשׁוּעָה. לַיְיָ הַיְשׁוּעָה, עַל־עַמְּךָ בִרְכָתֶךָ סֶּלָה. יְיָ צְבָאוֹת עִמָּנוּ, מִשְׂגָּב־לָנוּ אֱלֹהֵי יַעֲקֹב סֶלָה. יְיָ צְבָאוֹת, אַשְׁרֵי אָדָם בֹּטֵחַ בָּךְ. יְיָ הוֹשִׁיעָה, הַמֶּלֶךְ יַעֲנֵנוּ בְיוֹם־קׇרְאֵנוּ. לַיְּהוּדִים הָיְתָה אוֹרָה וְשִׂמְחָה וְשָׂשֹׂן וִיקָר. כֵּן תִּהְיֶה־לָּנוּ. כּוֹס־יְשׁוּעוֹת אֶשָּׂא, וּבְשֵׁם יְיָ אֶקְרָא.", label: "Verses of comfort")
#engn(translates: 1, "Here — God is my rescue; I will trust, and not be afraid. Yah is my strength and my song; the Eternal has become my saving help. With joy you will draw water from the springs of rescue. Rescue belongs to the Eternal; Your blessing rests on Your people — selah. Source of all being is with us; the God of Jacob is a safe high place for us — selah. Source of all being — happy is the person who trusts in You. Save us, Eternal One; may the Sovereign answer us on the day we call. For the Jews there was light and joy, gladness and honor — so may it be for us. I raise the cup of rescue, and call out in the Name of the Eternal.",
  [Havdalah opens not with a blessing but with a handful of borrowed verses — Isaiah’s song of rescue, lines from five psalms, and one sentence from the book of Esther — gathered over the centuries as good omens for the border of the week. The Esther verse breaks the pattern: it is the only line about _us_ (“for the Jews there was light and joy”), and the tradition answers it out loud — _ken tihyeh lanu_, “so may it be for us.” The last verse raises the cup (Psalm 116:13), and the wine blessing follows without a seam.])

// ===================== WINE (borei p'ri hagafen; reused verbatim) =====================
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, borei p’ri hagafen.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, בּוֹרֵא פְּרִי הַגָּפֶן.", label: "Blessing over the wine")
#engn(translates: 2, "Blessed are You, Eternal our God, Source of the universe, Creator of the fruit of the vine.",
  [The spices and the flame belong to the departure of Shabbat. A festival ending on a weekday takes the shorter Havdalah — the cup and the blessing that divides holy from ordinary — because no new fire is kindled and no lost soul is being consoled with scent (Pesachim 102b–103a).])

// ===================== THE OPTIONAL PAIR · SPICES AND FLAME (RH-HAV-4) =====================
// R-0803-250.9 (Daniel, 2026-08-14, on P2-INDIE-MZ-504, disposing P2-FIRSTTIMER-MZ-502 CRIT):
// the page now runs in YaBNeH order — wine, spices, flame, separation. It used to print the
// separation first and then explain, underneath it, that the fuller rite says these two
// BEFORE it; a room keeping that rite had to skip past hamavdil, say spices, turn the leaf
// for fire and turn back — in the dark, standing, holding a cup. The two blocks were swapped
// byte for byte. The fork rubric now sits above the pair it governs, in the drafted wording,
// and the footnote’s “they stand here in brackets” claim is gone: there were never any
// brackets on the page.
#conditional([Only as Shabbat ends: spices, and a flame.])
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, borei minei v’samim.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, בּוֹרֵא מִינֵי בְשָׂמִים.", label: "Over spices")
#engn(translates: 3, "Blessed are You, Eternal our God, Source of the universe, Creator of every kind of fragrance.",
  [Havdalah separates holy from ordinary, in that order. Moving from a festival into Shabbat is a rise in holiness, not a descent from it, so nothing is separated; the evening simply becomes Shabbat.])
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, borei m’orei ha’eish.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, בּוֹרֵא מְאוֹרֵי הָאֵשׁ.", label: "Over fire")
#engn(translates: 4, "Blessed are You, Eternal our God, Source of the universe, Creator of the lights of fire.",
  [Shabbat’s Havdalah adds these two: sweet spices to revive us as the “extra soul” of Shabbat slips
  away, and a braided flame — the week’s first fire, kindled the moment making things is permitted
  again.])

// ===================== THE BLESSING OF SEPARATION (Hamavdil — the seal) =====================
#chatimah("Baruch ata Adonai, Eloheinu melech ha’olam, hamavdil bein kodesh l’chol, bein or l’choshech, bein Yisra’el la’amim, bein yom hash’vi’i l’sheshet y’mei hama’aseh. Baruch ata Adonai, hamavdil bein kodesh l’chol.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, הַמַּבְדִּיל בֵּין קֹדֶשׁ לְחוֹל, בֵּין אוֹר לְחֹשֶׁךְ, בֵּין יִשְׂרָאֵל לָעַמִּים, בֵּין יוֹם הַשְּׁבִיעִי לְשֵׁשֶׁת יְמֵי הַמַּעֲשֶׂה. בָּרוּךְ אַתָּה יְיָ, הַמַּבְדִּיל בֵּין קֹדֶשׁ לְחוֹל.")
#engn(translates: 5, "Blessed are You, Eternal our God, Source of the universe, who separates holy from ordinary, light from darkness, Israel from the peoples, the seventh day from the six days of making. Blessed are You, Eternal One, who separates holy from ordinary.",
  [_Havdalah_ means “separation”: the same voice that sanctified the day now walks it back across the border, naming the differences one by one. Tonight’s crossing is festival into weekday — a step down in holiness but not out of it — so this Havdalah is the short form: wine and this blessing alone. The spices and the flame belong to Shabbat’s departure; what never changes is the naming of the border — and tonight its seal is _bein kodesh l’chol_, between holy and ordinary. The day was holy. The night is ordinary. Both are true, and we say so out loud.])

// ===================== THE CLOSING SONGS (RH-HAV-3: BOTH) =====================
#stanza("Hamavdil bein kodesh l’chol, chatoteinu hu yimchol, zar’einu v’chaspeinu yarbeh kachol, v’chakochavim balaila.",
  "הַמַּבְדִּיל בֵּין קֹדֶשׁ לְחוֹל. חַטֹּאתֵינוּ הוּא יִמְחוֹל. זַרְעֵנוּ וְכַסְפֵּנוּ יַרְבֶּה כַּחוֹל. וְכַכּוֹכָבִים בַּלָּיְלָה.", label: "Hamavdil — the closing song")
#engn(translates: 6, "The One who separates holy from ordinary pardons our sins — and multiplies our children and our livelihood, like the sand, like the stars in the night.",
  [The poet signed his work: the opening verses of this piyut spell out _Yitzchak haKatan_ — “Isaac the Small” — in acrostic. And it did not begin as a Saturday-night song; scholars trace it to the Ne’ilah liturgy of Yom Kippur, which is why a song about the day’s end speaks of pardon at all. And the Hebrew does not ask: _chatoteinu hu yimchol_ — “our sins, the One will pardon” — is a statement. Sung tonight, at the very start of the Days of Return, the borrowed line lands exactly where it began, and it opens the ten days by saying how they end.])
#stanza("Eliyahu hanavi, Eliyahu haTishbi, Eliyahu haGil’adi, bimheira yavo eileinu im Mashiach ben David.",
  "אֵלִיָּהוּ הַנָּבִיא, אֵלִיָּהוּ הַתִּשְׁבִּי, אֵלִיָּהוּ הַגִּלְעָדִי, בִּמְהֵרָה יָבֹא אֵלֵינוּ עִם מָשִׁיחַ בֶּן דָּוִד.", label: "Eliyahu HaNavi")
#engn(translates: 7, "Elijah the prophet, Elijah the Tishbite, Elijah of Gilead — may he come to us soon, and with him Mashiach ben David.",
  [Elijah never died — he rode to heaven in a whirlwind (II Kings 2:11) — so the tradition keeps a chair open for him and sings him toward us at every Havdalah, the herald of a world repaired. Malachi promises he will come “to turn the hearts of parents to their children, and the hearts of children to their parents” (Malachi 3:24) — which is to say, Elijah’s work is _t’shuvah_. As the new year’s first ordinary night begins, we aim it at redemption. _Mashiach ben David_ — “the anointed one, of the line of David” — stays in the Hebrew here: the English word “messiah” has picked up freight this song does not carry, and the phrase is sung as it stands.])
]

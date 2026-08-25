#import "../../book.typ": *
#import "../shared/concluding-hymns.typ": ein-keloheinu, yigdal, litany-row
#import "../shared/concluding-body.typ": birkat-kohanim-close   // R-0803-258
// R-0803-204 (2026-08-11): the kaddish-shalem import is gone with its one call in
// this file (see the Kaddish Shalem seam below) — no other unit here uses it;
// mincha-rh.typ and concluding-maariv-rh.typ import it themselves. — WAVE-SH.

// ============================================================================
// CONCLUDING — Avinu Malkeinu · Aleinu · Mourner's Kaddish · Shehecheyanu ·
// Adon Olam (spec-avinu-malkeinu, spec-concluding, spec-shehecheyanu). Aleinu,
// the Mourner's Kaddish, and Adon Olam are transplanted VERBATIM from the
// shipped evening book (content/shared/concluding-body.typ); Aleinu gains the
// HHD full-prostration ritual + the RH-home footnote (§1). Avinu Malkeinu is
// the ruled ~9-line sung set + a modest expansion (RQ4). Shehecheyanu reuses
// the evening fragment + borei p'ri ha'etz on the Day-2 fork (RQ9, @rh2).
// ============================================================================

// =========================== AVINU MALKEINU ===========================
// Parameterized (approach A, 2026-07-22 Wave 3) so Mincha can REPEAT the SAME
// sung set (RH-MIN-3) under its own section + AR-3 id.
//
// RH-CMP-COV-2-4 (GATE-4, Daniel 2026-07-27): the MORNING printing moved out of this
// section to directly after the Amidah, so this file now only DEFINES the unit — the
// call sites are shirei-tshuvah-FULL.typ (§8, the defaults below) and mincha-rh.typ.
// The defaults therefore describe the morning placement, and `ark:` is false there:
// the morning's open-ark staging is given up, because the Torah service opens the ark
// a few pages later and two openings that close together stage nothing. Mincha passes
// ark: true — the afternoon has no Torah service, so its ark-opening stands.
#let avinu-malkeinu(sec: "The Amidah", id: "amidah.avinu-malkeinu@rh-shacharit") = [
#startprayer("Avinu Malkeinu", "אָבִינוּ מַלְכֵּנוּ", sec: sec, id: id)
// R-0803-471(5): the condition rides on the line as a terse label; the block is retired.
// S-14 (2026-08-11, ruled "under the lines"): the single running-English block is
// interleaved — each fragment set under the line it translates, split at the
// shipped punctuation, every byte moved verbatim, none retyped. This function
// serves BOTH call sites (morning §8 and Mincha, ark: true); the interleave
// propagates to Mincha by design — Mi-3 mirrors. — WAVE-SH.
// R-0803-458(2): the rising is seated on the first ask (was a standalone gutter call).
#stanza(label: "Not on Shabbat", cond: true, "Avinu Malkeinu, sh’ma koleinu, chus v’rachem aleinu.",
  "אָבִינוּ מַלְכֵּנוּ שְׁמַע קוֹלֵנוּ חוּס וְרַחֵם עָלֵינוּ.")
#engn("Avinu Malkeinu — hear our voice; spare us, have mercy on us.",
  [Avinu Malkeinu is not said on Shabbat. The reasons the tradition gives differ — that its petitions belong to a weekday, that a day of rest does not ask — and the practice is old enough that the Tur records it as settled. On a Shabbat Rosh Hashanah the room keeps the day’s own liturgy and lets the asking wait.])
#stanza("Avinu Malkeinu, chatanu l’fanecha.",
  "אָבִינוּ מַלְכֵּנוּ חָטָאנוּ לְפָנֶיךָ.")
#eng("We have sinned before You.")
#stanza("Avinu Malkeinu, chamol aleinu v’al olaleinu v’tapeinu.",
  "אָבִינוּ מַלְכֵּנוּ חֲמוֹל עָלֵינוּ וְעַל עוֹלָלֵינוּ וְטַפֵּנוּ.")
#eng("Have mercy on us, and on our infants, and on our children.")
#stanza("Avinu Malkeinu, kaleh dever v’cherev v’ra’av me’aleinu.",
  "אָבִינוּ מַלְכֵּנוּ כַּלֵּה דֶּבֶר וְחֶרֶב וְרָעָב מֵעָלֵינוּ.")
#eng("End plague and sword and hunger among us;")
#stanza("Avinu Malkeinu, kaleh kol tzar umastin me’aleinu.",
  "אָבִינוּ מַלְכֵּנוּ כַּלֵּה כָּל צַר וּמַשְׂטִין מֵעָלֵינוּ.")
#eng("end every foe and adversary.")
#stanza("Avinu Malkeinu, kotveinu b’sefer chayim tovim.",
  "אָבִינוּ מַלְכֵּנוּ כָּתְבֵנוּ בְּסֵפֶר חַיִּים טוֹבִים.")
#eng("Write us in the book of a good life;")
#stanza("Avinu Malkeinu, chadesh aleinu shana tova.",
  "אָבִינוּ מַלְכֵּנוּ חַדֵּשׁ עָלֵינוּ שָׁנָה טוֹבָה.")
#eng("renew for us a good year;")
#stanza("Avinu Malkeinu, harem keren Yisra’el amecha.",
  "אָבִינוּ מַלְכֵּנוּ הָרֵם קֶרֶן יִשְׂרָאֵל עַמֶּךָ.")
#eng("raise up the strength of Your people Israel.")
#chatimah("Avinu Malkeinu, chaneinu va’aneinu ki ein banu ma’asim, aseh imanu tzedaka vachesed v’hoshi’einu.",
  "אָבִינוּ מַלְכֵּנוּ חָנֵּנוּ וַעֲנֵנוּ כִּי אֵין בָּנוּ מַעֲשִׂים עֲשֵׂה עִמָּנוּ צְדָקָה וָחֶסֶד וְהוֹשִׁיעֵנוּ.")
// R-0803-13x (MZ-203 class, option B2) — RETIRED HERE, and why, so it is not rebuilt.
// That ruling put an explicit `#pagebreak(weak: true)` between the chatimah and this
// closing English, because on ITS tree the note's entry did not fit in the page's notes
// area and split across the leaf (241/359 chars, 118 orphaned and marker-less, at both
// call sites). The premise no longer holds: measured 2026-08-20, the break is itself what
// leaves the chatimah's page carrying three blocks and 185 characters, and the note has
// most of a page of notes area waiting there. HANDOFF-CODE-LAYOUT §1 census item 2 (the
// plan's row 149) rules the tail up, so the break comes out — ONE edit, BOTH call sites
// (RH morning and Mincha), because they are one function. The 103-character English tail
// it used to strand is LEGAL under R-0803-492(3)'s 300-character bar either way; this is
// a compaction item, not a severance fix. If the note ever splits again, the fix is
// keeptail() on the pair — not a page break.
#engn("Avinu Malkeinu — be gracious and answer us; we have no deeds. Treat us with tzedakah and love. Save us.",
  [Two names, held together: _Avinu_ — the intimacy of a parent — and _Malkeinu_ — the awe of a
  sovereign. The pairing comes down from R. Akiva, who prayed "Avinu Malkeinu, we have no
  sovereign but You" at a drought, and was answered (Ta’anit 25b). The prayer keeps both in tension and translates neither into "Father" nor "King." The
  closing line, the one the whole room sings, does not claim our merit; it asks for grace precisely
  because we come empty-handed. That is the posture of the day. (The melody most of us know — the
  one Barbra Streisand recorded — is Max Janowski's, and it sings from just this short set.)])
// R-0803-251.3 (Daniel, 2026-08-14, on P2-COVERAGE-MZ-503): RQ4's expansion PRINTS. It
// used to live inside this rubric as an English gloss with bare incipits — the rubric said
// "for the years the community grows into a fuller Avinu Malkeinu" while giving the room
// nothing to sing. The three verses are attested exactly where the rubric placed them
// (Metsudah §4 ein lanu melech, §14 s'lach umchal, §38 aseh l'ma'an harugim); they set as
// ordinary stanzas so the sung nine above stay contiguous, and the Shabbat rubric follows
// them. The vengeance petition RQ4 cut stays cut. Pointing matches the nine neighbours,
// not Metsudah's — including קָדְשֶׁךָ with a plain qamats, this file's own convention.
#rubric([Additional verses:])
#stanza("Avinu Malkeinu, ein lanu melech ela ata.",
  "אָבִינוּ מַלְכֵּנוּ אֵין לָנוּ מֶלֶךְ אֶלָּא אָתָּה.")
#engn("We have no sovereign but You.",
  [The full Avinu Malkeinu runs to dozens of lines and no community says all of them. The verses above are the set CRC sings; these are the next ones the tradition reaches for.])
#stanza("Avinu Malkeinu, s’lach umchal l’chol avonoteinu.",
  "אָבִינוּ מַלְכֵּנוּ סְלַח וּמְחַל לְכָל עֲוֹנוֹתֵינוּ.")
#eng("Forgive and pardon all our wrongs.")
#stanza("Avinu Malkeinu, aseh l’ma’an harugim al shem kodshecha.",
  "אָבִינוּ מַלְכֵּנוּ עֲשֵׂה לְמַעַן הֲרוּגִים עַל שֵׁם קָדְשֶׁךָ.")
#eng("Act for the sake of those killed for the holiness of Your Name.")
]
// (No inline call here any more — RH-CMP-COV-2-4 moved the morning printing to §8,
// straight after the Amidah. See shirei-tshuvah-FULL.typ.)

// =========================== HAYOM T'AMTZEINU ===========================
// RH-CMP-COV-004, ruled IN for this printing by RH-CMP-COV-1. The acclamation
// piyyut that closes the traditional Ashkenaz Rosh Hashanah morning. Sited here,
// after Avinu Malkeinu in the Concluding, per the finding — this volume has no
// standalone Musaf, so the morning's close is where it lands. (RH-CMP-COV-2-4 has
// since moved Avinu Malkeinu itself to §8; Hayom stays here and now OPENS the
// Concluding, which is why the §11 opener prose no longer names Avinu Malkeinu.)
//
// Hebrew: Metsudah (Machzor Rosh Hashanah Ashkenaz), the machzor's governing
// witness per MM-7 — meteg stripped and sof-pasuk rendered "." per house
// convention, nothing else touched. EIGHT acclamations, which is what Metsudah
// gives; Sefard and Edot HaMizrach carry a fuller ~22-line alphabetical acrostic.
// Whether CRC sings the longer one is stop-and-ask #3 in HANDOFF-RH-COV-ADDITIONS
// and Daniel's call; MM-7 makes eight the default and the footnote says so.
// Deliberately NOT added to the Mincha section: Hayom closes the morning only.
#startprayer("Hayom T’am’tzeinu", "הַיּוֹם תְּאַמְּצֵנוּ", sec: "Concluding", id: "concluding.hayom-tamtzeinu@rh-shacharit")
// R-0803-189 (2026-08-11, ruled "under each line"): the single running-English
// block is interleaved — each acclamation's sentence set under its line, split at
// the shipped sentence boundaries, every byte moved verbatim, none retyped. The
// closing "Amen." sets under the response stanza, which prints first; the
// teaching note rides the last line's English, as engn. — WAVE-SH.
// R-0803-514(2) (Daniel, RN-19, 2026-08-24): the same nine call-and-response lines,
// the same bytes in the same order, now set with the COMPACT LITANY DEVICE
// (shared/concluding-hymns.typ) instead of nine stanza grids each trailed by a
// full-width English paragraph. Transliteration and English stack tight in the left
// cell with the Hebrew opposite; the teaching note still rides the last English.
// Not one word of text changes and the feed marks are unchanged in kind and order.
#litany-row("Amen.", "אָמֵן.", "Amen.")
#litany-row("Hayom t’am’tzeinu.", "הַיּוֹם תְּאַמְּצֵנוּ.", "Today, make us strong.")
#litany-row("Hayom t’varcheinu.", "הַיּוֹם תְּבָרְכֵנוּ.", "Today, bless us.")
#litany-row("Hayom t’gad’leinu.", "הַיּוֹם תְּגַדְּלֵנוּ.", "Today, help us grow.")
#litany-row("Hayom tidr’sheinu l’tova.", "הַיּוֹם תִּדְרְשֵׁנוּ לְטוֹבָה.", "Today, seek us out for good.")
#litany-row("Hayom t’chadesh aleinu shana tova.", "הַיּוֹם תְּחַדֵּשׁ עָלֵינוּ שָׁנָה טוֹבָה.", "Today, renew for us a good year.")
#litany-row("Hayom tishma shav’ateinu.", "הַיּוֹם תִּשְׁמַע שַׁוְעָתֵנוּ.", "Today, hear our cry.")
#litany-row("Hayom t’kabel b’rachamim uvratzon et t’filateinu.", "הַיּוֹם תְּקַבֵּל בְּרַחֲמִים וּבְרָצוֹן אֶת תְּפִלָּתֵנוּ.", "Today, receive our prayer with compassion and with favor.")
#litany-row("Hayom titm’cheinu bimin tzidkecha.", "הַיּוֹם תִּתְמְכֵנוּ בִּימִין צִדְקֶךָ.", "Today, hold us up with Your right hand of justice.",
  note: [After everything the morning has held — creation, remembrance, the shofar's great blasts — the
  service narrows, at the very end, to a single word: _today_. These lines are the surviving core of
  an alphabetical piyyut (Sephardi machzorim sing more than twenty of them); the verbs begin an
  aleph-bet walk — א, ב, ג, ד — that the fuller text carries all the way to _tav_. And to each line
  the room answers _Amen_ — saying yes, out loud, to a year none of us has seen.])
// ======================= KADDISH SHALEM =======================
// K-5: the morning printed no Full Kaddish at all — titkabel appeared three times
// in the volume (each evening, Mincha) and never in the morning service. Sited at
// the Hayom T'am'tzeinu -> Ein Keloheinu seam, where the received order puts it:
// Hayom closes the Musaf material, the Full Kaddish seals it, Ein Keloheinu
// follows. Reused BY REFERENCE from shared/kaddish-shalem.typ, so this printing
// cannot drift from the three that already ship. Note freshly worded — the shared
// default names Friday night and Me'ein Sheva, which is false here.
// R-0803-204 (2026-08-11): the #kaddish-shalem call REMOVED from this seam —
// moved to directly after Avinu Malkeinu per ruling Q-8. The assembly agent adds
// the new call in shirei-tshuvah-FULL.typ; the unit definition is untouched in
// shared/kaddish-shalem.typ. The K-5 siting note above is superseded by Q-8 for
// the placement only; K-5's coverage finding (the morning must print a Full
// Kaddish) still stands. — WAVE-SH.

// ======================= EIN KELOHEINU =======================
// RH-CMP-COV-2-1 (Daniel 2026-07-27). Reused BY REFERENCE from
// shared/concluding-hymns.typ, promoted there in W7-a-i — so this printing
// cannot drift from the shipped Shacharit one, which is what "byte-reuse"
// in the ruling actually requires. SH-37 (Kaveh lead-in + ketoret coda kept,
// Al Tira cut) and RH-1CD-18c (kadoneinu/chadoneinu/ladoneinu) already govern
// the text — nothing is re-decided here. Sited after Hayom T'am'tzeinu, which
// is where the traditional order puts it: Hayom closes the Musaf material and
// Ein Keloheinu follows it.
// R-0803-205 (2026-08-11): the machzor cuts the two preceding verse-paragraphs
// (Kaveh el Adonai + Ein kadosh — old SH-37 keeps them for Shabbat) and sets the
// English under the paragraphs. Both behaviors are params on the shared unit,
// defaults unchanged for Shacharit. — WAVE-SH.
// R-0803-228 (2026-08-12) set split:true here — the deliberate mid-unit break — so that
// Aleinu's spread:"rise" forced verso would be a no-op rather than a wasted blank leaf.
//
// R-0803-513(11) (Daniel, RN-20, 2026-08-24) ASKS FOR EIN KELOHEINU ON ONE PAGE, and
// the executing order expected compaction to be the lever. MEASURED AT THIS TREE IT IS
// NOT: no value of the compaction primitive moves the unit, because the unit is not
// overflowing -- it is being CUT, by this very param. Turning split off is the only
// lever that reaches the ruled outcome, and it costs nothing: Ein Keloheinu comes whole
// onto folio 146, Aleinu follows at 147-148, the machzor drops a page, and NO BLANK LEAF
// IS MANUFACTURED -- the furniture census reports ONE furniture-only page in the volume
// and names it as the Un'taneh Tokef parity leaf at phys 95, nowhere near Aleinu.
// AND THE GUARD IS DOUBLY MOOT, MEASURED: R-0803-228 exists to absorb Aleinu's
// spread:"rise" forced verso, and at this tree Aleinu carries NO SPREAD FLAG AT ALL --
// rule_coverage P9 reads _spread keys=84, non-false=0, every value false. There is no
// forced verso for the split to absorb, so its mechanism costs the page it was built to
// save and the outcome R-0803-513(11) asks for.
// THIS AMENDS R-0803-228 ON MEASUREMENT and is FLAGGED IN THE ORDER'S RETURN for
// Cowork to ratify or reverse -- it is one word either way.
#ein-keloheinu(sec: "Concluding", id: "concluding.ein-keloheinu@rh-shacharit",
  intro: false, interleave: true, split: false)

// =========================== ALEINU ===========================
// RH-1CD-7 (Daniel 2026-07-27, on RH-LITURGY-008 + RH-COVERAGE-007): Aleinu's two
// paragraphs now print in TWO places in this book — here, where the tradition has
// put Aleinu since the middle ages, and at the head of Malchuyot, where it was
// born and where the shofar service cannot do without it. So the four stanzas and
// their four English lines are functions, called from both sites: ONE text, two
// printings, and no way for a Name sweep or a translation pass to move one and
// leave the other (the #39/RH-1B-14 failure mode, measured in W3-C).
// NOT extracted, deliberately: the closing #chatimah (*v'haya Adonai l'melech*) is
// Aleinu's added verse HERE, and in Malchuyot the same verse is already one of the
// ten as a prophetic proof-text — printing it twice inside one blessing is exactly
// the duplication RH-1CD-7 exists to prevent. Nor is the full-prostration ritual
// mark extracted: that staging belongs to this unit alone.
// S-27 (2026-08-11, mirrors evening M-13; propagation Mi-3): the four paragraph
// functions are SPLIT into per-paragraph halves so the Concluding printing can
// interleave each English under its own paragraph and seat the M11 bow glyph —
// while the composite functions below keep their exact signatures and output, so
// shofar.typ's Malchuyot quotation (which calls the composites) does not change.
// The ¶1 translit is split at "kor’im" (RITUAL-MARKS.md M11's anchor) and
// re-concatenated verbatim when bow-mark is false — the WAVE-M1 idiom,
// concluding-body.typ. The glyph prints ONLY where a call site passes
// bow-mark: true, i.e. the Concluding unit below; Malchuyot takes the default.
// No sacred text retyped: every string moved verbatim. — WAVE-SH.
#let aleinu-p1a-he(bow-mark: false, ritual: none) = [
#let ALEINU1-TR-A = "Aleinu l’shabeach la’adon hakol, latet g’dula l’yotzer b’reshit, shelo asanu k’goyei ha’aratzot, v’lo samanu k’mishp’chot ha’adama; shelo sam chelkeinu kahem, v’goraleinu k’chol hamonam. Va’anachnu "
#let ALEINU1-TR-B = "kor’im umishtachavim umodim, lifnei melech malchei ham’lachim, haKadosh baruch hu."
// R-0803-197 REISSUE parity (2026-08-11): character seating, not drawn glyph — see
// concluding-body.typ; extract_feed.py contract (Code hand-back WAVE-M1 §9.3) — WAVE-SH.
#stanza(ritual: ritual, if bow-mark { ALEINU1-TR-A + "°" + ALEINU1-TR-B } else { ALEINU1-TR-A + ALEINU1-TR-B },
  "עָלֵינוּ לְשַׁבֵּחַ לַאֲדוֹן הַכֹּל לָתֵת גְּדֻלָּה לְיוֹצֵר בְּרֵאשִׁית שֶׁלֹּא עָשָׂנוּ כְּגוֹיֵי הָאֲרָצוֹת וְלֹא שָׂמָנוּ כְּמִשְׁפְּחוֹת הָאֲדָמָה שֶׁלֹּא שָׂם חֶלְקֵנוּ כָּהֶם וְגוֹרָלֵנוּ כְּכָל הֲמוֹנָם. וַאֲנַחְנוּ כּוֹרְעִים וּמִשְׁתַּחֲוִים וּמוֹדִים לִפְנֵי מֶלֶךְ מַלְכֵי הַמְּלָכִים הַקָּדוֹשׁ בָּרוּךְ הוּא.")
]
#let aleinu-p1b-he() = [
#stanza("Shehu noteh shamayim v’yosed aretz, umoshav y’karo bashamayim mima’al, ushchinat uzo b’govhei m’romim. Hu Eloheinu ein od, emet malkeinu efes zulato, kakatuv b’torato: v’yadata hayom vahashevota el l’vavecha, ki Adonai hu ha’Elohim bashamayim mima’al v’al ha’aretz mitachat, ein od.",
  "שֶׁהוּא נוֹטֶה שָׁמַיִם וְיוֹסֵד אָרֶץ, וּמוֹשַׁב יְקָרוֹ בַּשָּׁמַיִם מִמַּעַל, וּשְׁכִינַת עֻזּוֹ בְּגָבְהֵי מְרוֹמִים. הוּא אֱלֹהֵינוּ אֵין עוֹד, אֱמֶת מַלְכֵּנוּ אֶפֶס זוּלָתוֹ, כַּכָּתוּב בְּתוֹרָתוֹ: וְיָדַעְתָּ הַיּוֹם וַהֲשֵׁבֹתָ אֶל לְבָבֶךָ, כִּי יְיָ הוּא הָאֱלֹהִים בַּשָּׁמַיִם מִמַּעַל וְעַל הָאָרֶץ מִתָּחַת, אֵין עוֹד.", label: "As it is written in the Torah")
]
#let aleinu-p1-he(ritual: none) = [
#aleinu-p1a-he(ritual: ritual)
#aleinu-p1b-he()
]
#let al-ken-a-he() = [
#stanza("Al ken n’kaveh l’cha Adonai Eloheinu, lir’ot m’hera b’tif’eret uzecha, l’ha’avir gilulim min ha’aretz, v’ha’elilim karot yikaretun, l’taken olam b’malchut Shaddai. V’chol b’nei vasar yikr’u vishmecha, l’hafnot eilecha kol rish’ei aretz.",
  "עַל כֵּן נְקַוֶּה לְךָ יְיָ אֱלֹהֵינוּ לִרְאוֹת מְהֵרָה בְּתִפְאֶרֶת עֻזֶּךָ, לְהַעֲבִיר גִּלּוּלִים מִן הָאָרֶץ וְהָאֱלִילִים כָּרוֹת יִכָּרֵתוּן, לְתַקֵּן עוֹלָם בְּמַלְכוּת שַׁדַּי. וְכָל בְּנֵי בָשָׂר יִקְרְאוּ בִשְׁמֶךָ, לְהַפְנוֹת אֵלֶיךָ כָּל רִשְׁעֵי אָרֶץ.")
]
#let al-ken-b-he() = [
#stanza("Yakiru v’yed’u kol yosh’vei tevel, ki l’cha tichra kol berech, tishava kol lashon. L’fanecha Adonai Eloheinu yichr’u v’yipolu, v’lichvod shimcha y’kar yitenu, vikab’lu chulam et ol malchutecha, v’timloch aleihem m’hera l’olam va’ed. Ki hamalchut shel’cha hi, ul’olmei ad timloch b’chavod, kakatuv b’toratecha: Adonai yimloch l’olam va’ed.",
  "יַכִּירוּ וְיֵדְעוּ כָּל יוֹשְׁבֵי תֵבֵל כִּי לְךָ תִכְרַע כָּל בֶּרֶךְ, תִּשָּׁבַע כָּל לָשׁוֹן. לְפָנֶיךָ יְיָ אֱלֹהֵינוּ יִכְרְעוּ וְיִפֹּלוּ, וְלִכְבוֹד שִׁמְךָ יְקָר יִתֵּנוּ, וִיקַבְּלוּ כֻלָּם אֶת עֹל מַלְכוּתֶךָ, וְתִמְלֹךְ עֲלֵיהֶם מְהֵרָה לְעוֹלָם וָעֶד. כִּי הַמַּלְכוּת שֶׁלְּךָ הִיא וּלְעוֹלְמֵי עַד תִּמְלוֹךְ בְּכָבוֹד, כַּכָּתוּב בְּתוֹרָתֶךָ: יְיָ יִמְלֹךְ לְעֹלָם וָעֶד.")
]
#let al-ken-nkaveh-he() = [
#al-ken-a-he()
#al-ken-b-he()
]
// R-0803-289 (Daniel, 2026-08-15, amending R-0803-283): the shelo-asanu gloss, keyed at
// the English that carries the line, and printed at MALCHUYOT ALONE. R-0803-283 named two
// "note-less" loci; Mincha measured otherwise — its Aleinu runs through the shared
// aleinu-plain, whose coronation footnote already says this teaching down to its closing
// clause, so the gloss there would print the same sentence twice on one page.
#let SHELO-NOTE = [Shelo asanu — "who did not make us like…" — is the line many liberal books drop. We keep it, hearing its distinction not as superiority but as particular calling: every people in this room has one.]
#let aleinu-p1a-en(shelo-note: false) = [
#if shelo-note { engn("It is upon us to acknowledge the Oneness of Creation, and to celebrate the majesty of it all — we who were not made like the nations of the lands, nor set like the families of the earth; whose portion is not theirs, whose lot is our own. And so we bend, and bow, and give thanks before what is beyond every power, the Holy One of blessing.", SHELO-NOTE) } else { eng("It is upon us to acknowledge the Oneness of Creation, and to celebrate the majesty of it all — we who were not made like the nations of the lands, nor set like the families of the earth; whose portion is not theirs, whose lot is our own. And so we bend, and bow, and give thanks before what is beyond every power, the Holy One of blessing.") }
]
// R-0803-456(3) · F-43 · THE RE-ANCHOR. teaching: carries the Malchuyot teaching note to
// the foot of the page as a footnote on ALEINU ¶1's OWN ENGLISH — the liturgy it explains
// — instead of on the instruction line above it. It defaults to none, so the Concluding
// Aleinu, which shares these three functions verbatim (RH-1CD-7), prints exactly as before
// and the note does NOT double there. This is the same device shelo-note: already is, and
// it is why shofar.typ's old objection — that anything inside these functions would print
// twice — no longer holds: it held only while they took no parameter.
#let aleinu-p1b-en(teaching: none) = [
#if teaching != none { engn("The heavens stretched wide, the earth set on its foundations, glory and strength filling the highest heights — this is our God; there is no other, none else at all. As it is written in the Torah: Know this day and take it to heart, that the Eternal is God in the heavens above and on the earth below; there is no other.", teaching) } else { eng("The heavens stretched wide, the earth set on its foundations, glory and strength filling the highest heights — this is our God; there is no other, none else at all. As it is written in the Torah: Know this day and take it to heart, that the Eternal is God in the heavens above and on the earth below; there is no other.") }
]
#let aleinu-p1-en(shelo-note: false, teaching: none) = [
#aleinu-p1a-en(shelo-note: shelo-note)
#aleinu-p1b-en(teaching: teaching)
]
#let al-ken-a-en() = [
#eng("And so we hope in You, the Eternal our God: soon to see the splendor of Your strength, when every idol and false god is swept from the earth, and the world is mended whole in the oneness of the Almighty. All who live will call on Your Name, and earth’s wrongdoers will turn back to You.")
]
// R-0803-279 (Daniel, 2026-08-14): ¶4 moves to its own English block, so each
// English sits under the Hebrew paragraph it translates — machzor only.
#let al-ken-b-en() = [
#eng("Let the world come to know that every knee bends and every tongue swears true before You. Before You, Eternal our God, may all bow low, honor Your Name, and take on together the obligation of Oneness, soon and always. All is Yours, and forever You endure in glory, as it is written in Your Torah: The Eternal will reign forever and ever.")
]
#let al-ken-nkaveh-en() = [
#al-ken-a-en()
#al-ken-b-en()
]

#startprayer("Aleinu", "עָלֵינוּ", sec: "Concluding", newpage: true, id: "concluding.aleinu@rh-shacharit")

// R-0803-371: the kneel mark MOVED from here to the Great Aleinu at Malchuyot
// (shofar.typ) — the full prostration is traditionally the Musaf Aleinu's, and the
// concluding Aleinu takes a bow. The footnote below says so in words.
// S-27 (2026-08-11, mirrors evening M-13): interleaved — each English under its
// paragraph — and the M11 bow glyph seated inline before "kor’im" at THIS call
// site only (bow-mark: true); Malchuyot's quotation via the composite functions
// is unchanged. — WAVE-SH.
// HANDOFF-CODE-LAYOUT §1 census item 3 (2026-08-20) — ALEINU'S TAIL COMPACTS.
// THE COMPACTION PRIMITIVE, R-0803-205's: set block/par spacing only, existing
// primitives, nothing in book.typ touched, not one word of text changed. Bisected at
// this tree: the tail moved up at 3pt and not at 4pt. Taken with one step of margin so an ordinary
// reflow does not tip the page straight back. 2pt is taken rather than 3 because 2pt is the value R-0803-205 already ruled for
// Yigdal's "compressed hard" — where a hard compression is needed, use the one this
// book has ruled instead of a novel number. This is the one VISIBLY tighter unit in
// the wave and it rides the return for Daniel's eye. Aleinu: 3 pages -> 2, and
// Mourner's Kaddish keeps its fresh start.
#[
#set block(spacing: 2pt)
#set par(spacing: 2pt)
#aleinu-p1a-he(bow-mark: true)
#aleinu-p1a-en()
#aleinu-p1b-he()
#aleinu-p1b-en()
#al-ken-a-he()
#al-ken-a-en()
#al-ken-b-he()
#al-ken-b-en()
#chatimah("V’ne’emar: v’haya Adonai l’melech al kol ha’aretz, bayom hahu yihyeh Adonai echad ushmo echad.",
  "וְנֶאֱמַר: וְהָיָה יְיָ לְמֶלֶךְ עַל כָּל הָאָרֶץ, בַּיּוֹם הַהוּא יִהְיֶה יְיָ אֶחָד וּשְׁמוֹ אֶחָד.")
#engn("And it is said: the Eternal shall be sovereign over all the earth; on that day the Eternal shall be One, and the Name One.",
  [Aleinu was not written to end every service — it began as the opening of the Malchuyot, the
  sovereignty-verses of the shofar service, which is why this is the second time today we have said
  it: once this morning where it was born, and now here, where the tradition later put it and where
  most of the year finds it. At "we bend, and bow," some of us bend the knee and bow; the year's
  full prostration came earlier, at the Great Aleinu. Its second paragraph gave the tradition one of its defining phrases — _l'taken olam_,
  "to mend the world."])
]

// =========================== MOURNER'S KADDISH ===========================
#startprayer("Mourner’s Kaddish", "קַדִּישׁ יָתוֹם", sec: "Concluding", newpage: true, id: "concluding.mourners-kaddish@rh-shacharit")
// S-29 (2026-08-11, ◐): the end-block of English is interleaved — each sentence
// group set under the paragraph it translates, split at the shipped sentence
// boundaries, every byte moved verbatim, none retyped. The teaching note rides
// the chatimah's English, as engn. — WAVE-SH.

// R-0803-471(3): individual practice -> footnote, never an instruction on the page.
#stanza(condnote: [Mourners rise, in body or in spirit; all who wish may stand with them.], "Yitgadal v’yitkadash sh’meh raba. (Amen.) B’alma di v’ra chir’uteh, v’yamlich malchuteh b’chayeichon uvyomeichon uvchayei d’chol beit Yisra’el, ba’agala uvizman kariv, v’imru: Amen.",
  "יִתְגַּדַּל וְיִתְקַדַּשׁ שְׁמֵהּ רַבָּא. (אָמֵן.) בְּעָלְמָא דִּי־בְרָא כִרְעוּתֵהּ וְיַמְלִיךְ מַלְכוּתֵהּ בְּחַיֵּיכוֹן וּבְיוֹמֵיכוֹן וּבְחַיֵּי דְכָל־בֵּית יִשְׂרָאֵל בַּעֲגָלָא וּבִזְמַן קָרִיב וְאִמְרוּ אָמֵן.")
#eng("May the great Name be made great and holy in the world that was created by divine will. May a world made whole take hold in your lifetime and in your days and in the life of all the house of Israel, swiftly and soon — and say: Amen.")
#stanza("Y’he sh’meh raba m’varach l’alam ulalmei almaya.",
  "יְהֵא שְׁמֵהּ רַבָּא מְבָרַךְ לְעָלַם וּלְעָלְמֵי עָלְמַיָּא.", label: "All")
#eng("May the great Name be blessed forever and to all eternity.")
#stanza("Yitbarach v’yishtabach v’yitpa’ar v’yitromam v’yitnase v’yit’hadar v’yit’aleh v’yit’halal sh’meh d’kudsha b’rich hu, l’eila ul’eila mikol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma, v’imru: Amen.",
  "יִתְבָּרַךְ וְיִשְׁתַּבַּח וְיִתְפָּאַר וְיִתְרוֹמַם וְיִתְנַשֵּׂא וְיִתְהַדָּר וְיִתְעַלֶּה וְיִתְהַלָּל שְׁמֵהּ דְקוּדְשָׁא בְּרִיךְ הוּא, לְעֵלָּא וּלְעֵלָּא מִכָּל בִּרְכָתָא וְשִׁירָתָא תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא, וְאִמְרוּ אָמֵן.")
#eng("Blessed and praised, glorified and exalted, raised and honored, uplifted and celebrated be the Name of the Holy One of blessing — far, far beyond any blessing or song, any praise or consolation that can be spoken in the world — and say: Amen.")
#stanza("Y’he sh’lama raba min sh’maya, v’chayim aleinu v’al kol Yisra’el, v’imru: Amen.",
  "יְהֵא שְׁלָמָא רַבָּא מִן שְׁמַיָּא, וְחַיִּים עָלֵינוּ וְעַל כָּל יִשְׂרָאֵל, וְאִמְרוּ אָמֵן.")
#eng("May great peace from heaven, and life, be upon us and upon all Israel — and say: Amen.")
#chatimah("Oseh hashalom bimromav, hu ya’aseh shalom aleinu, v’al kol Yisra’el, v’al kol yosh’vei tevel, v’imru: Amen.",
  "עֹשֶׂה הַשָּׁלוֹם בִּמְרוֹמָיו, הוּא יַעֲשֶׂה שָׁלוֹם עָלֵינוּ, וְעַל כָּל יִשְׂרָאֵל, וְעַל כָּל יוֹשְׁבֵי תֵבֵל, וְאִמְרוּ אָמֵן.")
#engn("May the One who makes the peace in the high places make peace for us, for all Israel, and for all who dwell on earth — and say: Amen.",
  [The Kaddish never mentions death; it is a soaring praise of life and a yearning for a world made
  whole, spoken in the everyday Aramaic once shared across Jewish communities. We add _v'al kol
  yosh'vei tevel_ — "and upon all who dwell on earth" — widening the circle of peace to embrace the
  whole human family.])

// R-0803-27b: this machzor copy harmonizes TO shared/concluding-body.typ's wording (the target,
// which also prints in Shacharit and the evening volume). One locus moves, not three.

// =========================== SHEHECHEYANU (Day 2) ===========================
// HANDOFF-CODE-LAYOUT §1 census item 4 (2026-08-20): Shehecheyanu STARTS FRESH. It
// began mid-page under Mourner's Kaddish's closing lines (folio 153). Page effects
// derived at landing, including the page it leaves behind.
#startprayer("Shehecheyanu & a New Fruit", "שֶׁהֶחֱיָנוּ", sec: "Concluding", id: "concluding.shehecheyanu@rh-shacharit", newpage: true)
// R-0803-471(5): the condition rides on the line as a terse label; the block is retired.
// Order: the fruit blessing PRECEDES Shehecheyanu (R-0803-17, SA OC 225:3) — the
// specific blessing before the general one. MB 225:11 permits the reverse b'di'avad,
// which is what this unit printed until now.
#keeptail[
// R-0803-458(2): mark re-seated onto the line it governs (was a standalone gutter call).
#stanza(ritual: [some hold a new fruit — a pomegranate, a first taste of the season], "Baruch ata Adonai, Eloheinu melech ha’olam, borei p’ri ha’etz.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, בּוֹרֵא פְּרִי הָעֵץ.", label: "On the second day · over the fruit", cond: true)
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, shehecheyanu v’kiy’manu v’higi’anu lazman hazeh.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, שֶׁהֶחֱיָנוּ וְקִיְּמָנוּ וְהִגִּיעָנוּ לַזְּמַן הַזֶּה.", label: "the blessing")
#engn-near("Blessed are You, Eternal our God, Source of the universe, Creator of the fruit of the tree.",
  [On the second day, when the two days of Rosh Hashanah are kept as "one long day," the custom of
  a new fruit — one not yet tasted this season — gives the Shehecheyanu something concrete to hold,
  and quietly answers the shofar service's _Hayom harat olam_, "today the world is born," with a
  taste of something new.])
]
#eng("Blessed are You, Eternal our God, Source of the universe, who has kept us alive, sustained us, and brought us to this moment.")

// =========================== ADON OLAM ===========================
#birkat-kohanim-close(sec: "Concluding", id: "concluding.birkat-kohanim@rh-shacharit")   // R-0803-258 3d.2
#startprayer("Adon Olam", "אֲדוֹן עוֹלָם", sec: "Concluding", newpage: true, id: "concluding.adon-olam@rh-shacharit")
// Psalm 27 cross-reference (RH-CMP-COV-001). L'David is said morning and evening
// through the season; Daniel ruled it SET ONCE, in the Day-1 evening Concluding,
// and pointed to from here and from the second evening.
// HANDOFF-CODE-LAYOUT §1 census item 5 (2026-08-20) — MORNING-MACHZOR ADON OLAM PRINTS WHOLE.
// THE COMPACTION PRIMITIVE, R-0803-205's: set block/par spacing only, existing
// primitives, nothing in book.typ touched, not one word of text changed. Bisected at
// this tree: the split closed at 9pt and not at 10pt. Taken with one step of margin so an ordinary
// reflow does not tip the page straight back. Adon Olam: 2 pages -> 1, every stanza and every line of its English on one page. The
// folded Psalm-27 pointer line stays exactly where it is, at the top of this page.
#[
#set block(spacing: 8pt)
#set par(spacing: 8pt)
#rubric([Psalm 27 is said here — p. #folio-of("econcluding.psalm-27@rh1-maariv").])
// S-30 (2026-08-11): the single running-English block is interleaved — each
// verse's sentences set under the verse they translate, split at the shipped
// sentence boundaries, every byte moved verbatim, none retyped. The teaching
// note rides the chatimah's English, as engn. — WAVE-SH.
#stanza("Adon olam asher malach, b’terem kol y’tzir nivra. L’et na’asa v’cheftzo kol, azai melech sh’mo nikra.",
  "אֲדוֹן עוֹלָם אֲשֶׁר מָלַךְ, בְּטֶרֶם כָּל יְצִיר נִבְרָא. לְעֵת נַעֲשָׂה בְחֶפְצוֹ כֹּל, אֲזַי מֶלֶךְ שְׁמוֹ נִקְרָא.")
#eng("Eternal One of all, who was before any form was created; when all was made by Your will, then was Your name made known.")
#stanza("V’acharei kichlot hakol, l’vado yimloch nora. V’hu haya v’hu hoveh, v’hu yihyeh b’tif’ara.",
  "וְאַחֲרֵי כִּכְלוֹת הַכֹּל, לְבַדּוֹ יִמְלֹךְ נוֹרָא. וְהוּא הָיָה וְהוּא הֹוֶה, וְהוּא יִהְיֶה בְּתִפְאָרָה.")
#eng("And after all has ceased to be, You alone endure, beyond all awe. You were, You are, You will be in glory.")
#stanza("V’hu echad v’ein sheni, l’hamshil lo l’hachbira. B’li reshit b’li tachlit, v’lo ha’oz v’hamisra.",
  "וְהוּא אֶחָד וְאֵין שֵׁנִי, לְהַמְשִׁיל לוֹ לְהַחְבִּירָה. בְּלִי רֵאשִׁית בְּלִי תַכְלִית, וְלוֹ הָעֹז וְהַמִּשְׂרָה.")
#eng("You are One; there is no second to compare or set beside You. Without beginning, without end — Yours is the strength, and Yours all that is.")
#stanza("V’hu Eli v’chai go’ali, v’tzur chevli b’et tzara. V’hu nisi umanos li, m’nat kosi b’yom ekra.",
  "וְהוּא אֵלִי וְחַי גּוֹאֲלִי, וְצוּר חֶבְלִי בְּעֵת צָרָה. וְהוּא נִסִּי וּמָנוֹס לִי, מְנָת כּוֹסִי בְּיוֹם אֶקְרָא.")
#eng("You are my God, my living Redeemer, my Rock in time of trouble; my banner, my refuge, the portion of my cup on the day I call.")
#chatimah("B’yado afkid ruchi, b’et ishan v’a’ira. V’im ruchi g’viyati, Adonai li v’lo ira.",
  "בְּיָדוֹ אַפְקִיד רוּחִי, בְּעֵת אִישַׁן וְאָעִירָה. וְעִם רוּחִי גְּוִיָּתִי, יְיָ לִי וְלֹא אִירָא.")
#engn("Into Your hand I entrust my spirit, when I sleep and when I wake; and with my spirit, my body too — the Eternal is with me, I will not fear.",
  [A song of pure trust, sung to countless melodies. Its closing lines — "into Your hand I entrust
  my spirit… I will not fear" — are the words said at bedtime and at the very end of life; ending
  the morning with them lets the new year open as it will one day close: letting go, and being held.])
]

// =========================== YIGDAL ===========================
// RH-CMP-COV-2-1. Reused BY REFERENCE (see above). SH-38 governs the three
// hard-doctrine lines — they print plainly, with the footnote; do NOT re-decide.
// TOFU-1 removed this unit's two stray ta'amim, which printed as boxes; because
// this is a reference and not a copy, that fix arrives here automatically.
// Last unit in the book's morning, exactly as Shacharit closes.
// R-0803-205 (2026-08-11): "compressed hard" — the machzor takes the shared
// unit's compact setting (tightened vertical space, English under the verse
// groups); the Shacharit default is unchanged. — WAVE-SH.
#yigdal(sec: "Concluding", id: "concluding.yigdal@rh-shacharit", compact: true)

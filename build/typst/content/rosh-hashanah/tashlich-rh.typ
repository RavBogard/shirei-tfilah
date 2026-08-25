#import "../../book.typ": *

// ============================================================================
// TASHLICH · Casting Away (HANDOFF-MACHZOR-DRAFTING Wave 3, RH-MIN-2/4). A
// standalone back-of-book section: the RH-afternoon ritual of casting the
// year’s failings into living water. TWO passages:
//   · Micah 7:18–20 — the core (v19’s v’tashlich names the ritual). Sourced from
//     Sefaria “Miqra according to the Masorah” VERBATIM, ta’amim + sof-pasuk kept
//     (chanted/read, RH-MIN-4); no Tetragrammaton in these verses. Rendered ts().
//   · Psalm 118:5–9 — the customary companion. REUSED verbatim from the house
//     Hallel (content/shacharit/hallel.typ) so the two never drift; house יְיָ form,
//     rendered as one stanza exactly as Hallel sets it.
// English/transliteration/footnotes: RATIFIED AS PRINTED by Daniel — RH-1B2-6(a),
// 2026-07-29. The Micah English keeps the house second-person/degendered voice (the
// Hebrew is 3rd-person) and reads chatotam “their sins” as “our sins” — the
// ritual’s first-person pull. Both stand; the footnote now DISCLOSES the “their”,
// so the page does not quietly re-person the prophet.
// ============================================================================
#let tashlich-rh(sec: "Tashlich", stem: "tashlich.", occ: "@rh1-tashlich") = [
#startprayer("At the Water’s Edge", "עַל הַמַּיִם", sec: sec, unit: "Tashlich", id: stem + "tashlich" + occ)

#conditional([On Shabbat: held the second day.])

// ===================== MICAH 7:18–20 (chanted, ta’amim) =====================
#ts("Mi El kamocha, nosei avon v’over al pesha lish’erit nachalato. Lo hechezik la’ad apo, ki chafetz chesed hu.",
  "מִי־אֵ֣ל כָּמ֗וֹךָ נֹשֵׂ֤א עָוֺן֙ וְעֹבֵ֣ר עַל־פֶּ֔שַׁע לִשְׁאֵרִ֖ית נַחֲלָת֑וֹ לֹֽא־הֶחֱזִ֤יק לָעַד֙ אַפּ֔וֹ כִּֽי־חָפֵ֥ץ חֶ֖סֶד הֽוּא׃", label: "Micah 7:18–20")
#ts(ritual: [some empty their pockets, or scatter crumbs, or simply open their hands], "Yashuv y’rachameinu, yichbosh avonoteinu. V’tashlich bimtzulot yam kol chatotam.",
  "יָשׁ֣וּב יְרַחֲמֵ֔נוּ יִכְבֹּ֖שׁ עֲוֺנֹתֵ֑ינוּ וְתַשְׁלִ֛יךְ בִּמְצֻל֥וֹת יָ֖ם כׇּל־חַטֹּאותָֽם׃")
#ts("Titen emet l’Ya’akov, chesed l’Avraham, asher nishbata la’avoteinu mimei kedem.",
  "תִּתֵּ֤ן אֱמֶת֙ לְיַֽעֲקֹ֔ב חֶ֖סֶד לְאַבְרָהָ֑ם אֲשֶׁר־נִשְׁבַּ֥עְתָּ לַאֲבֹתֵ֖ינוּ מִ֥ימֵי קֶֽדֶם׃")
#engn("Who is a God like You — bearing wrongdoing, passing over the failings of the remnant of Your people? You do not hold on to anger forever, for You delight in love.",
  [Tashlich moves off a Shabbat first day for two reasons the tradition gives together: nothing is carried to the water, and nothing is cast into it. On the second day both are permitted and the practice keeps its place in the festival.])
#eng("You will take us back in mercy; You will tread our wrongdoings underfoot — and You will cast all our sins into the depths of the sea.")
#engn("You will give truth to Jacob, and love to Abraham — as You swore to our ancestors in days long past.",
  [Tashlich takes its name from one word here: _v’tashlich_, “and You will cast” (Micah 7:19). These are the closing verses of Micah’s book, and the prophet seems to sign his name into them: _Mi El kamocha_, “who is a God like You,” echoes _Michah_ — “who is like God?” The custom of saying them beside moving water is first recorded in fifteenth-century Germany: what we let go of is carried away. One liberty is taken here: the Hebrew reads _chatotam_, “_their_ sins” — Micah is speaking of the remnant of Israel — and we say “our sins,” because at the water’s edge the prayer stops being about anyone else.])

// ===================== PSALM 118:5–9 (sung; reused from Hallel) =====================
#rubric([And the companion song, from Hallel:])
#stanza("Min hameitzar karati Yah, anani vamerchav Yah. Adonai li lo ira, ma ya’aseh li adam. Adonai li b’oz’rai, va’ani er’eh v’son’ai. Tov lachasot ba’Adonai mib’toach ba’adam. Tov lachasot ba’Adonai mib’toach bindivim.",
  "מִן־הַמֵּצַר קָרָאתִי יָּהּ עָנָנִי בַמֶּרְחָב יָהּ. יְיָ לִי לֹא אִירָא מַה־יַּעֲשֶׂה לִי אָדָם. יְיָ לִי בְּעֹזְרָי וַאֲנִי אֶרְאֶה בְשֹׂנְאָי. טוֹב לַחֲסוֹת בַּיְיָ מִבְּטֹחַ בָּאָדָם. טוֹב לַחֲסוֹת בַּיְיָ מִבְּטֹחַ בִּנְדִיבִים.", label: "Psalm 118:5–9")
#engn("From the narrow place I called to Yah, and Yah answered me with wide-open space. The Eternal is with me — I will not be afraid; what can a mere mortal do to me? The Eternal is with me, among those who help me; I will yet see my enemies fall. Better to shelter in the Eternal than to trust in mortals; better to shelter in the Eternal than to trust in the powerful.",
  [_Min hameitzar_ — from the narrow place. These verses of Hallel (Psalm 118:5–9) are Tashlich’s most common companion, and at the water’s edge the promise turns almost literal: the cry goes out from the tight place, and the answer is the _merchav_, the wide-open. The tradition hears the same shape in the shofar — narrow where the breath enters, wide where the sound comes out.])
]

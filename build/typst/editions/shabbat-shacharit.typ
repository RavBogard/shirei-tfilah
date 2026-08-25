// ============================================================================
// EDITION MANIFEST — Shirei Shabbat · Shacharit (Shabbat MORNING volume)
// The morning companion to the Friday-night Shirei Shabbat, in the SHIREI
// TFILAH family (AR-6). Sibling of shabbat-maariv.typ and shirei-tshuvah.typ.
// ----------------------------------------------------------------------------
// AR-1 (QS-ARCH): each volume is a small manifest module consumed by book.typ.
// This file holds everything volume-specific — the unit registry, display
// aliases, rail captions, wordmark, series mark, title metadata, and the count
// of front-of-book "opener" sections. book.typ stores no volume of its own; it
// receives this dict via `#show: book.with(edition: EDITION)`.
//
// FIRST-DRAFT NOTE (2026-07-11, Code): built per HANDOFF-SHACHARIT-WIRING.md
// from the ruled specs (planning/shacharit/spec-*.md) and RULINGS-STAGED.md
// (SH-10..SH-41). Captions from CAPTIONS-DRAFT.md; source of truth stays
// liturgy-map/CAPTIONS.md. GOLD DISCIPLINE (SH-16/31/40): gold = exactly the
// five convergence lines (Sh'ma Exodus close · Amidah K'dushah · Ga'al Yisrael
// sea-crossing · Oseh Shalom · Torah-lift) + the five Hallel refrains; every
// other seal uses the non-gold #sealn helper.
//
// SIX movement openers (opener-count: 6). A 7th section, "Hallel & Kiddush",
// is BACK MATTER — rail-only, beyond opener-count (mirrors the evening book's
// "Seasonal & Kiddush"): Hallel (festival) + Kiddusha Rabbah, reached by a
// "turn to p. NN" pointer at each liturgical point (SH-11c / SH-35).
// ============================================================================

// ---------------- UNITS registry ---------------------------------------------
// Mirrors the sectionopener() item lists in shirei-shabbat-SHACHARIT.typ.
#let _units=(
  (name:"Awakening", units:(
    "Modah / Modeh Ani","Mah Tovu","Asher Yatzar","Elohai N’shamah","Birchot HaShachar",
    "Birkot HaTorah","Eilu D’varim","Hareini","Hineh Mah Tov","Lev Tahor","Hodu")),
  (name:"P’sukei D’zimra", units:(
    "Baruch She’amar","Psalm 91","Psalm 92","Ashrei","Psalm 150","Nishmat Kol Chai",
    "Shochein Ad","Yishtabach","Chatzi Kaddish")),
  (name:"Sh’ma & Its Blessings", units:(
    "Bar’chu","Yotzer Or","Ahavah Rabbah","The Sh’ma","V’ahavta & Tzitzit","Emet v’Yatziv","Mi Chamocha")),
  (name:"The Amidah", units:(
    "We Open Our Lips","Avot v’Imahot","G’vurot","Kedushah","K’dushat HaYom","Avodah","Modim",
    "Birkat Kohanim","Sim Shalom","Elohai N’tzor")),
  (name:"The Torah Service", units:(
    "Ein Kamocha","Vay’hi Binso’a","Av HaRachamim","Sh’ma","L’cha Adonai HaGedulah",
    "Blessing Before the Torah","Blessing After the Torah","Birkat HaGomel","Mi Shebeirach — Healing",
    "El Na R’fa Na","V’zot HaTorah","Haftarah Blessing","Blessings After the Haftarah",
    "Blessing the New Month","Y’halelu","Psalm 29","Eitz Chayim")),
  (name:"Concluding", units:(
    "Ein Keloheinu","Aleinu","Mourner’s Kaddish","Kaddish Shalem","Birkat Kohanim","Adon Olam","Yigdal")),
  // BACK MATTER — rail-only (beyond opener-count 6), like the evening book's
  // "Seasonal & Kiddush": Hallel (festival) + the morning Kiddush.
  (name:"Hallel & Kiddush", units:(
    "Blessing before the Hallel","Psalm 113","Psalm 114","Psalm 115","Psalm 116","Psalm 117","Psalm 118",
    "Blessing after the Hallel","Kiddusha Rabbah")),
  // BACK MATTER — rail-only: the compressed 19-unit reserve (R-0803-21 §4;
  // canonical order R-0803-111; reuses the same unit NAMES per R-0803-61, so
  // captions/_spread need zero new keys for it) and the seasonal morning
  // subset (R-0803-25 / R-0803-112).
  (name:"The Full P’sukei D’zimra", units:(
    "Baruch She’amar","Hodu — David’s Song","Psalm 100","Mizmor Shir","Psalm 91","Psalm 92",
    "Psalm 93","Psalm 84","Yehi Chevod","Ashrei","Psalm 146","Psalm 147","Psalm 148",
    "Psalm 149","Psalm 150","Az Yashir","Nishmat Kol Chai","Shochein Ad","Yishtabach")),
  (name:"Seasonal", units:(
    "Rise and Come","For the Miracles","In the Days of Mordechai","Remember Us for Life",
    "Shehecheyanu")),
)

// English display titles whose stem differs from the registry unit name.
// Keys are lowercased stems (the part of `en` before "·", trimmed).
//
// R-0803-383 gave this dict a second job — it is also the recorder for AR-3 ids whose
// slug differs from the unit's display name, which is what feed check 2 reads it for.
// R-0803-407 (P3) records this volume's two. Keyed in the ID-SLUG form (hyphens), never
// as a display stem, so a recorder row can never reroute a title; the full reasoning,
// with the near-miss that proved it, is in editions/shirei-tshuvah.typ.
#let _aliases=(
  // Yotzer Or sub-poems / Amidah sub-marks
  "el adon":                      "Yotzer Or",
  "yism'chu":                     "K’dushat HaYom",
  // reused evening Amidah blessing titles → morning registry names
  "our fathers and mothers":      "Avot v’Imahot",
  "draw near":                    "Avodah",
  "we give thanks":               "Modim",
  "modim d'rabbanan":             "Modim",
  "my god, guard my tongue":      "Elohai N’tzor",

  // ---- R-0803-383 recorder rows (R-0803-407 P3) — id-slug ↔ display name --------
  "tahor-lev":                    "Lev Tahor",  // awakening.tahor-lev@shabbat-shacharit
  "shma-procession-call":         "Sh’ma",      // torah.shma-procession-call@shabbat-shacharit

  // R-0803-409 (A3R): the retitle to "Haftarah Blessing" leaves the AR-3 id on its old
  // stem, as ids must. Recorded, not left for check 2 to find.
  "blessing-before-the-haftarah": "Haftarah Blessing",  // torah.blessing-before-the-haftarah@shabbat-shacharit

  // R-0803-518(3), 2026-08-24: the Shabbat Shacharit heading mirrors the machzor's ruled
  // form, "Modah / Modeh Ani", at every surface. The AR-3 id keeps its old stem, as ids
  // must, so slug(name) is "modah-/-modeh-ani" while the unit-slug stays "modeh-ani".
  // Recorded here rather than left for check 2 to find -- the same class and the same
  // remedy as the Haftarah Blessing row directly above, and the same row READ-WAVE-2 put
  // in the machzor's own manifest for its copy of this unit. _aliases is parsed per
  // volume from that volume's manifest, so each book records its own.
  "modeh-ani":                    "Modah / Modeh Ani",  // awakening.modeh-ani@shabbat-shacharit
)

// ---------------- CAPTIONS -----------------------------------------------------
// One "what's happening now" line per unit (from CAPTIONS-DRAFT.md; source of
// truth stays liturgy-map/CAPTIONS.md — edit it first, then re-wire here).
#let _captions=(
  // I · Awakening
  "Modah / Modeh Ani": "The first words of the day — gratitude for another chance at life.",
  "Mah Tovu": "We cross the threshold with Balaam’s blessing — \"how good are your tents\" — a prayer of arrival.",
  "Asher Yatzar": "A blessing astonished that the working body holds together at all.",
  "Elohai N’shamah": "Our souls — who we yet could become — are waiting for us.",
  "Birchot HaShachar": "Blessings for the mundanely miraculous moments of the morning.",
  "Birkot HaTorah": "A blessing over learning — that our days should be full of growth.",
  "Eilu D’varim": "Torah as a process that is lived and nurtured and grown.",
  "Hareini": "One intention before we begin: to love your neighbor as yourself.",
  "Hineh Mah Tov": "A pilgrim song of the plainest good — kin, together — turning the room into what it sings.",
  "Lev Tahor": "One verse of return — not \"make me good,\" but \"make me new,\" from the inside.",
  "Hodu": "The smallest whole prayer — give thanks, it is good, the love is forever.",
  // II · P'sukei D'zimra
  "Baruch She’amar": "The mystical power of words: becoming follows speaking.",
  "Hodu — David’s Song": "David’s song before the Ark — thanksgiving woven from older thanksgiving.",
  "Mizmor Shir": "A song of healing — weeping lingers for a night, but joy comes with the morning.",
  "Ashrei": "An acrostic of joy — one of the earliest Jewish liturgies.",
  "Psalm 146": "The first of the closing Halleluyah psalms — trust not in princes, but in the One who frees and feeds.",
  "Psalm 147": "The One who names every star also heals the broken-hearted.",
  "Psalm 148": "All creation in one chorus — angels, stars, sea-monsters, cedars, rulers, children.",
  "Psalm 149": "A new song, with dancing — and a hard turn toward judgment we print whole.",
  "Psalm 150": "The last psalm — every instrument, until the song is handed to everything that breathes.",
  "Yehi Chevod": "A mosaic of verses — we make our plans, but a deeper counsel holds.",
  "Az Yashir": "The first song in the Torah — sung on the far shore, in freedom’s first hour.",
  "Nishmat Kol Chai": "If our mouths were oceans of song, still not enough — and we praise anyway.",
  "Shochein Ad": "Praise rising through the upright, the just, the faithful — into the whole assembly.",
  "Yishtabach": "The seal of the verses of song — fifteen sh’vachot, closing the full path through P’sukei D’zimra.",
  "Psalm 100": "The thanksgiving psalm — serve with joy, come before the Presence with song.",
  "Psalm 91": "A psalm of shelter — sung against fear itself, choosing trust over dread.",
  "Psalm 92": "The song for the day of Shabbat — pointing past the week toward the day that is all rest.",
  "Psalm 93": "The psalm of Friday itself — creation crowned, the world standing firm against the flood.",
  "Psalm 84": "How lovely is Your dwelling — even the sparrow finds a home; the valley of tears becomes a place of springs.",
  "Chatzi Kaddish": "A seam in the service — the psalms of praise are sealed, and we turn toward Bar’chu, the call to prayer.",
  // III · Sh'ma & Its Blessings
  "Bar’chu": "We call one another to bless — turning toward each other like spokes toward one center.",
  "Yotzer Or": "The first blessing of the Sh’ma — a moment of smallness, of taking a cosmic perspective.",
  "Ahavah Rabbah": "The second blessing of the Sh’ma — our connections and obligations to each other.",
  "The Sh’ma": "The line we say lying down and rising up, and hope to say last of all — Israel’s whole faith in six words.",
  "V’ahavta & Tzitzit": "The first paragraph of the Sh'ma, and the fringes that remember it — we must live our values, not just proclaim them.",
  "Emet v’Yatziv": "The Sh’ma’s last word, carried over and answered: what we just said is true — and the blessing of g’ulah begins.",
  "Mi Chamocha": "The song at the shore, sung again this morning — the moment slavery broke open and a people first sang free.",
  // IV · The Amidah
  "We Open Our Lips": "Before we ask for anything, we ask only to be able to pray — one borrowed verse as the doorway in.",
  "Avot v’Imahot": "We stand in a court we inherited — connected to the past, and obligated to the present because of it.",
  "G’vurot": "We are obligated to a future beyond our own lifetime — the same power that revives holds every debt we owe forward.",
  "Kedushah": "When the Amidah is sung aloud, the room becomes one voice — reaching for the song the prophets heard the angels sing.",
  "K’dushat HaYom": "The Shabbat blessing: rest not as something earned, but as something everyone is owed.",
  "Avodah": "We ask that what we do because we believe it's for the good turns out, in truth, to be for the good.",
  "Modim": "The blessing that stops to count the ordinary — breath, morning, the body’s small mercies — the miracles we forget are miracles.",
  "Birkat Kohanim": "The oldest blessing we have — Aaron’s words, lifted over the whole room.",
  "Sim Shalom": "The Amidah ends where it has been reaching all along — peace, the whole word for wholeness.",
  "Elohai N’tzor": "It begins by asking to guard the tongue, then opens a silence — room to pour in whatever we could not say aloud.",
  // V · The Torah Service
  "Ein Kamocha": "We celebrate the pageantry and majesty of text.",
  "Vay’hi Binso’a": "The ark opens; we carry the Torah out, as Moses moved it through the wilderness.",
  "Av HaRachamim": "A memorial for communities martyred \"for the sanctification of the Name.\"",
  "Sh’ma": "The Sh’ma to a raised scroll — call and response — as we repeat these ancient words.",
  "L’cha Adonai HaGedulah": "The hakafah — the Torah walks among us; we reach to touch it as it passes.",
  "Blessing Before the Torah": "We bless before we read — Bar’chu again, this time a doorway into the words.",
  "Blessing After the Torah": "A blessing as we close the Torah reading.",
  "Birkat HaGomel": "A blessing for coming through — thanks for a goodness we did not earn.",
  "Mi Shebeirach — Healing": "We name those in need of healing — a complete healing of body and spirit.",
  "El Na R’fa Na": "Moses’ five-word plea for his sister — our cry for all who are ill.",
  "V’zot HaTorah": "The scroll lifted open — we point and sing: this is the Torah itself.",
  "Haftarah Blessing": "Before the prophets: a blessing for those who spoke truth in truth.",
  "Blessings After the Haftarah": "Four blessings after the prophets — the words are true, so let the promise be kept.",
  "Blessing the New Month": "On the Shabbat before the new moon: we bless the month to come.",
  "Y’halelu": "The Torah lifted to go home — one last call and answer.",
  "Psalm 29": "Seven times the voice of HaShem — thunder, then, at the end, peace.",
  "Eitz Chayim": "The scroll goes home — a tree of life — turn us back, make our days new.",
  // VI · Concluding
  "Ein Keloheinu": "A ladder of four names for the One, sung twice over — the letters themselves spelling amen.",
  "Aleinu": "The seal of every service: a vision where everyone is obligated to each other — a fantasy of power spoken from powerlessness.",
  "Mourner’s Kaddish": "Mourners rise; the community answers, and no one grieves alone — a prayer for the dead with no word for death.",
  "Kaddish Shalem": "The full Kaddish seals the service — asking, beyond every praise, that the prayers just offered be received.",
  "Adon Olam": "The service ends the way it began: in song. Adon Olam is the melody that carries us out.",
  "Yigdal": "Maimonides’ thirteen principles, set to song.",
  // Back matter · Hallel & Kiddush
  "Blessing before the Hallel": "The blessing that opens the festival’s great song of praise — Psalms 113 through 118.",
  "Psalm 113": "Praise from the rising of the sun to its setting — the God who stoops to lift the poor.",
  "Psalm 114": "The sea fled and the mountains danced — the Exodus remembered as a dance of creation.",
  "Psalm 115": "Not to us — but to the Name. Idols that cannot speak, and a God who remembers.",
  "Psalm 116": "Pulled back from the edge — I will lift the cup of deliverance and call the Name.",
  "Psalm 117": "Two verses, and the joy turns outward — praise for every nation and people.",
  "Psalm 118": "From the narrow place to wide-open joy — the great refrains the whole room sings.",
  "Blessing after the Hallel": "The Hallel seals itself with a cascade of praise — blessed is the One sung in songs.",
  "Kiddusha Rabbah": "The \"great Kiddush\" of Shabbat morning — two words of Torah on the seventh day, and the cup.",
)

// ---------------- SPREAD flags (SPREAD-1) ------------------------------------
// Per-unit spread-integrity flag, read by startprayer/submark in book.typ (AR-1),
// same as captions/aliases. Values: false | true | "flow". Shacharit carries the
// field with all-false/"flow" defaults only (SPREAD-3 pilots scene-grammar in the
// machzor, not here). EXHAUSTIVE: the assert fails the compile if _units drifts.
#let _spread=(
  // I · Awakening
  "Modah / Modeh Ani": false, "Mah Tovu": false, "Asher Yatzar": false, "Elohai N’shamah": false,
  "Birchot HaShachar": false, "Birkot HaTorah": false, "Eilu D’varim": false, "Hareini": false,
  "Hineh Mah Tov": false, "Lev Tahor": false, "Hodu": false, "Chatzi Kaddish": false,
  // II · P'sukei D'zimra
  "Baruch She’amar": false, "Hodu — David’s Song": false, "Mizmor Shir": false, "Ashrei": false,
  "Psalm 146": false, "Psalm 147": false, "Psalm 148": false, "Psalm 149": false, "Psalm 150": false,
  "Yehi Chevod": false, "Az Yashir": false, "Nishmat Kol Chai": false, "Shochein Ad": false,
  "Yishtabach": false, "Psalm 100": false, "Psalm 91": false, "Psalm 92": false, "Psalm 93": false,
  "Psalm 84": false,
  // III · Sh'ma & Its Blessings
  "Bar’chu": false, "Yotzer Or": false, "Ahavah Rabbah": false, "The Sh’ma": false,
  "V’ahavta & Tzitzit": false, "Emet v’Yatziv": false, "Mi Chamocha": false,
  // IV · The Amidah
  "We Open Our Lips": false, "Avot v’Imahot": false, "G’vurot": false, "Kedushah": false,
  "K’dushat HaYom": false, "Avodah": false, "Modim": false, "Birkat Kohanim": false,
  "Sim Shalom": false, "Elohai N’tzor": false,
  // V · The Torah Service
  "Ein Kamocha": false, "Vay’hi Binso’a": false, "Av HaRachamim": false,
  "Sh’ma": false, "L’cha Adonai HaGedulah": false,
  "Blessing Before the Torah": false, "Blessing After the Torah": false, "Birkat HaGomel": false,
  "Mi Shebeirach — Healing": false, "El Na R’fa Na": false, "V’zot HaTorah": false,
  "Haftarah Blessing": false, "Blessings After the Haftarah": false,
  "Blessing the New Month": false, "Y’halelu": false, "Psalm 29": false, "Eitz Chayim": false,
  // VI · Concluding
  "Ein Keloheinu": false, "Aleinu": false, "Mourner’s Kaddish": false, "Kaddish Shalem": false,
  "Adon Olam": false, "Yigdal": false,
  // Back matter · Hallel & Kiddush
  "Blessing before the Hallel": false, "Psalm 113": false, "Psalm 114": false, "Psalm 115": false,
  "Psalm 116": false, "Psalm 117": false, "Psalm 118": false, "Blessing after the Hallel": false,
  "Kiddusha Rabbah": false,
  // Back matter · Seasonal (Wave B; evening precedent: no captions, spread false)
  "Rise and Come": false, "For the Miracles": false, "In the Days of Mordechai": false,
  "Remember Us for Life": false, "Shehecheyanu": false,
)
// Cross-asserts (SPREAD-1 / BET-4 drift guard): parallel name-keyed dicts must stay
// in sync with _units. Compile-time, fail-loud, byte-identical output.
#{
  let _names=()
  for _s in _units { for _u in _s.units { _names.push(_u) } }
  for _u in _names { assert(_u in _spread, message: "manifest (shabbat-shacharit): unit '" + _u + "' has no _spread entry") }
  for _k in _spread.keys() { assert(_k in _names, message: "manifest (shabbat-shacharit): _spread key '" + _k + "' is not a unit in _units") }
  for _v in _aliases.values() { assert(_v in _names, message: "manifest (shabbat-shacharit): alias target '" + _v + "' is not a unit in _units") }
}

// ---------------- the manifest -----------------------------------------------
#let EDITION=(
  printing: (mark: none, full: "Printed 5787 · 2026"),  // R-0803-125: no year in the running footer; an ordinal mark returns here only when a SECOND pagination enters pew use
  wordmark: "SHIREI SHABBAT",
  series: "Shirei Tfilah",
  title: (en: "Shirei Shabbat", full: "Shirei Shabbat · Shabbat Morning", he: "שִׁירֵי שַׁבָּת"),
  opener-count: 6,
  units: _units,
  sections: _units.map(s => s.name),
  aliases: _aliases,
  captions: _captions,
  spread: _spread,
)

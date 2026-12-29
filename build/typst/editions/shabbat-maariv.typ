// ============================================================================
// EDITION MANIFEST — Shirei Shabbat · Songs of Shabbat (Friday-night Ma'ariv)
// ----------------------------------------------------------------------------
// AR-1 (QS-ARCH, 2026-07-09): each volume is a small manifest module consumed
// by book.typ. This file holds everything volume-specific — the unit registry,
// display aliases, rail captions, wordmark, title metadata, and the count of
// front-of-book "opener" sections. book.typ stores no volume of its own; it
// receives this dict via `#show: book.with(edition: EDITION)` and reads it
// through the `ss-edition` state.
//
// SOURCE OF TRUTH DISCIPLINE (unchanged): rail captions are governed by
// liturgy-map/CAPTIONS.md — edit it first, then re-wire `captions` here, and
// nowhere else. `units` mirrors the sectionopener() item lists in
// shirei-shabbat-FULL.typ (keep them in sync per FORK-YOUR-OWN.md §3).
//
// Moved verbatim from book.typ on 2026-07-09 (ARCH W2). No liturgical content
// changed — this is a pure relocation.
// ============================================================================

// ---------------- UNITS registry ---------------------------------------------
// Mirrors the sectionopener() item lists in shirei-shabbat-FULL.typ.
// startprayer() resolves the current unit against these names (see
// unit-lookup in book.typ); the rail's expanded list renders from here too.
#let _units=(
  (name:"Kabbalat Shabbat", units:(
    "Lighting the Candles","Shalom Aleichem","Yedid Nefesh","Psalm 95",
    "Psalm 96","Psalm 97","Psalm 98","Psalm 99","Psalm 29","Ana B’koach",
    "L’cha Dodi","Psalm 92","Psalm 93","Chatzi Kaddish")),
  (name:"Sh’ma & Its Blessings", units:(
    "Bar’chu","Ma’ariv Aravim","Ahavat Olam","The Sh’ma","V’ahavta & Tzitzit",
    "Emet v’Emunah","Mi Chamocha","Hashkivenu","V’shamru","Chatzi Kaddish")),
  (name:"Amidah", units:(
    "The Amidah","Imahot v’Avot","G’vurot","K’dushat HaShem",
    "K’dushat HaYom","Avodah","Modim","Shalom Rav","Elohai N’tzor",
    "Vayechulu","Me’ein Sheva","Kaddish Shalem")),
  (name:"Concluding", units:(
    "Kiddush","Aleinu","Mourner’s Kaddish","Birkat Kohanim",
    "Adon Olam","Yigdal")),
  // v8 A12: back-matter section so the rail stops falsely showing "Concluding"
  // across the seasonal/Kiddush pages. Not one of the four evening movements,
  // so the section OPENERS list only the first `opener-count` sections; the
  // rail (a fuller map) shows all five.
  (name:"Additions", units:(
    "Counting the Omer","Ya’aleh V’yavo","Al HaNisim",
    "Remember Us for Life","Festival Kiddush","Hanukkah Candles","Psalm 27","K’dushat HaYom for Festivals","Shehecheyanu","Mi Shebeirach")),
)

// English display titles in the content files that don't share a prefix with
// their registry unit name. Keys are lowercased stems (the part of `en`
// before "·", trimmed); values are canonical unit names from `_units`.
#let _aliases=(
  "rise and come":                "Ya’aleh V’yavo",
  "for the miracles":             "Al HaNisim",
  "lighting the shabbat candles": "Lighting the Candles",
  "mi shebeirach healing":        "Mi Shebeirach",
  "festival amidah":              "K’dushat HaYom for Festivals",
  "the silent amidah":            "The Amidah",
  "we open our lips":             "The Amidah",
  "avot v'imahot":               "Imahot v’Avot",
  "our fathers and mothers":      "Imahot v’Avot",
  "divine power":                 "G’vurot",
  "the holiness of the name":     "K’dushat HaShem",
  "the holiness of the day":      "K’dushat HaYom",
  "draw near":                    "Avodah",
  "we give thanks":               "Modim",
  "abundant peace":               "Shalom Rav",
  "my god, guard my tongue":      "Elohai N’tzor",
  "priestly blessing":            "Birkat Kohanim",
)

// ---------------- CAPTIONS -----------------------------------------------------
// One "what's happening now" line per unit, shown below the accordion rail.
// FINAL COPY — wired 2026-07-05 from liturgy-map/CAPTIONS.md ("CAPTIONS
// dictionary (for book-v2.typ)" section; 41 approved lines, ALTs resolved).
// Edit CAPTIONS.md first, then re-wire here — and nowhere else. The last two
// keys ("Seasonal Insertions", "Kiddush") cover the back-matter families and
// stay unused until the rail learns back matter.
#let _captions=(
  "Lighting the Candles": "The candle blessing that begins Shabbat.",
  "Shalom Aleichem": "The song that greets the angels of Friday night.",
  "Yedid Nefesh": "A love song before the psalms begin.",
  "Psalm 95": "The first of six psalms, one for each day of the week that is ending.",
  "Psalm 96": "The second psalm: a call for all the earth to sing.",
  "Psalm 97": "The third psalm: a picture of a world ruled by justice.",
  "Psalm 98": "The fourth psalm: the song of the sea, the rivers, and the mountains.",
  "Psalm 99": "The fifth psalm: praise for a world alight with justice.",
  "Psalm 29": "The sixth psalm: the Divine Voice in the thunderstorm.",
  "Ana B’koach": "A mystical poem where every word holds a letter of a Divine Name.",
  "L’cha Dodi": "The song that welcomes Shabbat as a bride, written in Tzfat in the 1500s.",
  "Psalm 92": "The psalm for Shabbat, sung by the Levites in the Temple.",
  "Psalm 93": "The Levites’ psalm for Friday, the last psalm of Kabbalat Shabbat.",
  "Bar’chu": "The call to prayer that opens the evening service.",
  "Ma’ariv Aravim": "The first blessing before the Sh’ma: praise for the coming of evening.",
  "Ahavat Olam": "The second blessing before the Sh’ma: the Eternal’s love, shown in the gift of Torah.",
  "The Sh’ma": "The central statement of Jewish belief.",
  "V’ahavta & Tzitzit": "Three passages of Torah: love, mitzvot, and the memory of the Exodus.",
  "Emet v’Emunah": "The first blessing after the Sh’ma: freedom from Egypt.",
  "Mi Chamocha": "The song Israel sang at the sea.",
  "Hashkivenu": "The second blessing after the Sh’ma: shelter through the night.",
  "V’shamru": "The Torah’s verses on Shabbat as a sign of the covenant.",
  "Chatzi Kaddish": "The Half Kaddish, which marks the end of a section of the service.",
  "The Amidah": "The central prayer of the service, said standing.",
  "Imahot v’Avot": "The first blessing: our ancestors, by name.",
  "G’vurot": "The second blessing: the power that gives and sustains life.",
  "K’dushat HaShem": "The third blessing: the holiness of the Divine Name.",
  "K’dushat HaYom": "The fourth blessing: the holiness of Shabbat.",
  "Avodah": "The fifth blessing: a hope that our prayers are accepted.",
  "Modim": "The sixth blessing: thanks for everyday miracles.",
  "Shalom Rav": "The seventh and last blessing: a prayer for peace.",
  "Elohai N’tzor": "A private prayer to end the Amidah.",
  "Vayechulu": "The Torah’s account of the first Shabbat.",
  "Me’ein Sheva": "The seven blessings of the Amidah in brief, said aloud.",
  "Kaddish Shalem": "The Full Kaddish, which closes the main part of the service.",
  "Mi Shebeirach": "The prayer for healing of body and spirit.",
  "Aleinu": "A closing prayer: the hope for a repaired world.",
  "Mourner’s Kaddish": "A prayer of praise, said by those in mourning.",
  "Birkat Kohanim": "The blessing of the priests, from the Torah.",
  "Adon Olam": "A closing song of trust.",
  "Yigdal": "A closing song: Maimonides’ thirteen principles of faith.",
  "Seasonal Insertions": "Added on particular days of the year.",
  "Ya’aleh V’yavo": "An addition to the Amidah for Rosh Chodesh and festival weeks.",
  "Al HaNisim": "An addition to the Amidah for Hanukkah: thanks for the miracles.",
  "Remember Us for Life": "Additions to the Amidah from Rosh Hashanah through Yom Kippur.",
  "Counting the Omer": "The nightly count from Pesach to Shavuot.",
  "Festival Kiddush": "The blessing over wine for a festival.",
  "Hanukkah Candles": "The blessings for the Hanukkah candles.",
  "Shehecheyanu": "The blessing for festivals and new things.",
  "K’dushat HaYom for Festivals": "The middle blessing of the Amidah for a festival.",
  "Psalm 27": "The psalm of the season, from Elul through Sukkot.",
  "Kiddush": "The blessing over wine that declares Shabbat holy.",
)

// ---------------- SPREAD flags (SPREAD-1/2) ----------------------------------
// Per-unit spread-integrity flag, read by startprayer/submark in book.typ the
// same way captions/aliases are (AR-1). Values: false | true | "flow".
//   true   → the unit opens on a fresh verso and holds one two-page spread
//            (book.typ forces pagebreak(to:"even"); see the parity note there).
//   false  → current weak break / no break (default).
//   "flow" → deliberately allowed to run across a turn (gate skips it, Wave 2).
// EXHAUSTIVE by design: every _units name carries an explicit value so a future
// unit is a conscious choice, not a silent default. The assert below fails the
// compile loudly if _units and _spread ever drift (pre-empts the Wave 2 gate).
// Wave 1: all false → evening stays byte-identical. Wave 3 flips SPREAD-2's set.
// R-0803-472(8) (Daniel, 2026-08-19) — THE TWO-PAGE SPREAD STOPS BEING A GOVERNING VALUE.
// Verbatim: "i do not care about things starting on left or right side nearly as much as you
// think i do... other than starting a new service itself (shacharit, mincha, etc...), this just
// isn't an important consideration. I don't care nearly as much about the 2 page spread as i do
// about not having mostly empty pages."
// Every `true` pin is cleared; this manifest now pins nothing (the machzor’s "scene"/"open"
// pins fell in the same session — R-0803-473(1)).
// SPREAD-1/2/3 are SUPERSEDED for the `true` class as SPREAD-10 already was for "rise"
// (R-0803-471(7)). check_spread's C-check will have nothing left to enforce in two volumes, and
// that is the intended outcome, not a gap.
#let _spread=(
  // I · Kabbalat Shabbat
  "Yedid Nefesh": false, "Lighting the Candles": false, "Shalom Aleichem": false,
  "Psalm 95": false, "Psalm 96": false, "Psalm 97": false, "Psalm 98": false,
  "Psalm 99": false, "Psalm 29": false, "Ana B’koach": false, "L’cha Dodi": false,
  "Psalm 92": false, "Psalm 93": false,
  // II · Sh'ma & Its Blessings
  "Bar’chu": false, "Ma’ariv Aravim": false, "Ahavat Olam": false, "The Sh’ma": false,
  "V’ahavta & Tzitzit": false, "Emet v’Emunah": false, "Mi Chamocha": false,
  "Hashkivenu": false, "V’shamru": false, "Chatzi Kaddish": false,
  // III · Amidah
  "The Amidah": false, "Imahot v’Avot": false, "G’vurot": false,
  "K’dushat HaShem": false, "K’dushat HaYom": false, "Avodah": false, "Modim": false,
  // reflow to be absorbed at the Amidah opener; R-364's class work delivered it first --
  // recovering the folio-8 leaf shifted the evening by two and moved Me'ein Sheva from a
  // recto start (leaf-turn mid-blessing) to phys 50, a verso, running to 51 and no further.
  // The flag is INERT today and measured so; it is set to make the ruled property a thing
  // C/spread enforces, not a thing that happens to be true.
  "Shalom Rav": false, "Elohai N’tzor": false, "Vayechulu": false, "Me’ein Sheva": false,
  "Kaddish Shalem": false,
  // IV · Concluding
  "Mi Shebeirach": false, "Aleinu": false, "Mourner’s Kaddish": false,
  "Birkat Kohanim": false, "Adon Olam": false, "Yigdal": false,
  "Ya’aleh V’yavo": false, "Al HaNisim": false,
  "Remember Us for Life": false, "Counting the Omer": false, "Festival Kiddush": false,
  "Hanukkah Candles": false, "Shehecheyanu": false, "K’dushat HaYom for Festivals": false, "Psalm 27": false, "Kiddush": false,
)
// Cross-asserts (SPREAD-1 / BET-4 drift guard): the manifest's parallel name-keyed
// dicts must stay in sync with _units. Compile-time, fail-loud, byte-identical output.
#{
  let _names=()
  for _s in _units { for _u in _s.units { _names.push(_u) } }
  for _u in _names { assert(_u in _spread, message: "manifest (shabbat-maariv): unit '" + _u + "' has no _spread entry") }
  for _k in _spread.keys() { assert(_k in _names, message: "manifest (shabbat-maariv): _spread key '" + _k + "' is not a unit in _units") }
  for _v in _aliases.values() { assert(_v in _names, message: "manifest (shabbat-maariv): alias target '" + _v + "' is not a unit in _units") }
  // comment: alias KEYS must stay straight. unit-lookup normalizes the stem to
  // straight BEFORE testing `stem in ed.aliases`, so a curly key can never match --
  // silently, with a green gate. (Alias VALUES do move with _units; the assert above
  // is what holds them, and book.typ:151 re-normalizes the value after lookup.)
  for _k in _aliases.keys() { assert(not _k.contains("\u{2019}"), message: "manifest (shabbat-maariv): alias key '" + _k + "' carries a curly apostrophe; unit-lookup normalizes the stem to straight before the alias lookup, so this key can never match") }
}

// ---------------- groups (R-0904-corpus-cw-39 / R-0904-design-21) -------------
//
//
//
#let _groups=(
  // II · Sh'ma & Its Blessings
  "The Sh’ma": "shma", "V’ahavta & Tzitzit": "shma",
  // III · Amidah
  "The Amidah": "amidah-opening", "Imahot v’Avot": "amidah-opening",
)
#{
  let _all = _units.map(s => s.units).flatten()
  for _k in _groups.keys() {
    assert(_k in _all, message: "manifest (shabbat-maariv): _groups names '" + _k + "', which is no unit in _units -- check the apostrophe (this file uses U+2019)")
  }
}

// ---------------- the manifest -----------------------------------------------
// The single dict book.typ consumes. `sections` is derived (the flat name list
// the section openers and rail iterate); `opener-count` is how many of them are
#let EDITION=(
  printing: (mark: none, full: "First printing, 5787"),
  wordmark: "SHIREI SHABBAT",
  wordmark-he: "שִׁירֵי שַׁבָּת",
  series: "Shirei Tfilah",   // AR-6: family line (2026-07-10) — both volumes carry it
  title: (en: "Shirei Shabbat", full: "Shirei Shabbat · Songs of Shabbat", he: "שִׁירֵי שַׁבָּת"),
  author: ("Rabbi Daniel Bogard", "Central Reform Congregation"),   // PDF metadata only
  opener-count: 4,
  // HANDOFF-CODE-WAVE1's per-item transfer rule. The mechanism is built and inert in
  // book.typ (`opener-list-count`, `opener-sibling-folios`, both default off); enabling it
  // here is a two-line change. It is NOT enabled because it reflows: measured, the fifth
  // heading plus four sibling folios grow the Amidah opener's grid enough to push "Adonai,
  // open my lips" and its two footnotes off phys 41, and the shift cascades through phys
  // 48 before self-healing. The evening's Amidah opener is a PARTIAL page — it shares
  // phys 41 with the section's first prayer — so its grid has no slack at all.
  //   opener-list-count: 5,
  //   opener-sibling-folios: true,
  // behind three items used four times a year. The reorder was declined; instead the
  // collapsed rail entry for the back matter carries the Kiddush's live folio, so the
  // leader can find it from any page of the service without hunting. See book.typ's
  // collapsed-line branch — the folio is resolved by folio-of(), never typed.
  rail-folio: (:),
  even-english: true,   // a paragraph with a footnote number keeps the line spacing of the others
  plain-nomark: true,   // a note with no number in the text prints without one (the Sh’ma, p. 29)
  rail-tab-tracking: ("Concluding": 0.35pt),   // the longest tab word sits as far from the cut as the rest
  bow-oseh: true,
  bow-both-columns: true,
  notes-both-columns: true,
  footer-series: none,
  rail-labels: ("Sh’ma & Its Blessings": "Sh’ma"),
  units: _units,
  sections: _units.map(s => s.name),
  aliases: _aliases,
  "mi-shebeirach-song": true,
  captions: _captions,
  yerushalayim: true,
  spread: _spread,
  groups: _groups,
  unit-page: true,
  unit-page-pack: ("Additions",),
  unit-page-join: ("V’ahavta & Tzitzit", "K’dushat HaYom", "Me’ein Sheva", "Elohai N’tzor"),
  type-scale: 1.09,
  divine-caps: true,
  gold-seals-only: true,
  sung-lines: true,
  mi-shebeirach-gold: false,
  he-leading: 0.74em,
  trope-leading: 0.95em,
  trope-size: 12.3pt,
  eng-facing: true,
  eng-facing-rule: true,
  shehecheyanu-own-page: false,
  teach-pages: true,
  lp-tight: (5, 15, 23, 33, 50, 53, 54, 55, 66, 69, 73, 75, 76, 78, 80),   // large print: pages whose passages set closer, so no prayer ends alone on a page
  lp-top-set: true,
)

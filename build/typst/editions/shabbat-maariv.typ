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
    "Yedid Nefesh","Lighting the Candles","Shalom Aleichem","Psalm 95",
    "Psalm 96","Psalm 97","Psalm 98","Psalm 99","Psalm 29","Ana B’koach",
    "L’cha Dodi","Psalm 92","Psalm 93")),
  (name:"Sh’ma & Its Blessings", units:(
    "Bar’chu","Ma’ariv Aravim","Ahavat Olam","The Sh’ma","V’ahavta & Tzitzit",
    "Emet v’Emunah","Mi Chamocha","Hashkivenu","V’shamru","Chatzi Kaddish")),
  (name:"Amidah", units:(
    "The Silent Amidah","Avot v’Imahot","G’vurot","K’dushat HaShem",
    "K’dushat HaYom","Avodah","Modim","Shalom Rav","Elohai N’tzor",
    "Vayechulu","Me’ein Sheva","Kaddish Shalem")),
  (name:"Concluding", units:(
    "Mi Shebeirach — Healing","Aleinu","Mourner’s Kaddish","Priestly Blessing",
    "Adon Olam")),
  // v8 A12: back-matter section so the rail stops falsely showing "Concluding"
  // across the seasonal/Kiddush pages. Not one of the four evening movements,
  // so the section OPENERS list only the first `opener-count` sections; the
  // rail (a fuller map) shows all five.
  (name:"Seasonal & Kiddush", units:(
    "Rise and Come","For the Miracles","In the Days of Mordechai",
    "Remember Us for Life","Counting the Omer","Festival Kiddush","Shehecheyanu","Kiddush")),
)

// English display titles in the content files that don't share a prefix with
// their registry unit name. Keys are lowercased stems (the part of `en`
// before "·", trimmed); values are canonical unit names from `_units`.
#let _aliases=(
  "lighting the shabbat candles": "Lighting the Candles",
  "we open our lips":             "The Silent Amidah",
  "our fathers and mothers":      "Avot v’Imahot",
  "divine power":                 "G’vurot",
  "the holiness of the name":     "K’dushat HaShem",
  "the holiness of the day":      "K’dushat HaYom",
  "draw near":                    "Avodah",
  "we give thanks":               "Modim",
  "abundant peace":               "Shalom Rav",
  "my god, guard my tongue":      "Elohai N’tzor",
  "birkat kohanim":               "Priestly Blessing",
)

// ---------------- CAPTIONS -----------------------------------------------------
// One "what's happening now" line per unit, shown below the accordion rail.
// FINAL COPY — wired 2026-07-05 from liturgy-map/CAPTIONS.md ("CAPTIONS
// dictionary (for book-v2.typ)" section; 41 approved lines, ALTs resolved).
// Edit CAPTIONS.md first, then re-wire here — and nowhere else. The last two
// keys ("Seasonal Insertions", "Kiddush") cover the back-matter families and
// stay unused until the rail learns back matter.
#let _captions=(
  "Yedid Nefesh": "We open by running toward Shabbat — the day comes as a love story, and we go out to meet it with joy.",
  "Lighting the Candles": "Two flames, and Shabbat begins. We cover our eyes to bless the light before we let ourselves see it.",
  "Shalom Aleichem": "We welcome the unseen guests home with us — greeting the angels who, tradition says, walk each of us in.",
  "Psalm 95": "The first of the welcoming psalms — an invitation to sing that turns, mid-breath, into a warning not to harden.",
  "Psalm 96": "Six psalms — one for each day of the week just ended — before we rise to greet Shabbat herself.",
  "Psalm 97": "Still climbing through the six weekday psalms — the earth trembling, awed by something larger than itself, as the far shores go glad.",
  "Psalm 98": "A new song — harp, trumpets and shofar, every instrument called out by name.",
  "Psalm 99": "The last of the weekday psalms of ascent — three times it names the Holy One before we reach the storm.",
  "Psalm 29": "The thunderstorm psalm that crowns the week — the world’s roar resolving, in its final word, into peace.",
  "Ana B’koach": "A whispered plea between the psalms and the bride — seven short lines, an ancient reaching to be set free.",
  "L’cha Dodi": "We rise and turn to the door: the week is behind us, and Shabbat the bride is arriving now.",
  "Psalm 92": "Shabbat has arrived — now the first psalm sung inside it, the only one the Torah names for this day.",
  "Psalm 93": "The psalm of Friday itself — we close the week by singing the very crown creation sang when it was new.",
  "Bar’chu": "The formal call to prayer — a room of individuals becomes a community, everyone facing the same center.",
  "Ma’ariv Aravim": "Night falls, and the blessing turns cosmic — we are stardust on a small blue speck, one piece of an enormous story.",
  "Ahavat Olam": "Love as mutual obligation — to those who came before us, those beside us, and most of all those still to come.",
  "The Sh’ma": "The line we say lying down and rising up, and hope to say last of all — Israel’s whole faith in six words.",
  "V’ahavta & Tzitzit": "And now the answer: love with all your heart — bound to the hand, worn on the fringe, spoken to the children.",
  "Emet v’Emunah": "The blessing turns from declaring the One to begging for freedom — belief voiced from a place of powerlessness.",
  "Mi Chamocha": "The song at the shore, sung again tonight — the moment slavery broke open and a people first sang free.",
  "Hashkivenu": "A prayer for when the dark feels total — trust that there is light, even when we cannot see it yet.",
  "V’shamru": "Two verses from Sinai, sung: Shabbat as the sign of an unbreakable promise, kept in every generation.",
  "Chatzi Kaddish": "A hinge in the service — this short Kaddish closes the Sh’ma and its blessings and turns us toward the Amidah.",
  "The Silent Amidah": "Three steps forward, as if entering a small room.",
  "Avot v’Imahot": "We stand in a court we inherited — connected to the past, and obligated to the present because of it.",
  "G’vurot": "We are obligated to a future beyond our own lifetime — the same power that revives holds every debt we owe forward.",
  "K’dushat HaShem": "Alone and silent, the holiness prayer stays in its oldest, plainest form — three sentences holding one word to the light.",
  "K’dushat HaYom": "The blessing that changes with the day: tonight it claims rest as something everyone is owed, not earned.",
  "Avodah": "We ask that what we do because we believe it's for the good turns out, in truth, to be for the good.",
  "Modim": "The blessing that stops to count the ordinary — breath, morning, the body’s small mercies — the miracles we forget are miracles.",
  "Shalom Rav": "The evening’s own plea for peace — shorter than its daytime sister, asking a covering of quiet over Israel and all who sleep tonight.",
  "Elohai N’tzor": "It begins by asking to guard the tongue, then opens a silence — room to pour in whatever we could not say aloud.",
  "Vayechulu": "After the long hush of the silent prayer, sound comes back into the room — the very words Genesis uses for the first evening finished.",
  "Me’ein Sheva": "Friday night’s own communal blessing, sung aloud — a kindness born to let latecomers finish and walk home safe.",
  "Kaddish Shalem": "The full Kaddish seals the Amidah — asking, beyond every praise, that the prayers just offered be received.",
  "Mi Shebeirach — Healing": "We speak the names aloud, or hold them in the heart — the community turning to care for its own.",
  "Aleinu": "The seal of every service: a vision where everyone is obligated to each other — a fantasy of power spoken from powerlessness.",
  "Mourner’s Kaddish": "Mourners rise; the community answers, and no one grieves alone — a prayer for the dead with no word for death.",
  "Priestly Blessing": "The oldest words still spoken among us — three lines widening like two hands slowly opening over the room.",
  "Adon Olam": "The service ends the way it began: in song. Adon Olam is the melody that carries us out.",
  "Seasonal Insertions": "The words we fold in only when the calendar asks — festival, new moon, the days the Book of Life lies open.",
  "Kiddush": "We lift the cup and say it aloud: Shabbat is holy — the world made, and a people set free, in one blessing.",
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
  "The Silent Amidah": false, "Avot v’Imahot": false, "G’vurot": false,
  "K’dushat HaShem": false, "K’dushat HaYom": false, "Avodah": false, "Modim": false,
  // R-0803-365: the sevenfold blessing holds ONE opening, no blank leaf. Ruled as a
  // reflow to be absorbed at the Amidah opener; R-364's class work delivered it first --
  // recovering the folio-8 leaf shifted the evening by two and moved Me'ein Sheva from a
  // recto start (leaf-turn mid-blessing) to phys 50, a verso, running to 51 and no further.
  // The flag is INERT today and measured so; it is set to make the ruled property a thing
  // C/spread enforces, not a thing that happens to be true.
  "Shalom Rav": false, "Elohai N’tzor": false, "Vayechulu": false, "Me’ein Sheva": false,
  "Kaddish Shalem": false,
  // IV · Concluding
  "Mi Shebeirach — Healing": false, "Aleinu": false, "Mourner’s Kaddish": false,
  "Priestly Blessing": false, "Adon Olam": false,
  // Back matter · Seasonal & Kiddush
  "Rise and Come": false, "For the Miracles": false, "In the Days of Mordechai": false,
  "Remember Us for Life": false, "Counting the Omer": false, "Festival Kiddush": false,
  "Shehecheyanu": false, "Kiddush": false,
)
// Cross-asserts (SPREAD-1 / BET-4 drift guard): the manifest's parallel name-keyed
// dicts must stay in sync with _units. Compile-time, fail-loud, byte-identical output.
#{
  let _names=()
  for _s in _units { for _u in _s.units { _names.push(_u) } }
  for _u in _names { assert(_u in _spread, message: "manifest (shabbat-maariv): unit '" + _u + "' has no _spread entry") }
  for _k in _spread.keys() { assert(_k in _names, message: "manifest (shabbat-maariv): _spread key '" + _k + "' is not a unit in _units") }
  for _v in _aliases.values() { assert(_v in _names, message: "manifest (shabbat-maariv): alias target '" + _v + "' is not a unit in _units") }
  // R-0803-64 CORRECTION 3 / R-0803-66 layer 1, asserted instead of trusted to a
  // comment: alias KEYS must stay straight. unit-lookup normalizes the stem to
  // straight BEFORE testing `stem in ed.aliases`, so a curly key can never match --
  // silently, with a green gate. (Alias VALUES do move with _units; the assert above
  // is what holds them, and book.typ:151 re-normalizes the value after lookup.)
  for _k in _aliases.keys() { assert(not _k.contains("\u{2019}"), message: "manifest (shabbat-maariv): alias key '" + _k + "' carries a curly apostrophe; unit-lookup normalizes the stem to straight before the alias lookup, so this key can never match") }
}

// ---------------- the manifest -----------------------------------------------
// The single dict book.typ consumes. `sections` is derived (the flat name list
// the section openers and rail iterate); `opener-count` is how many of them are
// front-of-book movement openers (the 5th, "Seasonal & Kiddush", is rail-only).
#let EDITION=(
  printing: (mark: none, full: "Printed 5787 · 2026"),  // R-0803-125: no year in the running footer; an ordinal mark returns here only when a SECOND pagination enters pew use
  wordmark: "SHIREI SHABBAT",
  series: "Shirei Tfilah",   // AR-6: family line (2026-07-10) — both volumes carry it
  title: (en: "Shirei Shabbat", full: "Shirei Shabbat · Songs of Shabbat", he: "שִׁירֵי שַׁבָּת"),
  opener-count: 4,
  // R-0803-247 / P2-FIRSTTIMER-EV-503 — TRANSFERRED TO WAVE 2 by Code, 2026-08-14, under
  // HANDOFF-CODE-WAVE1's per-item transfer rule. The mechanism is built and inert in
  // book.typ (`opener-list-count`, `opener-sibling-folios`, both default off); enabling it
  // here is a two-line change. It is NOT enabled because it reflows: measured, the fifth
  // heading plus four sibling folios grow the Amidah opener's grid enough to push "Adonai,
  // open my lips" and its two footnotes off phys 41, and the shift cascades through phys
  // 48 before self-healing. The evening's Amidah opener is a PARTIAL page — it shares
  // phys 41 with the section's first prayer — so its grid has no slack at all.
  //   opener-list-count: 5,
  //   opener-sibling-folios: true,
  // R-0803-375 / P2-SHATZ-EV-511: the Kiddush runs fifty times a year and sits at the back
  // behind three items used four times a year. The reorder was declined; instead the
  // collapsed rail entry for the back matter carries the Kiddush's live folio, so the
  // leader can find it from any page of the service without hunting. See book.typ's
  // collapsed-line branch — the folio is resolved by folio-of(), never typed.
  rail-folio: ("Seasonal & Kiddush": "seasonal.kiddush@shabbat-maariv"),
  units: _units,
  sections: _units.map(s => s.name),
  aliases: _aliases,
  captions: _captions,
  spread: _spread,
)

// ============================================================================
// EDITION MANIFEST — Shirei Tshuvah · a machzor for Rosh Hashanah
// (both days: each evening, each morning, Mincha, Tashlich, Havdalah)
// Volume 3 of the SHIREI TFILAH family (AR-6). Sibling of Shirei Shabbat.
// ----------------------------------------------------------------------------
// AR-1 (QS-ARCH): each volume is a small manifest module consumed by book.typ.
// This file holds everything volume-specific — the unit registry, display
// aliases, rail captions, wordmark, series mark, title metadata, and the count
// of front-of-book "opener" sections. book.typ stores no volume of its own; it
// receives this dict via `#show: book.with(edition: EDITION)`.
//
// FIRST-DRAFT NOTE (2026-07-10, Code): built from the ruled Round-2 specs
// (planning/rosh-hashanah/spec-*.md) per HANDOFF-ROSH-HASHANAH-WIRING. Rulings:
// RULINGS-STAGED.md (RQ1-RQ14, D6, RH-NORTHSTAR, RH-BOOK-SCOPE, RH-NAME-NOTE,
// AR-6). Captions from CAPTIONS-DRAFT.md; source of truth stays CAPTIONS.md.
//
// SOURCE OF TRUTH DISCIPLINE: rail captions are governed by
// liturgy-map/CAPTIONS.md — edit it first, then re-wire `captions` here.
// `units` mirrors the sectionopener() item lists in shirei-tshuvah-FULL.typ.
// ============================================================================

// ---------------- THE ONE SERVICE-LABEL SOURCE (R-0803-501(1)) ---------------
// Daniel's directive: the Contents must differentiate SERVICES from SECTIONS, and the
// five service labels must unify to one dual form -- Service · Occasion, the book's own
// middle dot. This dict is that form's ONE definition. BOTH consumers read it:
//
//   * the Contents rows            content/rosh-hashanah/frontmatter.typ
//   * the five title leaves        shirei-tshuvah-FULL.typ
//
// so the two can never drift again. The hand-duplication class this retires has bitten
// before -- the Day-2 Ma'ariv drift recorded in _services below is the precedent.
//
// TEXT OF RECORD, with one reported deviation. The strings are R-0803-501's, byte for
// byte, except the apostrophe in Ma’ariv: the ruling's byte is STRAIGHT (the labels'
// only non-ASCII codepoint is the middle dot), but these are DISPLAY titles and the
// apostrophe gate requires those curly ("every _services name and sectionopener title
// is curly"). The order's own prose asks for the typographic apostrophe and the opener
// already printed one, so the gate, the prose and the corpus agree against the byte.
// Nothing else is conformed anywhere -- this is not a normalizing pass (F-19).
#let SERVICE-LABELS=(
  erev:      "Ma’ariv · Erev Rosh Hashanah",
  shacharit: "Shacharit · Rosh Hashanah Morning",
  mincha:    "Mincha · Rosh Hashanah Afternoon",
  tashlich:  "Tashlich · Casting Away",
  havdalah:  "Havdalah · As the Day Departs",
)

// ---------------- UNITS registry ---------------------------------------------
// Mirrors the sectionopener() item lists in shirei-tshuvah-FULL.typ. All six
// movements are front-of-book openers (opener-count: 6).
#let _units=(
  // R-0803-513(1) (Daniel, RN-1, 2026-08-24): SHEHECHEYANU joins the first night's
  // candle blessing on folio 2. Listing it as a SECOND unit lifts R-0803-471(2)'s
  // single-unit heading suppression, so both units print their real bold startprayer
  // headings -- the shape of folio 3.
  (name:"Candle Lighting", units:("Candle Lighting","Shehecheyanu")),
  (name:"Sh’ma & Its Blessings", units:(
    "Bar’chu","Ma’ariv Aravim","Ahavat Olam","The Sh’ma","V’ahavta & Tzitzit","Emet v’Emunah","Mi Chamocha","Hashkivenu","Tik’u vaChodesh","Chatzi Kaddish")),
  // Erev Ma'ariv · the festival Amidah (Wave 2 part 2). Reuses the morning Amidah
  // unit names verbatim (name-keyed captions/spread shared, like "Mi Chamocha"/
  // "Chatzi Kaddish") MINUS Un'taneh Tokef (Ma'ariv omits it), with Sim Shalom
  // replaced by Shalom Rav (RH-MAAR-7). Distinct "emamidah." AR-3 stems keep it
  // uncoupled from the morning under CHECK-G.
  (name:"Amidah", units:(
    "The Silent Amidah","Avot v’Imahot","G’vurot","K’dushat HaShem","Uv’chein",
    "K’dushat HaYom","Avodah","Modim","Shalom Rav","Elohai N’tzor")),
  // Erev Ma'ariv · Concluding (Wave 2 part 3). 100% reuse of the parameterized
  // shared text: Kaddish Shalem (new to this volume) + the PLAIN Aleinu / Mourner's
  // Kaddish / Adon Olam (name-keyed captions/spread shared with the morning
  // Concluding). "econcluding." AR-3 stem keeps it uncoupled under CHECK-G.
  (name:"Concluding", units:(
    "Kaddish Shalem","Aleinu","Mourner’s Kaddish","Psalm 27","Birkat Kohanim","Adon Olam")),
  // Erev Ma'ariv · Kiddush (Wave 2 part 4). RH-MAAR-4: Kiddush in the flow. One
  // "Kiddush" unit (wine reuse + new Yom-HaZikaron day-blessing + Shehecheyanu).
  (name:"Kiddush", units:("Kiddush",)),
  // Front of service — mirrors the Shacharit spine so both volumes share ONE source
  // (content/shared/{tallit,awakening,psukei-reserve}.typ, promoted 72ea64c) and cannot
  // drift. "Front of Service" split into Awakening + P'sukei D'zimra (2026-07-19, Code,
  // HANDOFF-MACHZOR-DRAFTING Wave 0/1 "expand, don't alias"). Tallit is a front-block,
  // not a unit (as in Shacharit). HaMelech (RH-specific) is the reader's coronation
  // entrance, lifting Shochein Ad, which the congregation has just sung; it stands
  // between Shochein Ad and Yishtabach, which seals P'sukei last (R-0803-130).
  // R-0803-198/199 (2026-08-11): the Awakening now prints from the machzor fork
  // content/rosh-hashanah/awakening-rh.typ (no longer the shared source): Hineni FIRST
  // (moved here from The Shofar Service — its id keeps the shofar. stem, pinned by
  // required-units), Hareini second (moved from the tail), and Hineh Mah Tov / Lev
  // Tahor / Hodu cut — WAVE-SH.
  (name:"Awakening", units:(
    // R-0803-488(1) / MK-24: "Chatzi Kaddish" REMOVED -- the Kaddish moves to close
    // P'sukei D'zimra, MHN's placement. Ten names -> nine, ending on Eilu D'varim. The
    // machzor still prints exactly ONE morning Chatzi Kaddish.
    "Hineni","Hareini","Modah / Modeh Ani","Mah Tovu","Asher Yatzar","Elohai N’shamah",
    "Birchot HaShachar","Birkot HaTorah","Eilu D’varim")),
  // R-0803-487(1) / MK-18: NINETEEN units -> EIGHT. Mishkan HaNefesh's selection; fourteen
  // psalms become three. This list is read IN ORDER and sectionopener(6) indexes it
  // POSITIONALLY, so it must match that tuple name for name. "Psalm 27" appears a second
  // time in this manifest (the Erev Concluding keeps the full psalm) -- legal, because the
  // duplicate-name assert is PER SECTION and unit-lookup resolves by section and service,
  // exactly as "Chatzi Kaddish" and "Ashrei" already do here. R-0803-488(1) puts the Chatzi
  // Kaddish eighth, closing the section and handing to Bar'chu.
  (name:"P’sukei D’zimra", units:(
    "Baruch She’amar","Psalm 121","Psalm 27","Ashrei","Psalm 150","Yishtabach","Chatzi Kaddish")),
  // R-0803-488(5) / MK-18: "Emet v’Yatziv" inserted -- the pair become PEERS WITH OUR
  // HOUSE HEADER, a named departure from MHN's headless page. The rail names both.
  (name:"Sh’ma & Its Blessings", units:(
    "Bar’chu","Yotzer Or","Ahavah Rabbah","The Sh’ma","V’ahavta","Emet v’Yatziv","Mi Chamocha")),
  // RH-CMP-COV-2-4 (GATE-4, Daniel 2026-07-27): Avinu Malkeinu prints HERE, directly
  // after the Amidah, not in the Concluding. The morning's open-ark staging is given
  // up with the move — the Torah service opens the ark minutes later, and two openings
  // that close to each other stage nothing. Mincha's repetition keeps its open ark.
  // R-0803-204 (2026-08-11): "Kaddish Shalem" appended — the morning's Full Kaddish
  // moved here from the Concluding; it seals the Amidah directly after Avinu Malkeinu,
  // before the Torah is taken out — WAVE-SH.
  (name:"The Amidah", units:(
    "The Silent Amidah","Avot v’Imahot","G’vurot","K’dushat HaShem","Uv’chein",
    "Un’taneh Tokef","K’dushah","K’dushat HaYom","Avodah","Modim","Sim Shalom","Elohai N’tzor",
    "Avinu Malkeinu","Kaddish Shalem")),
  // RH-1CD-4 (Daniel 2026-07-27): the Shofar Service FOLLOWS the Torah service and
  // haftarah, per the received order (Rambam, Hilchot Shofar 3:10; Metsudah node
  // order). This list is read in order — the rail, the fore-edge staircase and the
  // opener grids all take their sequence from here, so it must match the document
  // order in shirei-tshuvah-FULL.typ.
  // RH-1CD-2 (Daniel 2026-07-27): the ark-opening and procession set, promoted from
  // Shacharit. Ein Kamocha and Vay'hi Binso'a come BEFORE Taking Out the Torah (the
  // ark opens at Vay'hi Binso'a); the two procession units come after B'rich Sh'meih,
  // sung while the scroll is carried. Metsudah's node order, and the document order
  // in torah-service-rh.typ.
  // R-0803-202c (2026-08-11): "B’rich Sh’meih" removed — the unit is cut from
  // torah-service-rh.typ (parallel WAVE-SH edit) — WAVE-SH.
  (name:"The Torah Service", units:(
    "Ein Kamocha","Vay’hi Binso’a",
    "Taking Out the Torah",
    "Sh’ma","L’cha Adonai HaGedulah",
    // R-0803-247 / P2-SHATZ-MZ-519: the rail is a LIVE index and it misreported what
    // comes next. "Blessing After the Torah" prints AFTER both readings (the shared
    // body's blessing-after-torah is called at torah-service-rh.typ:174, past both
    // #reading blocks), where it liturgically belongs — but it was listed third, so a
    // leader standing at the before-blessing was told the after-blessing was next when
    // six pages of Genesis intervened. Order here now matches print order.
    "Called to the Torah","Blessing Before the Torah",
    "Torah Reading · Day 1","Torah Reading · Day 2","Blessing After the Torah",
    "Mi Shebeirach","V’zot HaTorah",
    "Haftarah Blessing","Haftarah · Day 1","Haftarah · Day 2",
    "Blessings After the Haftarah","Y’halelu","Eitz Chayim")),
  // MZ-301 (R-0803-134, 2026-08-05): the refrain is one unit that RETURNS three
  // times, and all three entries were named "Hayom Harat Olam". Identical names
  // inside one section cannot be told apart by unit-lookup, unit-folio or the
  // rail's gold bar — they all resolve to the first occurrence. Keys are now
  // distinct in this manifest's own "Torah Reading · Day 1 / · Day 2" grammar,
  // naming which sounding each refrain seals. The PRINTED TITLE is unchanged.
  // R-0803-198 (2026-08-11): "Hineni" removed — moved to the Awakening (see above) — WAVE-SH.
  (name:"The Shofar Service", units:(
    // R-0803-251.2: the psalm the service opens with — sung before the first blast.
    "Psalm 47","Malchuyot","Hayom Harat Olam · Malchuyot","Zichronot","Hayom Harat Olam · Zichronot",
    "Shofarot","Hayom Harat Olam · Shofarot")),
  (name:"Concluding", units:(
    // RH-CMP-COV-2-1 (W7-a): Ein Keloheinu + Yigdal reused BY REFERENCE from
    // shared/concluding-hymns.typ. Order per GATE-4, mirroring shipped Shacharit.
    // R-0803-204 (2026-08-11): "Kaddish Shalem" removed — the morning's Full Kaddish
    // moved to The Amidah, directly after Avinu Malkeinu — WAVE-SH.
    "Hayom T’am’tzeinu","Ein Keloheinu","Aleinu","Mourner’s Kaddish","Shehecheyanu",
    "Birkat Kohanim","Adon Olam","Yigdal")),
  // Mincha · Day 1 (Wave 3, RH-MIN-1..5). A real afternoon service, entirely reused
  // parameterized units under the "Mincha" section + "mincha." AR-3 stem. All unit
  // NAMES recur from morning/evening (name-keyed captions/spread shared; RH-ARCH-1
  // section-aware lookup lands them HERE), so no new caption/spread entries. The
  // Amidah is the morning's MINUS Un'taneh Tokef (RH-MIN-5), with Sim Shalom.
  (name:"Mincha", units:(
    "Ashrei","Chatzi Kaddish",
    "The Silent Amidah","Avot v’Imahot","G’vurot","K’dushat HaShem","Uv’chein",
    "K’dushah","K’dushat HaYom","Avodah","Modim","Sim Shalom","Elohai N’tzor",
    "Avinu Malkeinu","Kaddish Shalem","Aleinu","Mourner’s Kaddish","Birkat Kohanim")),
  // R-0803-207 (2026-08-11): Ma'ariv Day 2 (four sections — Sh'ma & Its Blessings,
  // Amidah, Concluding, Kiddush — and the unique "Erev Ma’ariv · Day 2" unit) is CUT
  // — WAVE-M2H. Day 2 was a strict subset of Day 1's rendering except three genuine
  // differences, now folded into Day 1's render as bracketed second-night material
  // (candles-rh.typ kindling rubric; amidah-maariv-rh.typ Vatodi'einu; kiddush-
  // maariv-rh.typ Yaknehaz + new-fruit rubric — none needs its own manifest row, since
  // none opens a new #startprayer unit). See shirei-tshuvah-FULL.typ for the cut note.
  (name:"Havdalah", units:("Havdalah",)),
  // Tashlich · Day 1 (Wave 3, RH-MIN-2/4) — a standalone back-of-book section:
  // Micah 7:18-20 (chanted, ta'amim) + Ps 118:5-9 (reused from Hallel). One unit.
  (name:"Tashlich", units:("Tashlich",)),
  // R-0803-491(3) (Daniel, 2026-08-20) — E3: HINENI'S FULL TEXT, back of book. The
  // service prints the first and last stanza; the whole meditation lives here, for the
  // leader. Its own single-unit section on the Tashlich/Havdalah pattern, so
  // R-0803-471(2) suppresses the duplicate unit header and the opener titles the page.
  (name:"Hineni · Full Text", units:("Hineni · Full Text",)),
  // R-0803-512 (Daniel, 2026-08-24, READ-WAVE-2) — THE SHABBAT ADDENDUM. The four
  // conditional blocks that used to sit inside the evening service, gathered into one
  // back-of-book section on the Hineni-Full-Text pattern. R-0803-519(4) made V’shamru the
  // FIFTH mover and R-0803-520(3) seats it FIRST, in service order. Five units, each with
  // its own AR-3 id and rail entry, which the in-flow brackets deliberately did not have.
  (name:"When Rosh Hashanah Falls on Shabbat", units:(
    "V’shamru","Vayechulu & Me’ein Sheva","Vatodi’einu",
    "Vayechulu at the Kiddush","Yaknehaz")),
)

// ---------------- SERVICES layer (VOLUME-ARCH-1 / VOLUME-ARCH-2) --------------
// Ordered list of the machzor's services, each (name, he, sections:(section names)).
// Read by book.typ's rail + section-opener (service-of) — names the service atop the
// rail (SPREAD-11), scopes the accordion + fore-edge staircase to the current
// service's sections, and lists only that service's sections in each opener grid.
// VOLUME-ARCH-2 (Daniel, 2026-07-14): the drafted RH morning stays ONE service; the
// four undrafted services ship as honest not-yet-drafted stubs so the full service
// spine, the per-service scoping, and the split staircase are real in the pilot.
#let _services=(
  // R-0803-251.4 / P2-COVERAGE-MZ-504: R-0803-207 cut the Day-2 Ma’ariv and ruled THIS
  // render to serve BOTH nights, with the three genuine differences folded in as bracketed
  // second-night material. The label never followed the ruling, so on the second night the
  // rail told the room -- on all 49 pages of the service -- and the Contents told it again,
  // that it was in the first night’s service.
  (name:"Erev Rosh Hashanah", he:"מַעֲרִיב לְעֶרֶב רֹאשׁ הַשָּׁנָה",
    sections:("Candle Lighting","Sh’ma & Its Blessings","Amidah","Concluding","Kiddush")),
  // RH-1CD-4: Torah service BEFORE the Shofar Service (received order). Must match
  // both _units above and the document order in shirei-tshuvah-FULL.typ.
  (name:"Rosh Hashanah Morning", he:"שַׁחֲרִית לְרֹאשׁ הַשָּׁנָה",
    sections:("Awakening","P’sukei D’zimra","Sh’ma & Its Blessings","The Amidah",
      "The Torah Service","The Shofar Service","Concluding")),
  // R-0803-251.5 / P2-CRC-MZ-517: there is one Mincha and there are two afternoons, and the
  // Havdalah this book prints closes the second one -- so the second afternoon is prayed
  // from these pages too. "Day 1" told thirty pages of rail otherwise.
  (name:"Mincha", he:"מִנְחָה לְרֹאשׁ הַשָּׁנָה",
    sections:("Mincha",)),
  // R-0803-207 (2026-08-11): "Ma'ariv · Day 2" service (Sh'ma & Its Blessings, Amidah,
  // Concluding, Kiddush) removed with the cut — WAVE-M2H.
  (name:"Havdalah", he:"הַבְדָּלָה",
    sections:("Havdalah",)),
  // R-0803-352(4): same class as R-251.4/251.5 above -- Tashlich is gone down to on
  // whichever afternoon the community goes, and the back-of-book section serves both.
  // "Day 1" told the rail otherwise on every page of it.
  (name:"Tashlich", he:"תַּשְׁלִיךְ",
    sections:("Tashlich",)),
  // R-0803-491(3): the back-of-book Hineni is its own claimant, so service-of()
  // resolves it and unit-lookup's service-scoped pass 0 can see the unit.
  (name:"Hineni", he:"הִנְנִי",
    sections:("Hineni · Full Text",)),
  // R-0803-512: the addendum is its own claimant for the same reason Hineni is -- so
  // service-of() resolves it and unit-lookup's service-scoped pass 0 can see its units.
  (name:"When Rosh Hashanah Falls on Shabbat", he:"כְּשֶׁחַל רֹאשׁ הַשָּׁנָה בַּשַׁבָּת",
    sections:("When Rosh Hashanah Falls on Shabbat",)),
)

// English display titles whose stem differs from the registry unit name.
// Keys are lowercased stems (the part of `en` before "·", trimmed).
//
// R-0803-383 gave this dict a SECOND job, and R-0803-407 (P3) fills it: it is also the
// recorder for AR-3 ids whose slug differs from the unit's display name. Feed check 2
// asserts `unit-slug == slug(name)` for every unit and passes a mismatch only where some
// row here names that unit AND slugs to its id-slug — so the rows below the divider are
// bookkeeping for what already ships, not new routing. They are keyed in the ID-SLUG
// form (hyphens) rather than as a display stem, deliberately: a stem-form key would also
// REROUTE any title that reads that way, and one of these would have done real damage —
// `slug("Mi Shebeirach — Healing")` is `mi-shebeirach-healing`, and that exact string is
// a live display stem (content/shared/torah-service-body.typ sets
// en: "Mi Shebeirach — Healing" — it read "… · A Prayer for Healing" until R-0803-409
// dropped the subtitle, which changes the stem not at all), and this volume ALSO carries
// that name as a unit in its Day-2 Torah service. A stem-form row would have sent that
// title to the wrong unit. An id-slug key can never collide with a stem: no display title
// is spelled with hyphens for spaces. Verified byte-neutral — all three volumes compile
// to identical pages and identical word geometry with these rows in.
#let _aliases=(
  // R-0803-487(1) / MK-21: the "el adon" and "el baruch g'dol de'a" rows are DELETED with
  // the MEMO-1 W3/W4 comment that described them. Both submark call sites are gone from
  // this volume -- El Adon entirely, and El Baruch G'dol De'a with the weekday track -- so
  // both rows were dead identities (P11) under a comment describing submarks that no longer
  // exist (P3). The alias assert only requires TARGETS to exist, so leaving them would have
  // compiled silently. editions/shabbat-shacharit.typ keeps ITS "el adon" row untouched.
  "we open our lips":         "The Silent Amidah",
  "our fathers and mothers":  "Avot v’Imahot",
  "draw near":                "Avodah",
  "we give thanks":           "Modim",
  "my god, guard my tongue":  "Elohai N’tzor",
  "shehecheyanu & a new fruit": "Shehecheyanu",

  // ---- R-0803-383 recorder rows (R-0803-407 P3) — id-slug ↔ display name --------
  // Five of this volume's eight id/name divergences, each ruled when its id landed and
  // recorded nowhere until now. Not routing: see the note above the dict.
  //
  // The remaining three are the `shofar.hayom-harat-olam@{malchuyot,zichronot,shofarot}`
  // rows, and they are EXCLUDED by the same order. Their ids deliberately carry the
  // refrain's own slug while R-0803-134 made the three display names distinct
  // ("· Malchuyot" / "· Zichronot" / "· Shofarot"), so they are one class wanting one
  // stem rule, not three rows — and that rule is Daniel's. Do not add them here.
  "in-preparation":           "Candle Lighting",   // erev-maariv.in-preparation@rh1-maariv
  "tiku":                     "Tik’u vaChodesh",   // emaariv.tiku@rh1-maariv
  "shma-procession-call":     "Sh’ma",             // torah.shma-procession-call@rh-shacharit
  "mi-shebeirach-healing":    "Mi Shebeirach",     // torah.mi-shebeirach-healing@rh-shacharit
  "parting":                  "Havdalah",          // havdalah.parting@rh-havdalah

  // R-0803-409 (A3R): "Blessing Before the Haftarah" is now titled "Haftarah Blessing" —
  // the subtitle-drop rule's one WIRED rename. The AR-3 id keeps its old stem, as ids must
  // (an id change re-keys everything keyed by id and is Daniel's), so the divergence is
  // recorded here rather than left for check 2 to find.
  "blessing-before-the-haftarah": "Haftarah Blessing",  // torah.blessing-before-the-haftarah@rh-shacharit

  // R-0803-513(13) (Daniel, 2026-08-24, READ-WAVE-2): the unit DEGENDERS to
  // "Modah / Modeh Ani" at every surface. The AR-3 id keeps its old stem, as ids must
  // (an id change re-keys everything keyed by id and is Daniel's), so the divergence is
  // recorded here rather than left for check 2 to find -- the same class, and the same
  // remedy, as the Haftarah Blessing row directly above.
  "modeh-ani":                "Modah / Modeh Ani",  // awakening.modeh-ani@shabbat-shacharit
)

// ---------------- CAPTIONS -----------------------------------------------------
// One "what's happening now" line per unit (CAPTIONS-DRAFT.md, R2-4). Reuse-
// marked units carry a house line here until CAPTIONS.md folds them in.
#let _captions=(
  // I · Awakening (shared morning liturgy — captions verbatim from Shacharit)
  "Modah / Modeh Ani": "The first words of the day — gratitude for another chance at life.",
  "Mah Tovu": "We cross the threshold with Balaam’s blessing — \"how good are your tents\" — a prayer of arrival.",
  "Asher Yatzar": "A blessing astonished that the working body holds together at all.",
  "Elohai N’shamah": "Our souls — who we yet could become — are waiting for us.",
  "Birchot HaShachar": "Blessings for the mundanely miraculous moments of the morning.",
  "Birkot HaTorah": "A blessing over learning — that our days should be full of growth.",
  "Eilu D’varim": "Torah as a process that is lived and nurtured and grown.",
  "Hareini": "One intention before we begin: to love your neighbor as yourself.",
  // R-0803-199 (2026-08-11): "Hineh Mah Tov", "Lev Tahor" and "Hodu" rows removed with
  // their units' cut from the machzor Awakening (CAPTIONS.md synced) — WAVE-SH.
  // R-0803-08: machzor-owned, NOT inherited — this caption prints at four services here
  // (Ma'ariv D1, Shacharit, D1 Mincha, Ma'ariv D2). The Shacharit volume's "the morning
  // blessings close" row is CORRECT there and must not be changed (R-0803-26).
  "Chatzi Kaddish": "A seam in the service — one movement closes, and the next begins.",
  // II · P'sukei D'zimra (shared morning liturgy — captions verbatim from Shacharit)
  "Baruch She’amar": "The mystical power of words: becoming follows speaking.",
  "Ashrei": "An acrostic of joy — one of the earliest Jewish liturgies.",
  "Psalm 150": "The last psalm — every instrument, until the song is handed to everything that breathes.",
  "Yishtabach": "The seal of the verses of song — fifteen sh’vachot, closing the full path through P’sukei D’zimra.",
  // R-0803-487(1) / MK-20: Psalm 121 is NEW to the book and machzor-only, so this caption
  // is composed rather than inherited from the Shacharit row. CAPTIONS.md carries it first.
  "Psalm 121": "An ancient psalm for the dark nights of the soul.",
  // NOTE: no new "Psalm 27" row. The caption is name-keyed and the shipped line is true at
  // BOTH printings (the Erev Concluding's full psalm and this morning's two verses). One
  // caption, one home -- R-0803-489(2).
  // R-0803-511 (2026-08-24): the HaMelech row RETIRES with its unit -- the text now prints
  // inside Yishtabach's flow, under Yishtabach's heading and Yishtabach's caption.
  "Yotzer Or": "The first blessing of the Sh’ma — a moment of smallness, of taking a cosmic perspective.",
  "Ahavah Rabbah": "The second blessing of the Sh’ma — our connections and obligations to each other.",
  "V’ahavta": "The first paragraph of the Sh’ma — we must live our values, not just proclaim them.",
  // R-0803-488(5) / MK-20: composed with the peer flip -- this book heads one of the pair
  // and not the other, where MHN heads neither. The departure rides Daniel's veto register.
  "Emet v’Yatziv": "The Sh’ma’s last word, carried over and answered: what we just said is true — and the blessing of g’ulah begins.",
  "Mi Chamocha": "The song at the shore, sung again — the moment a people first sang itself free.",
  "The Silent Amidah": "Three steps forward, as if entering a small room.",
  "Avot v’Imahot": "We stand in a court we inherited — connection to the past becomes the day’s first plea: remember us for life.",
  "G’vurot": "Obligated to a future past our own lifetime — the power that gives life keeps faith with every creature, remembered.",
  "K’dushat HaShem": "A blessing of the Name, for a world governed by mercy.",
  "Uv’chein": "And so — three verses that crown the day: awe, then hope, then a world made whole.",
  "K’dushat HaYom": "The blessing that names the day: Yom HaZikaron, the Day of Remembrance.",
  "Un’taneh Tokef": "Our reckoning with mortality — there is no looking away on these days.",
  "K’dushah": "We raise our feet at kadosh as we strive toward holiness.",
  "Avodah": "We ask that what we do for the good turns out, in truth, to actually be for the good.",
  "Modim": "The blessing that counts the ordinary — breath, morning, mercy — and again: write us for a good life.",
  // R-0803-08: "the morning's" → "the day's" — Sim Shalom prints at Shacharit AND D1 Mincha.
  // Shalom Rav below keeps "the evening's": it prints only at the two Ma'ariv services.
  "Sim Shalom": "For peace, and to be written into the Book of Life — the day’s plea for wholeness.",
  "Shalom Rav": "For peace, and to be written into the Book of Life — the evening’s plea for wholeness.",
  "Kiddush": "Over a full cup we sanctify the day — Yom HaZikaron — and bless our arrival at a new year.",
  "Elohai N’tzor": "Space for the words of our heart.",
  // R-0803-198 (2026-08-11): reworded with the move to the Awakening — "walks in" was the
  // shofar-service processional staging, given up with the move (COMPOSED, flag for
  // Daniel; CAPTIONS.md edited first) — WAVE-SH.
  "Hineni": "Before the day’s first blessing, the one who leads tells the truth: unworthy, and doing it anyway — for us.",
  "Psalm 47": "The psalm the room sings itself into the blast — seven times over, until the last line is a shofar and the shofar answers it.",
  "Malchuyot": "The first sounding — we were made for the world, not the world for us.",
  "Zichronot": "The second sounding — a reminder that we are a people obligated by history.",
  "Shofarot": "The final sounding — a plea that we must never give up hope in the future.",
  "Hayom Harat Olam · Malchuyot": "After each blast: today the world is born, and we stand before it.",
  "Hayom Harat Olam · Zichronot": "After each blast: today the world is born, and we stand before it.",
  "Hayom Harat Olam · Shofarot": "After each blast: today the world is born, and we stand before it.",
  // RH-1CD-2: the promoted ark-opening/procession set. Captions reused VERBATIM from
  // editions/shabbat-shacharit.typ (one caption, one home); "Taking Out the Torah" is
  // rewritten because the ark now opens one unit earlier, at Vay'hi Binso'a.
  "Ein Kamocha": "We celebrate the pageantry and majesty of text.",
  "Vay’hi Binso’a": "The ark opens; we carry the Torah out, as Moses moved it through the wilderness.",
  "Taking Out the Torah": "At the open ark we name the ways of mercy, three times.",
  "Sh’ma": "The Sh’ma to a raised scroll — call and response — as we repeat these ancient words.",
  "L’cha Adonai HaGedulah": "The hakafah — the Torah walks among us; we reach to touch it as it passes.",
  // R-0803-202c (2026-08-11): "B’rich Sh’meih" row removed with the unit's cut from the
  // Torah service (CAPTIONS.md synced) — WAVE-SH.
  "Called to the Torah": "We tell the story, as we gather around the scroll and bless.",
  "Torah Reading · Day 1": "Day one’s reading — a warning of what can happen when we make each other into foreigners.",
  "Torah Reading · Day 2": "Day two’s reading: the binding of Isaac — the hardest story of the year, read on purpose, and a hand held back.",
  "Haftarah · Day 1": "The prophet’s echo: Hannah prays in silence at Shiloh and is remembered — the day’s own theme in one life.",
  "Haftarah · Day 2": "The prophet’s answer: Rachel weeping for her children, refusing comfort — and the promise they come home.",
  // MEMO-1 W2: the seven promoted units. Captions reused VERBATIM from
  // editions/shabbat-shacharit.typ (one caption, one home — CAPTIONS.md records
  // them by reference for this volume). "Returning the Torah" is retired with its
  // unit (MM-6 split it into Y'halelu + Eitz Chayim).
  "Blessing Before the Torah": "We bless before we read — Bar’chu again, this time a doorway into the words.",
  "Blessing After the Torah": "A blessing as we close the Torah reading.",
  "Mi Shebeirach": "We name those who need healing, and ask together for r’fuah sh’leimah.",
  "V’zot HaTorah": "The scroll lifted open — we point and sing: this is the Torah itself.",
  "Haftarah Blessing": "Before the prophets: a blessing for those who spoke truth in truth.",
  "Blessings After the Haftarah": "Four blessings after the prophets — the words are true, so let the promise be kept.",
  "Y’halelu": "The Torah lifted to go home — one last call and answer.",
  "Eitz Chayim": "The scroll goes home — a tree of life — turn us back, make our days new.",
  // RH-CMP-COV-2-4: rewritten with the move out of the Concluding — the open ark is no
  // longer part of the morning's staging (CAPTIONS.md III · The Amidah).
  "Avinu Malkeinu": "Out of the Amidah’s silence into the year’s plainest asking — as children, and as a people with only the asking.",
  "Hayom T’am’tzeinu": "Eight short askings, each answered Amen — the morning narrows, at the last, to one word: today.",
  // RH-CMP-COV-2-1 (W7-a): inherited verbatim from the Shacharit volume (CAPTIONS.md VI).
  "Ein Keloheinu": "A ladder of four names for the One, sung twice over — the letters themselves spelling amen.",
  "Yigdal": "Maimonides’ thirteen principles, set to song.",
  "Aleinu": "Born as a coronation song, sung now as a vision where everyone is obligated to each other — a fantasy of power spoken from powerlessness.",
  "Psalm 27": "L’David — the psalm of the season, said morning and evening from Elul through Sukkot: one thing I ask.",
  // R-0803-258: one caption for all three services’ closing blessing.
  "Birkat Kohanim": "The blessing turned outward — the whole room says it over the whole room, and the service ends in each other’s words.",
  // R-0803-08: drop "the evening's" — it prints at D1 Mincha too. Matches the evening
  // volume's own already-time-agnostic row ("seals the Amidah", CAPTIONS.md §4).
  // R-0803-204 (2026-08-11): "sealing the service" → "sealing the Amidah" — with the
  // morning's Full Kaddish moved to directly after Avinu Malkeinu, all four machzor
  // placements now seal an Amidah, and the morning one no longer ends a service
  // (COMPOSED, flag for Daniel; CAPTIONS.md edited first) — WAVE-SH.
  "Kaddish Shalem": "The Full Kaddish — its one added line, titkabel, asks that all we have prayed be received, sealing the Amidah.",
  "Mourner’s Kaddish": "Mourners rise; the community answers, and no one grieves alone — a prayer for the dead with no word for death.",
  "Shehecheyanu": "Day two: a fruit not yet tasted, and a blessing for arriving at a beginning.",
  "Adon Olam": "The service ends the way it began: in song, the melody carrying us out, night after night.",
  // Erev Ma’ariv · Sh’ma & Its Blessings (Wave 2)
  // R-0803-207 (2026-08-11): "Erev Ma’ariv · Day 2" caption row removed — the unit's
  // section (Ma'ariv Day 2 · Sh'ma & Its Blessings) is cut — WAVE-M2H.
  "Bar’chu": "The formal call to prayer — a room of individuals becomes a community, everyone facing the same center.",
  "Ma’ariv Aravim": "The first blessing of the evening turns cosmic — stardust on a small blue speck, one small piece of an enormous story.",
  "Ahavat Olam": "Love as mutual obligation — bound to those before us, those beside us, and most of all those still to come.",
  "The Sh’ma": "The line we say lying down and rising up, and hope to say last of all — Israel’s whole faith in six words.",
  "V’ahavta & Tzitzit": "And the answer: love with all your heart — bound to the hand, worn on the fringe, spoken to the children.",
  "Emet v’Emunah": "From declaring the One to begging for freedom — belief voiced the way the powerless voice a hope.",
  "Hashkivenu": "A prayer for when the dark feels total — belief in shelter and peace even when they’re hard to believe in.",
  "Tik’u vaChodesh": "Where Shabbat sets V’shamru, the festival sounds its own call — blow the shofar at the hidden moon, for this is the day.",
  "Candle Lighting": "The threshold of the new year — we greet one another, and the evening service begins.",
  "Havdalah": "The blessing that parts the day from the year it opened — wine and separation, then the day sung out.",
  // R-0803-491(3) / CAPTIONS.md §X — the new back-of-book unit. COMPOSED LINE.
  "Hineni · Full Text": "The leader’s prayer entire — the asking the service only opens and seals, kept here in full for whoever has to say it.",
  // XI · When Rosh Hashanah Falls on Shabbat (back matter, R-0803-512) — COMPOSED
  // R-0803-520(1) / CAPTIONS.md §XI: V’shamru is the fifth mover and sits first. Its
  // in-flow caption said the verses were sung "here before the shofar's own proof-text",
  // which goes false at the back of the book; this is the ruled replacement.
  "V’shamru": "When the first night is Shabbat: the two verses from Sinai, said before the festival sounds its own call.",
  "Vayechulu & Me’ein Sheva": "When the first night is Shabbat: the standing testimony, and the Reader’s sevenfold echo of the Amidah.",
  "Vatodi’einu": "When the second night follows Shabbat: Havdalah folded into the Amidah’s blessing of the day.",
  "Vayechulu at the Kiddush": "When the first night is Shabbat: the Kiddush opens with the Torah’s own account of the first rest.",
  "Yaknehaz": "When the second night follows Shabbat: the candle, and the separation between holy and holy.",
  "Tashlich": "At the water’s edge — the year’s failings let go into living water, cast into the depths of the sea.",
)

// ---------------- SPREAD flags (SPREAD-1/3) ----------------------------------
// Per-unit spread-integrity flag, read by startprayer/submark in book.typ (AR-1),
// same as captions/aliases. Values (SPREAD-1/9, Wave 4):
//   false   — no constraint (weak break).
//   true    — pinned to one open spread: verso start + <=2pp (gate Check C).
//   "flow"  — explicitly exempt (Check D).
//   "scene" — shofar sounding: verso start, verse chain uncut, the leaf-turn lands
//             on the blast (Check E turn-at-the-blast). Malchuyot/Zichronot/Shofarot.
//   "open"  — designed multi-page opener: verso start, uncut, <=4pp (per-unit
//             exceptions live in check_spread.py's OPEN_MAX_BY_UNIT — R-0803-298
//             gives Un'taneh Tokef 5pp for its who-shall-live display), NO blast after
//             it, so no turn check (Check F). Un'taneh Tokef.
//   "rise"  — standing = fresh page (SPREAD-10): verso start, no cap, no turn (Check H) —
//             turning the leaf and rising are one gesture. HaMelech, Vay'hi Binso'a
//             (the ark-opening, RH-1CD-2 — it took the flag from Taking Out the Torah),
//             Avinu Malkeinu, Aleinu (the full prostration), Mourner's Kaddish.
// Pinned units: the three Hayom Harat Olam refrains (true); the three soundings ("scene");
// Un'taneh Tokef ("open"); the five standing units ("rise"). EXHAUSTIVE: the assert below
// fails the compile if _units drifts. (Hineni flows — its false entry moved with the unit
// to the Awakening, R-0803-198, 2026-08-11 — WAVE-SH.)
// R-0803-471(7) (Daniel, 2026-08-18) — THE VERSO RULE KEEPS ONLY WHAT IT EARNS.
// SPREAD-10's "rise" flag (standing = a fresh page) forced a verso start for Aleinu, the
// Kaddishim, Avinu Malkeinu, HaMelech and Vay'hi Binso'a. A verso start is bought with a
// blank recto whenever the text lands wrong, and seventeen body-blank pages across the three
// volumes were the price. Daniel, on renders: "p33 is empty. that's a problem." / "p39 is
// empty." Asked to choose, he kept the rule only where it is liturgically load-bearing: the
// three shofar soundings ("scene"), Un'taneh Tokef ("open"), the Hayom Harat Olam refrains
// and Kiddush (true). Every "rise" becomes false — those units now start where they land.
// SPREAD-10 is SUPERSEDED for the "rise" class; the "scene"/"open"/true classes STAND.
// R-0803-472(8) (Daniel, 2026-08-19) — THE TWO-PAGE SPREAD STOPS BEING A GOVERNING VALUE.
// Verbatim: "i do not care about things starting on left or right side nearly as much as you
// think i do... other than starting a new service itself (shacharit, mincha, etc...), this just
// isn't an important consideration. I don't care nearly as much about the 2 page spread as i do
// about not having mostly empty pages."
// Every `true` pin is cleared, and R-0803-473(1) below clears the "scene"/"open" class in
// the same session — this volume keeps no verso pin at all.
// SPREAD-1/2/3 are SUPERSEDED for the `true` class as SPREAD-10 already was for "rise"
// (R-0803-471(7)). check_spread's C-check will have nothing left to enforce in two volumes, and
// that is the intended outcome, not a gap.
// R-0803-473(1) (Daniel, 2026-08-19) — EMPTY PAGES BEAT THE TURN AT THE BLAST. The three
// "scene" pins (Malchuyot, Zichronot, Shofarot) and Un'taneh Tokef's "open" pin were the last
// verso pins in this volume and the last significant source of blank pages: leaves before Psalm
// 47, Malchuyot and Zichronot carried no ink at all. Put the trade directly, Daniel took the
// pages. SPREAD-9's turn-at-the-blast and the "open" span cap RETIRE for this volume;
// check_spread's C/E/F checks will have nothing left to enforce here, which is the intended
// outcome and not a gap. The shofar service itself is untouched — it stays whole and in one
// place (R-0803-473(2)); only the forced leaf parity goes.
#let _spread=(
  // I · Awakening (machzor fork, R-0803-198/199 2026-08-11: Hineni moved in from the
  // Shofar Service, keeping its false flag; Hineh Mah Tov / Lev Tahor / Hodu cut — WAVE-SH)
  "Hineni": false, "Hareini": false,
  "Modah / Modeh Ani": false, "Mah Tovu": false, "Asher Yatzar": false, "Elohai N’shamah": false,
  "Birchot HaShachar": false, "Birkot HaTorah": false, "Eilu D’varim": false,
  "Chatzi Kaddish": false,
  // II · P'sukei D'zimra (shared). R-0803-511 (2026-08-24): HaMelech's entrance is no longer
  // a unit -- it prints inside Yishtabach, which carries the flag for both.
  "Baruch She’amar": false, "Ashrei": false,
  "Psalm 150": false,
  "Yishtabach": false,
  // II · Sh'ma & Its Blessings
  "Yotzer Or": false, "Ahavah Rabbah": false,
  "V’ahavta": false, "Mi Chamocha": false,
  // III · The Amidah
  "The Silent Amidah": false, "Avot v’Imahot": false, "G’vurot": false, "K’dushat HaShem": false,
  "Uv’chein": false, "K’dushah": false, "K’dushat HaYom": false, "Un’taneh Tokef": false, "Avodah": false,
  "Modim": false, "Sim Shalom": false, "Elohai N’tzor": false,
  // III(b) · Ma'ariv · Amidah — evening peace-blessing (reuses morning unit names;
  // "Shalom Rav" is the one genuinely-new unit, replacing Sim Shalom).
  "Shalom Rav": false,
  // IV · The Shofar Service (SPREAD-9): three soundings = multi-page scenes; each
  // Hayom Harat Olam = the identical landing spread after the blast (verso start).
  // R-0803-198 (2026-08-11): Hineni's entry moved to the Awakening group above — WAVE-SH.
  "Psalm 47": false,
  "Malchuyot": false, "Zichronot": false, "Shofarot": false,
  "Hayom Harat Olam · Malchuyot": false, "Hayom Harat Olam · Zichronot": false, "Hayom Harat Olam · Shofarot": false,
  // V · The Torah Service
  // RH-1CD-2 moved the "rise" flag one unit EARLIER, to Vay'hi Binso'a: the standing
  // gesture now begins where the ark actually opens. Everything inside that gesture
  // flows — Taking Out the Torah (which used to hold the flag), B'rich Sh'meih, and
  // the two procession units — because a forced verso anywhere in there would put a
  // page turn in the middle of one continuous standing moment at an open ark. Ein
  // Kamocha is said seated, before the ark opens: false.
  // R-0803-202c (2026-08-11): "B’rich Sh’meih" entry removed with the unit's cut — WAVE-SH.
  "Ein Kamocha": false, "Vay’hi Binso’a": false,
  "Taking Out the Torah": false,
  "Sh’ma": false, "L’cha Adonai HaGedulah": false,
  "Called to the Torah": false,
  "Torah Reading · Day 1": false, "Torah Reading · Day 2": false,
  "Haftarah · Day 1": false, "Haftarah · Day 2": false,
  // MEMO-1 W2 — the promoted units all flow (no spread pinning); hagbahah is the
  // section's one gold moment but a single stanza, so it does not need a spread.
  "Blessing Before the Torah": false, "Blessing After the Torah": false,
  "Mi Shebeirach": false,
  "V’zot HaTorah": false, "Haftarah Blessing": false,
  "Blessings After the Haftarah": false, "Y’halelu": false, "Eitz Chayim": false,
  // VI · Concluding — Aleinu = the once-a-year full prostration (RISE, not merely pinned)
  "Avinu Malkeinu": false, "Aleinu": false, "Mourner’s Kaddish": false, "Shehecheyanu": false,
  "Adon Olam": false,
  // Hayom T'am'tzeinu (RH-CMP-COV-004) — eight short sung lines; it flows rather than
  // pinning a spread, so Aleinu's "rise" still lands on its own verso.
  "Hayom T’am’tzeinu": false,
  // RH-CMP-COV-2-1 (W7-a): both false, as in the Shacharit manifest — neither pins a spread.
  "Ein Keloheinu": false, "Yigdal": false,
  // Ma'ariv · Concluding — Kaddish Shalem (new); Aleinu/Mourner's Kaddish/Adon Olam
  // reuse the shared keys above (name-keyed spread), so no new entries for them.
  "Kaddish Shalem": false, "Psalm 27": false, "Birkat Kohanim": false,
  // R-0803-207 (2026-08-11): "Erev Ma’ariv · Day 2" spread entry removed with the
  // unit's cut — WAVE-M2H.
  // Ma'ariv · Kiddush — false (flows): the RH Kiddush is a 3pp unit (full
  // Yom-HaZikaron day-blessing + Shehecheyanu, both with footnotes), so it can't
  // hold one open spread the way the shorter Shabbat Kiddush does. Whether to trim
  // to a spread (spread:true needs <=2pp) is a Wave-6 design call.
  "Kiddush": false,
  // Erev Ma’ariv · Sh’ma & Its Blessings (Wave 2)
  "Bar’chu": false, "Ma’ariv Aravim": false, "Ahavat Olam": false, "The Sh’ma": false, "V’ahavta & Tzitzit": false, "Emet v’Emunah": false, "Hashkivenu": false, "Tik’u vaChodesh": false,
  // honest stubs (VOLUME-ARCH-2)
  "Candle Lighting": false, "Havdalah": false, "Tashlich": false,
  // R-0803-487(1)/-488(5) / MK-19: the two new units. Every value in this dict stays
  // false -- P9 admits no non-false value, and none is introduced here.
  "Psalm 121": false, "Emet v’Yatziv": false,
  // R-0803-491(3): the new back-of-book unit. false, like every value in this dict.
  "Hineni · Full Text": false,
  // XI · the Shabbat addendum (R-0803-512, R-0803-519(4), R-0803-520(3)) — five
  // units in service order, every value false
  "V’shamru": false,
  "Vayechulu & Me’ein Sheva": false,
  "Vatodi’einu": false,
  "Vayechulu at the Kiddush": false,
  "Yaknehaz": false,
)
// Cross-asserts (SPREAD-1 / BET-4 drift guard): parallel name-keyed dicts must stay
// in sync with _units. Compile-time, fail-loud, byte-identical output.
#{
  let _names=()
  for _s in _units { for _u in _s.units { _names.push(_u) } }
  for _u in _names { assert(_u in _spread, message: "manifest (shirei-tshuvah): unit '" + _u + "' has no _spread entry") }
  for _k in _spread.keys() { assert(_k in _names, message: "manifest (shirei-tshuvah): _spread key '" + _k + "' is not a unit in _units") }
  // MZ-301 (R-0803-134): no two units inside ONE section may share a name.
  for _s in _units { let _seen=(:)
    for _u in _s.units { assert(_u not in _seen, message: "manifest (shirei-tshuvah): section '"
      + _s.name + "' lists unit '" + _u + "' twice — duplicate names inside one section cannot be told apart by unit-lookup, unit-folio or the rail (R-0803-129 / R-0803-134)"); _seen.insert(_u, true) } }
  for _v in _aliases.values() { assert(_v in _names, message: "manifest (shirei-tshuvah): alias target '" + _v + "' is not a unit in _units") }
  let _secnames = _units.map(s => s.name.replace("\u{2019}", "'"))
  for _sv in _services { for _sec in _sv.sections { assert(_sec.replace("\u{2019}", "'") in _secnames, message: "manifest (shirei-tshuvah): _services section '" + _sec + "' is not a section in _units") } }
}

// ---------------- the manifest -----------------------------------------------
// `series` (AR-6) is the family line printed above each volume's wordmark.
#let EDITION=(
  printing: (mark: none, full: "Printed 5787 · 2026"),  // R-0803-125: no year in the running footer; an ordinal mark returns here only when a SECOND pagination enters pew use
  wordmark: "SHIREI TSHUVAH",
  series: "Shirei Tfilah",
  title: (en: "Shirei Tshuvah", full: "Shirei Tshuvah · A Machzor for Rosh Hashanah", he: "שִׁירֵי תְּשׁוּבָה"),
  opener-count: 7,  // morning openers: Awakening · P'sukei · Sh'ma · Amidah · Torah · Shofar · Concluding (RH-1CD-4 order; multi-service: rail scopes by service, not this count)
  // R-0803-494(1)'s pre-ruled fallback. THE ONE PLACE THE MACHZOR'S PARITY IS SET, and it
  // is re-derived at every wave that moves the interior -- never left to inertia.
  //
  //   2026-08-20, OFF: after the V3 revert the interior landed on 201 and the R-0803-242
  //     trailing leaf made 202 EVEN by itself, so a pad would have pushed it to an ODD 203.
  //   2026-08-21, ON (R-0803-501(3)): the legend rewrite spent one front-matter page and
  //     re-materialized the UT verso (202 -> 204), and the three new service title leaves
  //     spend three more (204 -> 207). 207 is ODD, so the pad comes back on and the volume
  //     ships EVEN at 208. The pad leaf is the wordmark leaf below, not a blank -- it
  //     carries the series mark, the Hebrew title, the wordmark and the congregation line,
  //     so turning it on adds no sub-band page (R-0803-485(1)).
  //   2026-08-21, STILL ON, RE-DERIVED (R-0803-504, HANDOFF-CODE-LAYOUT-2 §1): the same
  //     day's legend compaction took the front-matter page back and the UT verso
  //     un-materialized with it, so the interior is 205 -- ODD again, by a different
  //     route -- and the pad still ships the volume EVEN, now at 206. THE FLAG DID NOT
  //     MOVE AND THE ARITHMETIC DID: that is exactly why this log exists, and why the
  //     next wave must re-derive rather than read the flag and assume the reason.
  //   2026-08-21, OFF, RE-DERIVED (R-0803-507(1)(2), HANDOFF-CODE-BOARD-CLOSE §1): the
  //     five severance closures put three pages into the interior, 205 -> 208, and 208
  //     is EVEN on its own. So the pad comes OFF and the volume ships 208 rather than
  //     an ODD 209. The next wave re-derives this the same way: measure the interior,
  //     do not read this flag and infer the reason. Both states were measured at the
  //     closing tree (208 EVEN off · 209 ODD on, exactly one leaf apart) and NEITHER
  //     carries a page below the 0.5% body band.
  //
  //   2026-08-24, ON, RE-DERIVED (R-0803-517(3), HANDOFF-CODE-READ-WAVE-2 P6). The
  //     doctrine is stated for the first time in the terms that actually bind: "the
  //     machzor ships EVEN, pad deliberate, one place" means DANIEL'S PRINTED (LICENSED)
  //     VOLUME ships even; the public lane's parity falls where it falls, and the two
  //     lanes sit an odd page count apart and are always opposite. Measured at this
  //     wave's closing tree, after R-0803-512 moved four Shabbat blocks to the back
  //     matter and R-0803-511 retired HaMelech: LICENSED 203 ODD with the pad off, 204
  //     EVEN with it on; PUBLIC 200 EVEN off, 201 ODD on. The pad goes ON, because the
  //     licensed volume is the one that gets printed. The next wave re-derives this the
  //     same way: measure BOTH lanes, require EVEN of the licensed one, and do not read
  //     this flag and infer the reason.
  //
  // Default is TRUE in shirei-tshuvah-FULL.typ, so no other volume is affected by this key.
  parity-pad: true,
  units: _units,
  sections: _units.map(s => s.name),
  services: _services,
  aliases: _aliases,
  captions: _captions,
  spread: _spread,
  // MAAR-4 (2026-07-23 gate-#3): a machzor is always within the Ten Days, so the
  // Kaddish doubling (l'eila ul'eila; min-kol→mikol) is printed INLINE, not via the
  // seasonmark pointer. Shared Kaddish functions read this flag; shipped volumes
  // omit it (default false) → byte-identical.
  kaddish-doubled: true,
  // RH-1B-14 / RH-1B-15 (Daniel, Wave 1B): the machzor capitalizes the divine
  // Name and divine epithets ("Your Name", "God Most High") in all positions;
  // the shipped volumes keep their lowercase bytes and the cross-volume
  // divergence is accepted and logged. Shared files read this flag so that
  // EVERY machzor printing of a shared text moves together — sweeping only the
  // machzor-owned copy of a text that also prints from shared/ makes the book
  // contradict itself (proven at Aleinu in W3-B). Shipped volumes omit the flag
  // → default false → byte-identical.
  divine-caps: true,
  // "shofar-full" IS DELIBERATELY ABSENT HERE — R-0803-457(1) (Daniel, 2026-08-18),
  // FROZEN AND DECLARED. It is the third flag of this convention (cf. kaddish-doubled,
  // divine-caps above) and the only one no shipped manifest sets. Omitted → default
  // false → the three preserved stations in content/rosh-hashanah/shofar.typ render
  // NOTHING, which is the ruled state: the text survives in source so it can never be
  // lost, it stays unprinted because this congregation does not say it, and no English
  // is drafted for it. Setting it true is a PROOF COMPILE only (check.sh does exactly
  // that on a throwaway copy of this file: 281pp flagged vs 267pp default). Adding the
  // key to this manifest would print six prayers the congregation does not say.
)

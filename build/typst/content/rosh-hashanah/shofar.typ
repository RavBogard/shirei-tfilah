#import "../../book.typ": *
// RH-1CD-7: Malchuyot's own body — Aleinu's first paragraph and Al ken n'kaveh —
// comes from concluding-rh.typ by reference, not by copy, so the book's two
// printings of Aleinu cannot drift apart.
#import "concluding-rh.typ": aleinu-p1-he, aleinu-p1-en, al-ken-nkaveh-he, al-ken-nkaveh-en

// ============================================================================
// THE SHOFAR SERVICE — Malchuyot · Zichronot · Shofarot (spec-shofar-service,
// QS-RH-C / RQ5). Full three-fold structure; Hayom Harat Olam + Areshet after
// each set; blast patterns as rubric + ritual marks.
//
// FABLE-PANEL PASS (2026-07-11): the full verse-chains — opening paragraphs, the
// scriptural verses of each set (Hebrew verbatim from sources/6-01…6-03, Divine
// Name → יְיָ), the sung refrains (Hayom Harat Olam + Areshet), and the blessing
// seals — are drafted and have passed the three-lens panel (Hebrew/nikud vs.
// source · translit vs. the de-accented scheme · translation voice + stance).
// Translit fixes and one restored English clause are applied; English voice
// reviewed clean. The two chatimah metegs are restored to source per Daniel's
// ruling (2026-07-11): מֶֽלֶךְ / הָאָֽרֶץ (Malchuyot) and שׁוֹמֵֽעַ (Shofarot).
// The Zechariah Adonai-Elohim form יֱהֹוִה is kept as source (see Shofarot note).
// ============================================================================

// ---- R-0803-203 (2026-08-11): the calls print — WAVE-SH ----
// Until now the blast patterns existed only as italic rubrics; a caller could
// not lead the room from them. Each station now ends with a followable call
// block at its seam — one leader rubric + three call-rows, centered, GOLDD
// smallcaps. Gold per the book's own discipline (SH-16/31/40: gold =
// convergence, as in the K'dushah responses): the blasts are the convergence
// moment the whole service builds toward. Placed INLINE before each Hayom
// Harat Olam startprayer — same structural logic as the shofar blessings
// below (see the RH-1CD-3 note): a new unit would break the W-1 turn-at-the-
// blast scene geometry. block(breakable:false) so a page turn never splits
// the rows. Call names spelled exactly as the existing rubrics spell them
// (Tekiah, Shevarim, Teruah; en-dash in Shevarim–Teruah).
// COMPOSED DISPLAY TEXT — flagged for Daniel's review: the leader-rubric
// wording and the TEKIAH GEDOLAH close of the final Shofarot row (the
// traditional last call; it appears at that station only).
// Feed: the leader line rides #rubric and so reaches the feed; the call-rows
// are display-only performance furniture (like the rubrics they replace).
// If they should ever reach the feed, ride them on a second (type:"rubric")
// mark — do not invent a new feed type.
// CANDIDATE A — "THE CALLS ARE THE PAGE" (R-0803-219..226): each station's calls
// move OFF the chatimah's page and onto a dedicated, monumental page of their own —
// a small station marker, the leader rubric, then the three rows at large scale,
// vertically weighted so the whitespace above/below reads as deliberate mass, not
// a leftover. Opening weak pagebreak: never strands a blank leaf if the prior page
// already ran out (matches the book's own startprayer idiom, book.typ ~line 781).
// CLOSING pagebreak is a HARD (non-weak) break: with the manifest's HHO pins now
// released (R-0803-224 fix), Hayom Harat Olam flows immediately in the source —
// without a hard break here it would print ON the calls page itself, splitting
// the fr-spacing between the calls and HHO/Areshet and collapsing the "monumental,
// deliberate whitespace" page into a cramped shared one. The hard break keeps the
// calls page dedicated (its 1fr/2fr now own the WHOLE remaining page) and gives
// Hayom Harat Olam a clean opener of its own — never a blank leaf, since HHO/Areshet
// always has real content to fill the next page.
// R-0803-276 (Daniel, 2026-08-14): the calls take their Hebrew — the caller can now
// read the row in the language the room hears it named in. `he:` is ADDITIVE: a call-row
// without it returns exactly what it returned before, so nothing else on these pages
// moves. Arrangement per the comparands: Hebrew ABOVE, Latin below. Weight 500 is
// David Libre's Medium — the same choice #stanza(sung:) makes, and for the same reason:
// at display size "bold" fills in the nikud (build/fonts ships no SemiBold, so 600 would
// silently fall to Bold). Hebrew at the Latin's nominal size: David Libre's letters run
// ~0.53em against smallcaps' ~0.5em, so equal nominal size reads as equal weight of ink.
#let call-row(s, size: if LPMODE {18pt} else {12.5pt}, tracking: 1.4pt, he: none)={
  if he != none {
    align(center, text(font:"David Libre", lang:"he", dir:rtl, size:size,
      weight:500, fill:GOLDD)[#he])
    v(3pt)
  }
  align(center,
    text(size:size, weight:"semibold", fill:GOLDD, tracking:tracking)[#smallcaps(s)])
}
#let station-mark(station, ordinal)=align(center,
  text(size:if LPMODE {16pt} else {9.5pt}, weight:"bold", fill:GOLDD, tracking:2pt)[
    #upper(station)#h(8pt)#text(fill:if LPMODE {INK} else {rgb("#8a8470")})[·]#h(8pt)#upper(ordinal)])
// R-0803-227 (Daniel's revoked-exemption ruling, 2026-08-12): `preamble` — optional
// content printed at the TOP of the calls' own dedicated page, ABOVE the v(1fr) that
// weights the call-rows toward the page's vertical center. Lets the monumental page
// absorb genuinely short, page-filling content (here: Malchuyot's Shehecheyanu seal,
// moved down from the ordinary text flow) instead of that content stranding its own
// mostly-blank page upstream — the page stays monumental (the calls still own the
// bulk of the whitespace via 1fr/2fr), it just also carries one short blessing at its
// head. Additive/default none: Zichronot's and Shofarot's calls pages (no preamble
// passed) are byte-identical to before.
// R-0803-513(7) (Daniel, RN-16, 2026-08-24): WHEN A PREAMBLE RIDES, THE OPENING BREAK
// DOES NOT. The unconditional break pushed the preamble (Malchuyot's shofar blessings)
// onto a page of its own, stranding the chatimah page above it near-empty -- folio 134's
// "empty bottom." Without it the preamble flows on where the text already is, and the
// v(1fr) below still carries the call-rows whole onto their own monumental page.
// Zichronot and Shofarot pass no preamble and are byte-identical to before.
#let shofar-calls(final: false, station: none, ordinal: none, preamble: none)={
  if preamble == none { pagebreak(weak:true) }
  if preamble != none {
    preamble
    v(16pt)
    line(length:100%, stroke:(if LPMODE {1pt+INK} else {0.4pt+rgb("#8a8470")}))
  }
  v(1fr)
  block(breakable:LPMODE, width:100%, {
    if station != none {
      station-mark(station, ordinal)
      v(16pt)
    }
    

    if ordinal == 1 { note([In many communities these blasts crown a Musaf service; this book
      sounds them within the morning service itself.]) }
    v(22pt)
    if final {
      call-row("Tekiah · Shevarim–Teruah · Tekiah", size:20pt, tracking:0.2pt, he:"תְּקִיעָה · שְׁבָרִים־תְּרוּעָה · תְּקִיעָה")
      v(22pt)
      call-row("Tekiah · Shevarim · Tekiah", size:24pt, he:"תְּקִיעָה · שְׁבָרִים · תְּקִיעָה")
      v(26pt)
      call-row("Tekiah · Teruah · Tekiah Gedolah", size:26pt, he:"תְּקִיעָה · תְּרוּעָה · תְּקִיעָה גְּדוֹלָה")
    } else {
      call-row("Tekiah · Shevarim–Teruah · Tekiah", size:20pt, tracking:0.2pt, he:"תְּקִיעָה · שְׁבָרִים־תְּרוּעָה · תְּקִיעָה")
      v(24pt)
      call-row("Tekiah · Shevarim · Tekiah", size:22pt, he:"תְּקִיעָה · שְׁבָרִים · תְּקִיעָה")
      v(24pt)
      call-row("Tekiah · Teruah · Tekiah", size:22pt, he:"תְּקִיעָה · תְּרוּעָה · תְּקִיעָה")
    }
  })
  v(2fr)
  pagebreak()
}

// ============================================================================
//
#let shofar-blessings-page(body, standalone: true) = {
  if standalone { pagebreak(weak: true) }
  if standalone { v(1fr) } else { v(26pt) }
  let _wrap(inner) = if LPMODE { inner } else { block(breakable: false, width: 100%, inner) }
  _wrap({
    station-mark("Birchot HaShofar", "Before the First Sounding")
    v(16pt)
    align(center, line(length: 34%, stroke: 0.6pt + GOLDD))
    v(22pt)
    body
    v(20pt)
    align(center, line(length: 34%, stroke: 0.6pt + GOLDD))
  })
  if standalone { v(2fr) }
  pagebreak()
}

// CANDIDATE A · G/return (SPREAD-9): the shared spine of the three Hayom Harat Olam
// refrains, wrapped in ONE function so the identical parts cannot drift by hand-copy
// across the three call sites — "an identical block scaffold" for the part that CAN be
// identical. What still differs by design (and is NOT wrapped here) is p4's own content
// asymmetry: the leader-rubric wording differs at each sounding, Malchuyot's English
// carries a footnote (engn) where Zichronot/Shofarot's plain English (eng) does not, and
// Areshet's English prints only at Malchuyot (probe_shofar_p4.py). That asymmetry is why
// Check G still measures blocks=5/4/4 across the three occurrences even after this wrap —
// a content-policy fact upstream of layout, not a scaffold defect; recorded honestly for
// Daniel rather than papered over with padding.
// WAVE-FINAL note: with Areshet's English restored at all three soundings (below), Check
// G now measures blocks=5/5/5 -- the asymmetry above is resolved by content, not layout.
//
//
//
#let HHO-OPEN-A = "Today, the world is born. Today, all its creatures stand in judgment."
#let HHO-OPEN-B = "Today, the world is born. Today, all its creatures equally stand in judgment."
#let HHO-OPEN = HHO-OPEN-A
#let HHO-TAIL = " If as children: have mercy on us, as a parent has mercy on their children. If as servants: our eyes are turned to You, waiting — until You are gracious, and bring our judgment forth, clear as light — awesome and holy One."
#let HHO-EN = HHO-OPEN + HHO-TAIL
#let hho-stanza()=stanza("Hayom harat olam, hayom ya’amid bamishpat kol y’tzurei olamim. Im k’vanim, im ka’avadim. Im k’vanim, rachameinu k’rachem av al banim. V’im ka’avadim, eineinu l’cha t’luyot, ad shet’chaneinu v’totzi cha’or mishpateinu, ayom kadosh.",
  "הַיּוֹם הֲרַת עוֹלָם, הַיּוֹם יַעֲמִיד בַּמִּשְׁפָּט כָּל יְצוּרֵי עוֹלָמִים. אִם כְּבָנִים, אִם כַּעֲבָדִים. אִם כְּבָנִים רַחֲמֵנוּ כְּרַחֵם אָב עַל בָּנִים. וְאִם כַּעֲבָדִים עֵינֵינוּ לְךָ תְלוּיוֹת, עַד שֶׁתְּחָנֵּנוּ וְתוֹצִיא כָאוֹר מִשְׁפָּטֵנוּ, אָיוֹם קָדוֹשׁ.")
#let areshet-stanza(seal-tr, seal-he, note: none)=stanza("Areshet s’fateinu ye’erav l’fanecha, El ram v’nisa, mevin uma’azin, mabit umakshiv l’kol t’ki’ateinu, ut’kabel b’rachamim uvratzon seder " + seal-tr + ".",
  "אֲרֶשֶׁת שְׂפָתֵינוּ יֶעֱרַב לְפָנֶיךָ, אֵל רָם וְנִשָּׂא, מֵבִין וּמַאֲזִין, מַבִּיט וּמַקְשִׁיב לְקוֹל תְּקִיעָתֵנוּ, וּתְקַבֵּל בְּרַחֲמִים וּבְרָצוֹן סֵדֶר " + seal-he + ".", note: note)

// R-0803-226 (Daniel's revoked-exemption ruling, 2026-08-12): byte-identical clone of
// book.typ's startprayer() (~line 741) with ONE change — the SPREAD-9 "scene" forced
// verso pagebreak (`if sp == true or sp in (...) { pagebreak(to:"even") }`) is removed.
// The verso jump for this unit is now done ONCE, up front, by the entry file's own
// `#pagebreak(to:"even")` inserted immediately before `#sectionopener(10, ...)` — so
// the section title and Malchuyot's opening land on the SAME physical (already-verso)
// page instead of two. Everything else — state updates, unit-mark, feed-mark, the
// eyebrow + heading block — is untouched, so the gate's page-detection (which reads
// feed marks, not which code path produced the break) still sees Malchuyot open on
// an even page. Local clone, not a book.typ edit — same idiom as stanza-flow() above.
#let startprayer-flow(en, he, sec: "Kabbalat Shabbat", newpage: false, unit: none, id: none)={
  context {
    let ed=ss-edition.get()
    let hit=unit-lookup(ed, en, unit: unit, sec: sec)
    let cap=if hit != none { ed-lookup(ed.captions, id, hit.name, "") } else { "" }
    if hit != none {
      cursec.update(hit.sec)
      curunit.update(hit.unit)
      caption.update(cap)
    } else {
      curunit.update(-1)
      caption.update("")
    }
  }
  // NO pagebreak here — the caller already forced the verso jump (see shirei-tshuvah-FULL.typ).
  context {
    let ed=ss-edition.get()
    let hit=unit-lookup(ed, en, unit: unit, sec: sec)
    let cap=if hit != none { ed-lookup(ed.captions, id, hit.name, "") } else { "" }
    if hit != none {
      let m=(sec: hit.sec, unit: hit.unit, cap: cap)
      if id != none { m.insert("id", id) }
      unit-mark(m)
      feed-mark((type:"unit", id:id, name:hit.name, section:hit.sec, caption:cap))
    } else {
      let m=(sec: none, unit: -1, cap: "")
      if id != none { m.insert("id", id) }
      unit-mark(m)
    }
  }
  v(9pt)
  block(breakable:LPMODE, sticky:true, {
    grid(columns:(1fr,auto), align:(left+bottom,right+bottom), column-gutter:12pt,
      text(size:if LPMODE {27pt} else {18pt},weight:"bold",fill:TWID)[#en], hb(text(weight:"bold")[#he], size:if LPMODE {29pt} else {19pt}))
    v(4pt); line(length:100%, stroke:0.7pt+GOLD); v(9pt)
  })
}

// =========================== PSALM 47 · BEFORE THE BLASTS ===========================
// R-0803-251.2 (Daniel, 2026-08-14, on P2-COVERAGE-MZ-502): Psalm 47 RETURNS. It is the
// standard Ashkenazi lead-in to the sounding and the room sings it; Metsudah, this book's
// governing witness under MM-7, prints it with its own explanation ("This Psalm (47) is
// recited seven times prior to the sounding of the Shofar"). Its absence was never a cut —
// R-0803-222 enumerates what came OUT and never names it; it was simply never in the file.
// Printed ONCE, with the rubric carrying the sevenfold tradition, per the ruling.
//
// The Hebrew is MAM (Psalms 47:1–10) with the house Tetragrammaton substitution and nothing
// else — assembled from the Sefaria fetch itself under R-0803-285's re-check rule, which
// does at all 43 of this file's other occurrences.
//
//
//
#[
#set block(spacing: 2pt)
#set par(spacing: 2pt)
#startprayer-flow("Psalm 47", "לַמְנַצֵּחַ", sec: "The Shofar Service", unit: "Psalm 47", id: "shofar.psalm-47@rh-shacharit")
#rubric([This psalm is sung before the shofar is sounded.])
#v(12pt)   // R3: the air the 2pt compaction took back out from under the rubric
#stanza("Lamnatzeach livnei Korach mizmor. Kol ha’amim tik’u chaf, hari’u leiElohim b’kol rina. Ki Adonai elyon nora, melech gadol al kol ha’aretz.",
  "לַמְנַצֵּחַ ׀ לִבְנֵי־קֹרַח מִזְמוֹר׃ כׇּל־הָעַמִּים תִּקְעוּ־כָף הָרִיעוּ לֵאלֹהִים בְּקוֹל רִנָּה׃ כִּי־יְיָ עֶלְיוֹן נוֹרָא מֶלֶךְ גָּדוֹל עַל־כׇּל־הָאָרֶץ׃")
#stanza("Yadber amim tachteinu, ul’umim tachat ragleinu. Yivchar lanu et nachalateinu, et g’on Ya’akov asher ahev sela.",
  "יַדְבֵּר עַמִּים תַּחְתֵּינוּ וּלְאֻמִּים תַּחַת רַגְלֵינוּ׃ יִבְחַר־לָנוּ אֶת־נַחֲלָתֵנוּ אֶת־גְּאוֹן יַעֲקֹב אֲשֶׁר־אָהֵב סֶלָה׃")
#stanza("Ala Elohim bitru’a, Adonai b’kol shofar. Zamru Elohim zameiru, zamru l’malkeinu zameiru.",
  "עָלָה אֱלֹהִים בִּתְרוּעָה יְיָ בְּקוֹל שׁוֹפָר׃ זַמְּרוּ אֱלֹהִים זַמֵּרוּ זַמְּרוּ לְמַלְכֵּנוּ זַמֵּרוּ׃")
#stanza("Ki melech kol ha’aretz Elohim, zamru maskil. Malach Elohim al goyim, Elohim yashav al kisei kodsho.",
  "כִּי מֶלֶךְ כׇּל־הָאָרֶץ אֱלֹהִים זַמְּרוּ מַשְׂכִּיל׃ מָלַךְ אֱלֹהִים עַל־גּוֹיִם אֱלֹהִים יָשַׁב ׀ עַל־כִּסֵּא קׇדְשׁוֹ׃")
#sealn("N’divei amim ne’esafu am Elohei Avraham, ki leiElohim maginei eretz, m’od na’ala.",
  "נְדִיבֵי עַמִּים ׀ נֶאֱסָפוּ עַם אֱלֹהֵי אַבְרָהָם כִּי לֵאלֹהִים מָגִנֵּי־אֶרֶץ מְאֹד נַעֲלָה׃")
#eng(translates: (1, 5), "For the leader — a psalm of the Korahites. All you peoples, clap your hands; raise a shout to God with a voice of song. For the Eternal Most High is awesome, great Sovereign over all the earth — who subdues peoples beneath us, nations beneath our feet; who chose our portion for us, the pride of Jacob, beloved. Selah. God has risen amid the blast; the Eternal, at the sound of the shofar. Sing to God, sing; sing to our Sovereign, sing. For God is Sovereign of all the earth — sing a song of insight. God reigns over the nations; God is seated on a holy throne. The generous of the peoples are gathered, the people of the God of Abraham — for the shields of the earth belong to God, who is very highly exalted.")
]

// R-0803-251.2 binds Wave 2 to re-verify the turn-at-the-blast after Psalm 47 goes in,
// and it needed the check: the psalm runs 1.08 pages, so it pushed Malchuyot off its verso
// and the E/scene gate caught the scene opening on a recto. The verso jump is restored
// here — the same pagebreak(to:"even") that book.typ's startprayer emits for every
// spread:"scene" unit, which this file's flow clone does not emit because the caller used
// to supply it before the section opener. Slack before a scene is the book's designed
// behaviour, not padding.
//
// R-0803-327 (Daniel, 2026-08-15) flips THIS break, and only this one, to "odd" — the
// asymmetric parity of GRETURN-STUDY option D. Malchuyot runs 4pp where Zichronot and
// Shofarot run 3pp, so from a common start its Hayom Harat Olam lands on the opposite
// parity from theirs and a body-blank leaf is stranded between the scenes. An even-length
// scene reproduces its start parity; an odd-length one flips it — so giving the 4pp scene
// the OPPOSITE start lands all three refrains together. Zichronot, Shofarot and the
// section opener are untouched and still open verso; the cost is that Malchuyot's own
// scene now opens recto, which E/scene takes as a named, ruled, single-unit exception.
// R-0803-473(3) (Daniel, 2026-08-19): the pagebreak(to:"odd") that stood here is DELETED.
// It existed to flip Malchuyot’s start parity so all three refrains would land together,
// taken as a named exception to E/scene — and R-0803-473(1) retired E/scene for this
// volume. The break bought a parity nobody enforces and paid a blank leaf for it.
// =========================== MALCHUYOT ===========================
// R-0803-513(6) (Daniel, RN-15/RN-18, 2026-08-24): MALCHUYOT OPENS A FRESH PAGE.
#pagebreak(weak: true)
#startprayer-flow("Malchuyot", "מַלְכֻיּוֹת", sec: "The Shofar Service", id: "shofar.malchuyot@rh-shacharit", newpage: true)
// RH-1CD-11 (RH-COVERAGE-006): the book never said that the shofar is not sounded on
// Shabbat — the single most consequential RH-on-Shabbat difference (Mishnah RH 4:1;
// SA OC 588:5), in a book that otherwise brackets the Shabbat year everywhere. Sited at
// the head of the Shofar Service so it governs all three soundings and the blessings.
// Voice matched to the Avinu Malkeinu note in concluding-rh.typ and to the
// "When the first day falls on Shabbat" rubrics in mincha-rh.typ and tashlich.
// R-0803-513(6) (Daniel, 2026-08-24): "Traditionally" -- the sole site of this line.
// RH-1CD-7 (Daniel 2026-07-27, on RH-LITURGY-008 + RH-COVERAGE-007): until now this
// blessing had NO BODY. It printed Ochila and then two rubrics that sent the davener
// forty folios away — "see the Concluding prayers" — for the two paragraphs the
// blessing is actually made of. A congregation praying Malchuyot from these pages
// either flipped mid-blessing or skipped the text the blessing is named for.
// Metsudah's own order (Musaf, First Day, Malkhuyot §2/§4/§6/§8) is now the page's:
// Aleinu ¶1 (§2) → [Heyeh im pifiyot, §4 — not in this book] → Ochila (§6) →
// Al ken n'kaveh (§8), whose closing כַּכָּתוּב בְּתוֹרָתֶךָ יְהֹוָה יִמְלֹךְ לְעֹלָם וָעֶד **IS** the
// first of the ten verses of sovereignty — so it is printed ONCE, here, and the
// verse-chain below now opens at V'ne'emar (§9) where it used to repeat it.
// Q6-footnote (R-0803-224, re-anchored by R-0803-456(3)): the note now hangs off Aleinu
// ¶1's own English, the liturgy it explains, through aleinu-p1-en()'s teaching: parameter
// (concluding-rh.typ) — which defaults to none, so the Concluding Aleinu that shares those
// functions verbatim is untouched and the note does not double there. The earlier
// objection to anchoring inside them, and the earlier "off-limits to this sitting" scope
// on concluding-rh.typ, are both retired by R-0803-456(3).
// R-0803-251 / P2-ACAD-MZ-510: the volume's single largest structural choice — printing the
// three shofar orders free-standing, with no Musaf — was never disclosed to the reader. The
// word "Musaf" appeared in this book only in source comments and one AR-3 id. Voice
// precedent: shacharit/amidah.typ:110, which tells the reader Yism'chu "belongs, in the
// traditional siddur, to the additional Musaf service that this book does not include."
#[
#set block(spacing: 8pt)
#set par(spacing: 8pt)
#eyebrowcue("The Great Aleinu", none)
// R-0803-371 (Daniel, "whatever is traditional"): the full prostration belongs HERE, at the
// Great Aleinu, not at the Concluding one — so the mark moves here from concluding-rh.typ:265,
// set the way it was set there: immediately before the paragraph it belongs to.
// R-0803-458(2): mark re-seated onto the line it governs (was a standalone gutter call).
#aleinu-p1-he(ritual: [some kneel all the way down here])
// R-0803-289 · R-0803-456(3): F-43's re-anchor. The Malchuyot teaching (231 words,
// restored verbatim by WB-151) hangs off THIS English now — the liturgy it explains —
// and not off the instruction line above it, which is the register error F-43 names and
// the largest instance of it in the book. Both former footnotes are preserved WORD FOR
// WORD and joined as one note, so the marker sets once at the end of the paragraph
// instead of twice on an instruction. The only bytes added are the paragraph break.
#aleinu-p1-en()
]
// R-0803-225 (Daniel's standing ruling, WAVE-final 2026-08-12): the sitting requires
// this cut text to SURVIVE IN SOURCE behind an edition flag, not a comment -- p4's
// station excision (the verse-chains, pleas, Ochila, Al ken n'kaveh, V'gam et Noach,
// the remembrance chain, zochreinu, both Shofarot verse-chains, t'ka b'shofar) is
// reproduced here verbatim, wrapped in the book's OWN manifest-override convention
// (cf. EDITION's kaddish-doubled / divine-caps flags, editions/shirei-tshuvah.typ;
// ed.at(key, default:...) via ss-edition, book.typ). Shipped manifests omit
// "shofar-full" -> default false -> this block renders NOTHING, so the default PDF
// is byte-for-byte the plain-cut version. Set shofar-full: true on EDITION to compile
// the preserved path (proof compile only; see WAVE-NOTES.md).
// FROZEN AND DECLARED — R-0803-457(1) (Daniel, 2026-08-18). This block is DELIBERATELY
// DORMANT, and that is a ruling, not an open question. The text is preserved so it can
// never be lost; it does not print because this congregation does not say it; and NO
// English is drafted for it, by ruling — an unprinted block gets no translation work.
// Both halves are gated (check.sh, "shofar-full gate"): the flagged build must keep
// COMPILING, and the default build must keep printing NOTHING. Measured 2026-08-18:
// 281pp flagged vs 267pp default, +14. Do not re-open this as ambiguity, do not draft
// English for it, and do not delete it.
#context {
  let ed = ss-edition.get()
  if ed.at("shofar-full", default: false) [

#stanza("Ochila la’El, achaleh fanav, esh’ala mimenu ma’aneh lashon. Asher bik’hal am ashira uzo, abi’a r’nanot b’ad mifalav. L’adam ma’archei lev, umei’Adonai ma’aneh lashon. Adonai, s’fatai tiftach, ufi yagid t’hilatecha. Yihyu l’ratzon imrei fi v’hegyon libi l’fanecha, Adonai tzuri v’go’ali.",
  "אוֹחִֽילָה לָאֵל. אֲחַלֶּה פָנָיו. אֶשְׁאֲלָה מִמֶּנּוּ מַעֲנֵה לָשׁוֹן: אֲשֶׁר בִּקְהַל עָם אָשִֽׁירָה עֻזּוֹ. אַבִּֽיעָה רְנָנוֹת בְּעַד מִפְעָלָיו: לְאָדָם מַעַרְכֵי לֵב. וּמֵיְיָ מַעֲנֵה לָשׁוֹן: אֲדֹנָי, שְׂפָתַי תִּפְתָּח. וּפִי יַגִּיד תְּהִלָּתֶֽךָ: יִהְיוּ לְרָצוֹן אִמְרֵי פִי וְהֶגְיוֹן לִבִּי לְפָנֶֽיךָ יְיָ צוּרִי וְגוֹאֲלִי:")
#engn("I wait for God; I plead for God's presence; I ask for the words to say. In the assembly of the people let me sing God's strength, pour out gladness for all that God has made. The heart's arranging is a person's; the tongue's answer is from the Eternal. O God, open my lips, that my mouth may declare Your praise. May the words of my mouth and the meditation of my heart be acceptable before You, Eternal, my Rock and my Redeemer.",
  [The mitzvah of the day is to HEAR the shofar, not to sound it (Rosh Hashanah 27b–28a) — which is why the room’s part is to stand still and listen, and why the blessing is said by the one who sounds it on everyone’s behalf.])

// Ten verses of sovereignty — Torah · Ketuvim · Nevi'im · sealed by the Sh'ma.
// fable-panel reviewed 2026-07-11 — English voice clean; translit fixes applied; chatimah meteg restored to source (Daniel 2026-07-11). Hebrew verbatim from sources/6-01 (Name → יְיָ).
#rubric([And the blessing rises to its coronation — #emph[Al ken n'kaveh], Aleinu's second
  paragraph, whose last line is already the first of the ten verses of sovereignty:])
#al-ken-nkaveh-he()
#al-ken-nkaveh-en()
#rubric([Nine more verses of sovereignty are chanted — from the Torah, from the Psalms, and from the
  prophets — sealed by the Sh'ma: that the whole earth will come to know one Sovereign.])
#stanza("V’ne’emar: Lo hibit aven b’Ya’akov, v’lo ra’a amal b’Yisra’el; Adonai Elohav imo, ut’ru’at melech bo. V’ne’emar: Vay’hi viShurun melech, b’hitasef rashei am, yachad shivtei Yisra’el.",
  "וְנֶאֱמַר לֹא הִבִּיט אָֽוֶן בְּיַעֲקֹב וְלֹא רָאָה עָמָל בְּיִשְׂרָאֵל יְיָ אֱלֹהָיו עִמּוֹ וּתְרוּעַת מֶֽלֶךְ בּוֹ: וְנֶאֱמַר וַיְהִי בִישֻׁרוּן מֶֽלֶךְ בְּהִתְאַסֵּף רָֽאשֵׁי עָם יַֽחַד שִׁבְטֵי יִשְׂרָאֵל:")
#engn("And it is said: 'No harm is beheld in Jacob, no trouble seen in Israel; the Eternal their God is with them, the acclaim of a Sovereign among them.' And it is said: 'And in Jeshurun there was a Sovereign, when the heads of the people gathered — the tribes of Israel as one.'",
  [Psalm 47 is sung seven times before the blasts in the received practice — seven for the seven heavens the kabbalists counted between the sound and the throne. Most communities, including this one, sing it fewer.])
#stanza("Uvdivrei kodsh’cha katuv lemor: Ki la’Adonai ham’lucha, umoshel bagoyim. V’ne’emar: Adonai malach, ge’ut lavesh; lavesh Adonai oz hit’azar; af tikon tevel bal timot. V’ne’emar: S’u sh’arim rasheichem, v’hinas’u pitchei olam, v’yavo melech hakavod. Mi zeh melech hakavod? Adonai izuz v’gibor, Adonai gibor milchama. S’u sh’arim rasheichem, us’u pitchei olam, v’yavo melech hakavod. Mi hu zeh melech hakavod? Adonai tz’va’ot hu melech hakavod, sela.",
  "וּבְדִבְרֵי קָדְשְׁךָ כָּתוּב לֵאמֹר: כִּי לַיְיָ הַמְּלוּכָה וּמֹשֵׁל בַּגּוֹיִם: וְנֶאֱמַר יְיָ מָלָךְ גֵּאוּת לָבֵשׁ לָבֵשׁ יְיָ עֹז הִתְאַזָּר אַף תִּכּוֹן תֵּבֵל בַּל תִּמּוֹט: וְנֶאֱמַר שְׂאוּ שְׁעָרִים רָאשֵׁיכֶם וְהִנָּשְׂאוּ פִּתְחֵי עוֹלָם וְיָבוֹא מֶֽלֶךְ הַכָּבוֹד: מִי זֶה מֶֽלֶךְ הַכָּבוֹד יְיָ עִזּוּז וְגִבּוֹר יְיָ גִּבּוֹר מִלְחָמָה: שְׂאוּ שְׁעָרִים רָאשֵׁיכֶם וּשְׂאוּ פִּתְחֵי עוֹלָם וְיָבֹא מֶֽלֶךְ הַכָּבוֹד: מִי הוּא זֶה מֶֽלֶךְ הַכָּבוֹד יְיָ צְבָאוֹת הוּא מֶֽלֶךְ הַכָּבוֹד סֶֽלָה:")
#engn("And in Your sacred words it is written: 'For sovereignty is the Eternal's; God rules the nations.' And it is said: 'The Eternal reigns, robed in majesty; robed is the Eternal, girded in strength; the world stands firm, it cannot be shaken.' And it is said: 'Lift up your heads, O gates; rise up, ancient doors, that the Sovereign of glory may enter. Who is this Sovereign of glory? The Eternal, mighty and valiant, the Eternal, valiant in battle. Lift up your heads, O gates; lift them, ancient doors, that the Sovereign of glory may enter. Who is this Sovereign of glory? Source of all being — that One is the Sovereign of glory. Selah.'",
  [The blasts are set aside on Shabbat — not because sounding a shofar is forbidden work, but out of the rabbinic fence around carrying it (Rosh Hashanah 29b). In three years out of four Rosh Hashanah does not fall on Shabbat and nothing changes.])
#stanza("V’al y’dei avadecha han’vi’im katuv lemor: Ko amar Adonai melech Yisra’el v’go’alo Adonai tz’va’ot: ani rishon va’ani acharon, umibal’adai ein Elohim. V’ne’emar: V’alu moshi’im b’har Tzion lishpot et har Esav, v’hayta la’Adonai ham’lucha. V’ne’emar: V’haya Adonai l’melech al kol ha’aretz; bayom hahu yihyeh Adonai echad ushmo echad.",
  "וְעַל יְדֵי עֲבָדֶֽיךָ הַנְּבִיאִים כָּתוּב לֵאמֹר: כֹּה אָמַר יְיָ מֶֽלֶךְ יִשְׂרָאֵל וְגֹאֲלוֹ יְיָ צְבָאוֹת אֲנִי רִאשׁוֹן וַאֲנִי אַחֲרוֹן וּמִבַּלְעָדַי אֵין אֱלֹהִים: וְנֶאֱמַר וְעָלוּ מוֹשִׁיעִים בְּהַר צִיּוֹן לִשְׁפֹּט אֶת הַר עֵשָׂו וְהָיְתָה לַיְיָ הַמְּלוּכָה: וְנֶאֱמַר וְהָיָה יְיָ לְמֶֽלֶךְ עַל כָּל הָאָֽרֶץ בַּיּוֹם הַהוּא יִהְיֶה יְיָ אֶחָד וּשְׁמוֹ אֶחָד:")
#eng("And by the hand of Your servants the prophets it is written: 'Thus says the Eternal, Sovereign of Israel and its Redeemer, Source of all being: I am first and I am last, and apart from Me there is no god.' And it is said: 'Deliverers will go up on Mount Zion to judge the mount of Esau, and sovereignty will be the Eternal's.' And it is said: 'And the Eternal will be Sovereign over all the earth; on that day the Eternal will be one, and God's Name one.'")
#stanza("Uvtorat’cha katuv lemor: Sh’ma Yisra’el, Adonai Eloheinu, Adonai echad.",
  "וּבְתוֹרָתְךָ כָּתוּב לֵאמֹר: שְׁמַע יִשְׂרָאֵל יְיָ אֱלֹהֵֽינוּ יְיָ אֶחָד:")
#eng("And in Your Torah it is written: 'Listen, Israel: the Eternal is our God, the Eternal is One.'")
#rubric([And it closes with the day's great plea — #emph[m'loch al kol ha'olam], reign over all the
  world:])
#stanza("Eloheinu ve’lohei imoteinu va’avoteinu, m’loch al kol ha’olam kulo bichvodecha, v’hinasei al kol ha’aretz bikarecha, v’hofa bahadar g’on uzecha al kol yosh’vei tevel artzecha. V’yeda kol pa’ul ki ata f’alto, v’yavin kol y’tzur ki ata y’tzarto, v’yomar kol asher n’shama v’apo: Adonai Elohei Yisra’el melech, umalchuto bakol mashala.",
  "אֱלֹהֵֽינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵֽינוּ. מְלוֹךְ עַל כָּל הָעוֹלָם כֻּלּוֹ בִּכְבוֹדֶֽךָ וְהִנָּשֵׂא עַל כָּל הָאָֽרֶץ בִּיקָרֶֽךָ וְהוֹפַע בַּהֲדַר גְּאוֹן עֻזֶּֽךָ עַל כָּל יוֹשְׁבֵי תֵבֵל אַרְצֶֽךָ. וְיֵדַע כָּל פָּעוּל כִּי אַתָּה פְעַלְתּוֹ וְיָבִין כָּל יְצוּר כִּי אַתָּה יְצַרְתּוֹ וְיֹאמַר כֹּל אֲשֶׁר נְשָׁמָה בְאַפּוֹ יְיָ אֱלֹהֵי יִשְׂרָאֵל מֶֽלֶךְ וּמַלְכוּתוֹ בַּכֹּל מָשָֽׁלָה:")
#eng("Our God and God of our ancestors: reign over all the world in Your glory; be lifted up over all the earth in Your splendor; shine out in the majesty of Your strength over all who dwell on the earth You made — and let every made thing know that You made it, and every creature understand that You formed it, and all that breathes say: the Eternal, God of Israel, is Sovereign, whose reign governs all.")
#stanza("(Eloheinu ve’lohei imoteinu va’avoteinu, r’tzeh vimnuchateinu.) Kad’sheinu b’mitzvotecha, v’ten chelkeinu b’toratecha, sab’einu mituvecha, v’samcheinu bishu’atecha. (V’hanchileinu Adonai Eloheinu b’ahava uvratzon Shabbat kodshecha, v’yanuchu vo Yisra’el m’kad’shei sh’mecha.) V’taher libeinu l’ovd’cha be’emet, ki ata Elohim emet, ud’varcha emet v’kayam la’ad.",
  "(אֱלֹהֵֽינוּ וֵאלֹהֵי אִמּוֹתֵינוּ וַאֲבוֹתֵֽינוּ רְצֵה בִמְנוּחָתֵֽנוּ) קַדְּשֵֽׁנוּ בְּמִצְוֹתֶֽיךָ וְתֵן חֶלְקֵֽנוּ בְּתוֹרָתֶֽךָ שַׂבְּעֵֽנוּ מִטּוּבֶֽךָ וְשַׂמְּחֵֽנוּ בִּישׁוּעָתֶֽךָ: (וְהַנְחִילֵֽנוּ יְיָ אֱלֹהֵֽינוּ בְּאַהֲבָה וּבְרָצוֹן שַׁבַּת קָדְשֶֽׁךָ וְיָנֽוּחוּ בוֹ יִשְׂרָאֵל מְקַדְּשֵׁי שְׁמֶֽךָ) וְטַהֵר לִבֵּֽנוּ לְעָבְדְּךָ בֶּאֱמֶת כִּי אַתָּה אֱלֹהִים אֱמֶת וּדְבָרְךָ אֱמֶת וְקַיָּם לָעַד.")
#eng("(Our God and God of our ancestors, take pleasure in our rest.) Make us holy through Your mitzvot and give us our portion in Your Torah; fill us with Your goodness and gladden us with Your saving help. (In love and favor, grant us Your holy Shabbat as our inheritance, and let Israel, who make Your Name holy, rest on it.) And make our hearts pure to serve You in truth — for You are the God of truth, and Your word is truth, enduring forever.")

  ]
}

// ---- RH-1CD-3 · THE BLESSINGS OVER THE SHOFAR (RH-COVERAGE-002, CRIT) ----
// The blessings over the shofar printed NOWHERE in this machzor: the blasts were
// cued with nothing said over them. This is the birkat hamitzvah of the day's
// central mitzvah, and the daytime Shehecheyanu of Rosh Hashanah rides on it
// (Shulchan Arukh OC 585:2; Metsudah, Sounding of the Shofar 25–26, verified
// word-for-word — and Metsudah's §27 is this book's own blast pattern, "Tekiah ·
// Shevarim–Teruah · Tekiah").
//
// INLINE at the end of Malchuyot rather than as its own unit, and that is a
// STRUCTURAL requirement, not a preference: Malchuyot is spread:"scene", and
// CHECK-E asserts that the unit immediately following it opens on the very next
// page — "the turn must fall AT the blast." A separate unit here would still pass
// that check while destroying what it tests, because the leaf-turn would land on
// the blessings instead of the shofar. Inline, the reader blesses, answers Amen,
// turns the leaf, and the shofar sounds. (RH-COVERAGE-002 reserved unit-vs-inline
// to Daniel; this is the reading that keeps the scene honest.)
//
// Nothing here is newly composed. The b'rachah frame is byte-identical to
// candles-rh.typ (no comma after יְיָ); the Shehecheyanu line is byte-identical to
// its three existing copies (comma after יְיָ). The two frames therefore punctuate
// differently on one page — deliberately: each matches its own family, and
// "harmonizing" either one would put it at odds with every other printing of
// itself. לִשְׁמֹעַ is byte-identical to shma-blessings-shacharit.typ; קוֹל שׁוֹפָר to
// this file's own Shofarot verses. English follows RH-1B-16 ("Source of the
// universe") and RH-1B-18 (present-tense v'tzivanu), and the Shehecheyanu English
// is byte-identical to the copies in concluding-rh.typ and kiddush-maariv-rh.typ.

// R-0803-227 (2026-08-12): the shofar-blessing pair (blessing over the shofar +
// Shehecheyanu, with their translations) moved to print as the calls page's own
// preamble (see shofar-calls()'s `preamble` param, above) — the merged title+
// Malchuyot page (R-0803-226) leaves this text no room of its own upstream
// without stranding an orphaned line or two on an otherwise-blank page; the
// calls page has exactly the generous whitespace to carry it instead. Text
// UNCHANGED, byte-identical; only its position in the page flow moves.
// R-0803-203 (2026-08-11): the calls print — WAVE-SH (see the note above Malchuyot).
#shofar-blessings-page(standalone: false, [
#sealn("Baruch ata Adonai, melech al kol ha’aretz, m’kadesh (haShabbat v’)Yisra’el v’Yom haZikaron.",
  "בָּרוּךְ אַתָּה יְיָ, מֶלֶךְ עַל כָּל הָאָרֶץ, מְקַדֵּשׁ (הַשַּׁבָּת וְ)יִשְׂרָאֵל וְיוֹם הַזִּכָּרוֹן.",
  label: "the blessing of the day")
#eng(translates: 3, "Blessed are You, Eternal One, greater than all the earth, who makes holy (Shabbat and) Israel and the Day of Remembrance.")
#stanza("Baruch ata Adonai Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’tzivanu lishmo’a kol shofar.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְצִוָּנוּ לִשְׁמֹעַ קוֹל שׁוֹפָר.",
  label: "the blessing over the shofar")
#eng(translates: 4, "Blessed are You, Eternal our God, Source of the universe, who calls us toward holiness as we hear the voice of the shofar.")
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, shehecheyanu v’kiy’manu v’higi’anu lazman hazeh.",
  "בָּרוּךְ אַתָּה יְיָ, אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, שֶׁהֶחֱיָנוּ וְקִיְּמָנוּ וְהִגִּיעָנוּ לַזְּמַן הַזֶּה.",
  label: "Shehecheyanu")
#engn(translates: 5, "Blessed are You, Eternal our God, Source of the universe, who has kept us alive, sustained us, and brought us to this moment.",
  [The blessing does not say #emph[to sound] the shofar — it says #emph[lishmo’a kol shofar], "to hear
  the voice of the shofar." The mitzvah of the day belongs to the listener, not the player: one person
  blows, and the whole room, by hearing and answering #emph[Amen], has done the thing the day asks.
  Then #emph[Shehecheyanu] — the year's first daytime blessing for having arrived at all.])
])
#shofar-calls(station: "Malchuyot", ordinal: "First Sounding")

// The refrain after the Malchuyot blasts — Hayom Harat Olam + Areshet (malchuyoteinu).
// One of three; the body repeats verbatim after each set, only the Areshet seal-word
// changes (…malchuyoteinu / …zichronoteinu / …shofroteinu). Areshet seals Sefaria-verified
// vs Machzor RH Ashkenaz, Musaf (Metsudah) 2026-07-12; body copied verbatim across the three.
#startprayer("Hayom Harat Olam", "הַיּוֹם הֲרַת עוֹלָם", sec: "The Shofar Service", unit: "Hayom Harat Olam · Malchuyot", id: "shofar.hayom-harat-olam@malchuyot")
// R-0803-203 (2026-08-11): rubric trimmed — the call-rows now print at the seam
// on the facing leaf, so the pattern no longer reads twice.

#hho-stanza()
#engn(translates: 1, HHO-EN,
  [_Hayom harat olam_ — "today the world is born" — is the refrain the room waits for after each
  shofar-blast. The old image asks whether we stand before God as children or as servants, and
  answers: either way, look at us with mercy. (_K'rachem av_, "as a father," we read as the
  tenderness itself, not the gender.)])
#areshet-stanza("malchuyoteinu", "מַלְכֻיּוֹתֵינוּ")
#engn(translates: 2, "Let the word of our lips be sweet before You — high and lifted-up God, who understands and listens, watches and hears the sound of our shofar — and receive, in mercy and favor, our order of sovereignty-verses.",
  [_Tekiah_ — one long, unbroken call. _Shevarim_ — three broken ones. _Teruah_ — nine quick sobs. The Talmud heard weeping in the broken sounds and could not decide whether the cry gasps or wails (Rosh Hashanah 33b–34a) — so we sound both, and wrap them on either side in the whole, unbroken note: the breaking is held, at both ends, by something whole.])

// =========================== ZICHRONOT ===========================
#startprayer("Zichronot", "זִכְרוֹנוֹת", sec: "The Shofar Service", id: "shofar.zichronot@rh-shacharit", newpage: true)
// fable-panel reviewed 2026-07-11 — English voice clean; dropped clause restored (yitzrei ma'al'lei ish). Hebrew verbatim from sources/6-02 (Name → יְיָ).
// Q5-caesura -- WAVE-FINAL swap to Candidate B's seam (eyeball check found A's own
// seam end-loaded -- see WAVE-NOTES.md): the caesura instead marks the turn Metsudah
// itself treats as a break, from the cosmic "You remember the making of the world" to
// the day-of-judgment verses that follow. No words touched: one #stanza() call split
// into two, the book's own drawn ornament (seasonstar(), book.typ) marking the seam.
// The tail uses stanza-flow(), a breakable clone of stanza() (see the note above this
// constant in wave_shofar.py) -- the earlier split leaves it too long to strand as one
// atomic block without reintroducing the near-blank the swap was chasing away.
#let stanza-flow(tr, he)={
  feed-mark((type:"stanza", tr:tr, he:he, label:none, gold:false, sung:false))
  block(breakable:true, {
    grid(columns:(1fr,1.05fr), column-gutter:18pt, align:(left+top,right+top),
      [#set par(leading:if LPMODE {LPLEAD-EN} else {0.8em}); #text(size:if LPMODE {TRSIZE} else {11pt}, fill:if LPMODE {TRINK} else {rgb("#4a4a52")})[#tr]],
      hb(he))
  })
  v(3pt)
}
// R-0803-509 (Daniel, 2026-08-21) -- THE INTERLEAVE. Each English group now prints
// directly under the Hebrew it translates, the form Malchuyot already ships, so all
// three shofar sections read one way. The single #eng() that covered both stanzas is
// SPLIT at its own matching seam -- the caesura the ornament below already marks --
// and one weak page break sends the second pair to its own page, which is what takes
// the pair from 1547 stranded characters to zero. No word is rewritten: the split is
// proven by reconstruction (tmp/mk-exec/close/shofar_split.py). The seam falls
// mid-sentence, so the first group closes with a period and the second opens with a
// capital -- exactly two characters, derived from the seam, named in the return.
#stanza("Ata zocher ma’aseh olam, ufoked kol y’tzurei kedem. L’fanecha niglu kol ta’alumot vahamon nistarot shemibb’reshit. Ki ein shich’cha lifnei chise ch’vodecha, v’ein nistar mineged einecha. Ata zocher et kol hamif’al, v’gam kol hay’tzur lo nichchad mimeka. Hakol galui v’yadua l’fanecha, Adonai Eloheinu, tzofeh umabit ad sof kol hadorot. Ki tavi chok zikaron l’hipaked kol ruach vanafesh, l’hizacher ma’asim rabim vahamon b’riyot l’ein tachlit. Mereshit kazot hoda’ta, umil’fanim otah gilita.",
  "אַתָּה זוֹכֵר מַעֲשֵׂה עוֹלָם וּפוֹקֵד כָּל־יְצֽוּרֵי קֶֽדֶם. לְפָנֶֽיךָ נִגְלוּ כָּל־תַּעֲלוּמוֹת וַהֲמוֹן נִסְתָּרוֹת שֶׁמִּבְּרֵאשִׁית. כִּי אֵין שִׁכְחָה לִפְנֵי כִסֵּא כְבוֹדֶֽךָ. וְאֵין נִסְתָּר מִנֶּֽגֶד עֵינֶֽיךָ: אַתָּה זוֹכֵר אֶת כָּל הַמִּפְעָל. וְגַם כָּל־הַיְצוּר לֹא נִכְחַד מִמֶּֽךָּ. הַכֹּל גָּלוּי וְיָדֽוּעַ לְפָנֶֽיךָ יְיָ אֱלֹהֵֽינוּ. צוֹפֶה וּמַבִּיט עַד סוֹף כָּל הַדּוֹרוֹת. כִּי תָבִיא חֹק זִכָּרוֹן לְהִפָּקֵד כָּל רֽוּחַ וָנָֽפֶשׁ. לְהִזָּכֵר מַעֲשִׂים רַבִּים וַהֲמוֹן בְּרִיּוֹת לְאֵין תַּכְלִית. מֵרֵאשִׁית כָּזֹאת הוֹדָֽעְתָּ. וּמִלְּפָנִים אוֹתָהּ גִּלִּֽיתָ.")
#eng(translates: 1, "You remember the making of the world and call to account all that was formed of old. Before You every hidden thing is revealed, the multitude of secrets since the beginning — for there is no forgetting before Your throne of glory, and nothing is hidden from Your sight. You remember every deed, and no creature is concealed from You; all is revealed and known before You, Eternal our God, who watches and beholds to the very end of all generations. For You set a statute of remembrance, when every spirit and soul is called to account, when countless deeds and creatures beyond number are recalled. From the beginning You made this known, and long ago You revealed it.")
#align(center, text(fill:FAINT, size:if LPMODE {16pt} else {10pt}, tracking:4pt)[· · ·])
#v(7pt)
#pagebreak(weak: true)
#stanza-flow("Zeh hayom t’chilat ma’asecha, zikaron l’yom rishon, ki chok l’Yisra’el hu, mishpat lelohei Ya’akov. V’al ham’dinot bo ye’amer: ei zo lacherev v’ei zo lashalom, ei zo lara’av v’ei zo lasova. Uvriyot bo yipakedu l’hazkiram lachayim v’lamavet. Mi lo nifkad k’hayom hazeh, ki zecher kol hay’tzur l’fanecha ba: ma’aseh ish ufkudato, va’alilot mitz’adei gaver, machsh’vot adam v’tachbulotav v’yitzrei ma’al’lei ish. Ashrei ish shelo yishkachecha, uven adam yit’ametz bach, ki dor’shecha l’olam lo yikashelu, v’lo yikal’mu lanetzach kol hachosim bach. Ki zecher kol hama’asim l’fanecha ba, v’ata doresh ma’aseh chulam.",
  "זֶה הַיּוֹם תְּחִלַּת מַעֲשֶֽׂיךָ זִכָּרוֹן לְיוֹם רִאשׁוֹן. כִּי חֹק לְיִשְׂרָאֵל הוּא מִשְׁפָּט לֵאלֹהֵי יַעֲקֹב: וְעַל הַמְּדִינוֹת בּוֹ יֵאָמֵר אֵי זוֹ לַחֶֽרֶב. וְאֵי זוֹ לַשָּׁלוֹם. אֵי זוֹ לָרָעָב. וְאֵי זוֹ לַשּׂוֹבַע. וּבְרִיּוֹת בּוֹ יִפָּקֵֽדוּ. לְהַזְכִּירָם לַחַיִּים וְלַמָּֽוֶת: מִי לֹא נִפְקָד כְּהַיּוֹם הַזֶּֽה. כִּי זֵֽכֶר כָּל הַיְּצוּר לְפָנֶֽיךָ בָּא. מַעֲשֵׂה אִישׁ וּפְקֻדָּתוֹ. וַעֲלִילוֹת מִצְעֲדֵי גָֽבֶר. מַחְשְׁבוֹת אָדָם וְתַחְבּוּלוֹתָיו וְיִצְרֵי מַעַלְלֵי אִישׁ: אַשְׁרֵי אִישׁ שֶׁלֹּא יִשְׁכָּחֶֽךָּ. וּבֶן אָדָם יִתְאַמֶּץ בָּךְ. כִּי דוֹרְשֶֽׁיךָ לְעוֹלָם לֹא יִכָּשֵֽׁלוּ. וְלֹא יִכָּלְמוּ לָנֶֽצַח כָּל הַחוֹסִים בָּךְ: כִּי זֵֽכֶר כָּל הַמַּעֲשִׂים לְפָנֶֽיךָ בָּא וְאַתָּה דוֹרֵשׁ מַעֲשֵׂה כֻלָּם:")
#eng(translates: 2, "This is the day that begins Your work, a remembrance of the first day — a statute for Israel, a judgment of the God of Jacob. Concerning the nations, on this day it is told which is destined for the sword and which for peace, which for famine and which for plenty; and creatures are called to account upon it, remembered for life or for death. Who is not called to account as on this day? — for the memory of all that is formed comes before You: each person's deed and destiny, the acts and footsteps of every mortal, the thoughts of a human being, all their schemes, and the impulses behind their deeds. Happy the one who does not forget You, the child of earth who takes strength in You; for those who seek You will never stumble, and those who take refuge in You will never be shamed. For the memory of every deed comes before You, and You inquire into the doing of them all.")
// R-0803-225 preservation (see the Malchuyot station above for the full note).
// FROZEN AND DECLARED — R-0803-457(1) (Daniel, 2026-08-18). This block is DELIBERATELY
// DORMANT, and that is a ruling, not an open question. The text is preserved so it can
// never be lost; it does not print because this congregation does not say it; and NO
// English is drafted for it, by ruling — an unprinted block gets no translation work.
// Both halves are gated (check.sh, "shofar-full gate"): the flagged build must keep
// COMPILING, and the default build must keep printing NOTHING. Measured 2026-08-18:
// 281pp flagged vs 267pp default, +14. Do not re-open this as ambiguity, do not draft
// English for it, and do not delete it.
#context {
  let ed = ss-edition.get()
  if ed.at("shofar-full", default: false) [
#stanza("V’gam et Noach b’ahava zacharta, vatifk’dehu bidvar y’shu’a v’rachamim bahavi’acha et mei hamabul l’shachet kol basar mipnei ro’a ma’al’leihem. Al ken zichrono ba l’fanecha, Adonai Eloheinu, l’harbot zaro k’afrot tevel, v’tze’etza’av k’chol hayam. Kakatuv b’toratecha: Vayizkor Elohim et Noach v’et kol hachaya v’et kol hab’hema asher ito bateiva, vaya’aver Elohim ruach al ha’aretz vayashoku hamayim. V’ne’emar: Vayishma Elohim et na’akatam, vayizkor Elohim et brito et Avraham et Yitzchak v’et Ya’akov. V’ne’emar: V’zacharti et briti Ya’akov, v’af et briti Yitzchak, v’af et briti Avraham ezkor, v’ha’aretz ezkor.",
  "וְגַם אֶת נֹֽחַ בְּאַהֲבָה זָכַֽרְתָּ. וַתִּפְקְדֵֽהוּ בִּדְבַר יְשׁוּעָה וְרַחֲמִים בַּהֲבִיאֲךָ אֶת מֵי הַמַּבּוּל לְשַׁחֵת כָּל בָּשָׂר מִפְּנֵי רֹֽעַ מַעַלְלֵיהֶם. עַל כֵּן זִכְרוֹנוֹ בָּא לְפָנֶֽיךָ יְיָ אֱלֹהֵֽינוּ לְהַרְבּוֹת זַרְעוֹ כְּעַפְרוֹת תֵּבֵל. וְצֶאֱצָאָיו כְּחוֹל הַיָּם. כַּכָּתוּב בְּתוֹרָתֶֽךָ וַיִּזְכֹּר אֱלֹהִים אֶת נֹחַ וְאֵת כָּל הַחַיָּה וְאֶת כָּל הַבְּהֵמָה אֲשֶׁר אִתּוֹ בַּתֵּבָה וַיַּעֲבֵר אֱלֹהִים רֽוּחַ עַל הָאָרֶץ וַיָּשֹֽׁכּוּ הַמָּֽיִם: וְנֶאֱמַר וַיִּשְׁמַע אֱלֹהִים אֶת נַאֲקָתָם וַיִּזְכֹּר אֱלֹהִים אֶת בְּרִיתוֹ אֶת אַבְרָהָם אֶת יִצְחָק וְאֶת יַעֲקֹב: וְנֶאֱמַר וְזָכַרְתִּי אֶת בְּרִיתִי יַעֲקוֹב וְאַף אֶת־בְּרִיתִי יִצְחָק וְאַף אֶת בְּרִיתִי אַבְרָהָם אֶזְכֹּר וְהָאָרֶץ אֶזְכֹּר:")
#eng("Noah, too, You remembered in love, and visited him with a word of rescue and mercy when You brought the waters of the flood to destroy all flesh for the evil of their deeds. So his memory came before You, Eternal our God, to make his seed as numerous as the dust of the earth, his descendants as the sand of the sea. As it is written in Your Torah: 'And God remembered Noah, and every living thing and every animal that was with him in the ark; and God passed a wind over the earth, and the waters subsided.' And it is said: 'And God heard their groaning, and God remembered the covenant with Abraham, with Isaac, and with Jacob.' And it is said: 'And I will remember My covenant with Jacob, and also My covenant with Isaac, and also My covenant with Abraham I will remember — and the land I will remember.'")
#stanza("Uvdivrei kodsh’cha katuv lemor: Zecher asa l’nifl’otav, chanun v’rachum Adonai. V’ne’emar: Teref natan lire’av, yizkor l’olam brito. V’ne’emar: Vayizkor lahem brito, vayinachem k’rov chasadav. V’al y’dei avadecha han’vi’im katuv lemor: Haloch v’karata v’oznei Y’rushalayim lemor, ko amar Adonai: zacharti lach chesed n’urayich, ahavat k’lulotayich, lechtech acharai bamidbar b’eretz lo z’ru’a. V’ne’emar: V’zacharti ani et briti otach bimei n’urayich, vahakimoti lach b’rit olam. V’ne’emar: HaVen yakir li Efrayim, im yeled sha’ashu’im, ki midei dab’ri bo zachor ezk’renu od, al ken hamu me’ai lo, rachem arachamenu, n’um Adonai.",
  "וּבְדִבְרֵי קָדְשְׁךָ כָּתוּב לֵאמֹר: זֵֽכֶר עָשָׂה לְנִפְלְאֹתָיו חַנּוּן וְרַחוּם יְיָ: וְנֶאֱמַר טֶֽרֶף נָתַן לִירֵאָיו יִזְכֹּר לְעוֹלָם בְּרִיתוֹ: וְנֶאֱמַר וַיִּזְכֹּר לָהֶם בְּרִיתוֹ וַיִּנָּחֵם כְּרֹב חֲסָדָיו: וְעַל יְדֵי עֲבָדֶֽיךָ הַנְּבִיאִים כָּתוּב לֵאמֹר: הָלֹךְ וְקָרָֽאתָ בְאָזְנֵי יְרוּשָׁלַֽםִ לֵאמֹר כֹּה אָמַר יְיָ זָכַֽרְתִּי לָךְ חֶֽסֶד נְעוּרַֽיִךְ אַהֲבַת כְּלוּלֹתָֽיִךְ לֶכְתֵּךְ אַחֲרַי בַּמִּדְבָּר בְּאֶֽרֶץ לֹא זְרוּעָה: וְנֶאֱמַר וְזָכַרְתִּי אֲנִי אֶת בְּרִיתִי אוֹתָךְ בִּימֵי נְעוּרָֽיִךְ וַהֲקִימוֹתִי לָךְ בְּרִית עוֹלָם: וְנֶאֱמַר הֲבֵן יַקִּיר לִי אֶפְרַֽיִם אִם יֶֽלֶד שַׁעֲשׁוּעִים כִּי מִדֵּי דַבְּרִי בּוֹ זָכֹר אֶזְכְּרֶֽנּוּ עוֹד עַל כֵּן הָמוּ מֵעַי לוֹ רַחֵם אֲרַחֲמֶֽנּוּ נְאֻם יְיָ:")
#eng("And in Your sacred words it is written: 'God made a memorial for wonders; gracious and merciful is the Eternal.' And it is said: 'God gave sustenance to those in awe, remembering the covenant forever.' And it is said: 'And God remembered the covenant with them, relenting in the abundance of God's love.' And by the hand of Your servants the prophets it is written: 'Go and call out in the ears of Yerushalayim: Thus says the Eternal — I remember the devotion of your youth, the love of your bridal days, how you followed Me through the wilderness, through a land not sown.' And it is said: 'And I Myself will remember My covenant with you in the days of your youth, and I will establish for you an everlasting covenant.' And it is said: 'Is Ephraim My dear son, the darling of My delight? — for whenever I speak of him I remember him still; therefore My heart yearns for him, I will surely have mercy on him, says the Eternal.'")
#rubric([And the blessing closes with a plea to remember the binding of Isaac (see the Torah
  reading, Day 2) — that the compassion Abraham held back be turned toward us:])
#stanza("Eloheinu ve’lohei imoteinu va’avoteinu, zochreinu b’zikaron tov l’fanecha, ufokdeinu bifkudat y’shu’a v’rachamim mishmei sh’mei kedem. Uzchor lanu, Adonai Eloheinu, et habrit v’et hachesed v’et hash’vu’a asher nishbata l’Avraham avinu b’har haMoriya. V’tera’eh l’fanecha akeda she’akad Avraham avinu et Yitzchak b’no al gabei hamizbei’ach, v’chavash rachamav la’asot r’tzon’cha b’levav shalem. Ken yichb’shu rachamecha et ka’as’cha me’aleinu, uvtuvcha hagadol yashuv charon ap’cha me’am’cha ume’ircha ume’artz’cha uminachalatecha. V’kayem lanu, Adonai Eloheinu, et hadavar shehivtachtanu b’toratecha al y’dei Moshe avdecha mipi ch’vodecha ka’amur: V’zacharti lahem b’rit rishonim asher hotzeti otam me’eretz Mitzrayim l’einei hagoyim lihyot lahem lelohim, ani Adonai. Ki zocher kol hanishkachot ata hu me’olam, v’ein shich’cha lifnei chise ch’vodecha. Va’akedat Yitzchak l’zaro (shel Ya’akov) hayom b’rachamim tizkor.",
  "אֱלֹהֵֽינוּ וֵאלֹהֵי אִמּוֹתֵֽינוּ וַאֲבוֹתֵֽינוּ זָכְרֵֽנוּ בְּזִכָּרוֹן טוֹב לְפָנֶֽיךָ וּפָקְדֵֽנוּ בִּפְקֻדַּת יְשׁוּעָה וְרַחֲמִים מִשְּׁמֵי שְׁמֵי קֶֽדֶם וּזְכָר לָֽנוּ יְיָ אֱלֹהֵֽינוּ אֶת הַבְּרִית וְאֶת הַחֶֽסֶד וְאֶת־הַשְּׁבוּעָה אֲשֶׁר נִשְׁבַּֽעְתָּ לְאַבְרָהָם אָבִֽינוּ בְּהַר הַמּוֹרִיָּה וְתֵרָאֶה לְפָנֶֽיךָ עֲקֵדָה שֶׁעָקַד אַבְרָהָם אָבִֽינוּ אֶת יִצְחָק בְּנוֹ עַל גַּבֵּי הַמִּזְבֵּֽחַ וְכָבַשׁ רַחֲמָיו לַעֲשׂוֹת רְצוֹנְךָ בְּלֵבָב שָׁלֵם כֵּן יִכְבְּשׁוּ רַחֲמֶֽיךָ אֶת כַּעַסְךָ מֵעָלֵֽינוּ וּבְטוּבְךָ הַגָּדוֹל יָשׁוּב חֲרוֹן אַפְּךָ מֵעַמְּךָ וּמֵעִירְךָ וּמֵאַרְצְךָ וּמִנַּחֲלָתֶֽךָ. וְקַיֶּם לָֽנוּ יְיָ אֱלֹהֵֽינוּ אֶת הַדָּבָר שֶׁהִבְטַחְתָּֽנוּ בְּתוֹרָתֶֽךָ עַל יְדֵי מֹשֶׁה עַבְדֶּךָ מִפִּי כְבוֹדֶֽךָ כָּאָמוּר: וְזָכַרְתִּי לָהֶם בְּרִית רִאשֹׁנִים אֲשֶׁר הוֹצֵֽאתִי אוֹתָם מֵאֶֽרֶץ מִצְרַֽיִם לְעֵינֵי הַגּוֹיִם לִהְיוֹת לָהֶם לֵאלֹהִים אֲנִי יְיָ: כִּי זוֹכֵר כָּל הַנִּשְׁכָּחוֹת אַתָּה הוּא מֵעוֹלָם וְאֵין שִׁכְחָה לִפְנֵי כִסֵּא כְבוֹדֶֽךָ. וַעֲקֵדַת יִצְחָק לְזַרְעוֹ (שֶׁל יַעֲקֹב) הַיּוֹם בְּרַחֲמִים תִּזְכּוֹר:")
#eng("Our God and God of our ancestors: remember us with a good remembrance before You, and visit us with rescue and mercy from the ancient heavens. Remember for us, Eternal our God, the covenant and the love and the oath You swore to Abraham our father at Mount Moriah. Let there appear before You the binding — how Abraham our father bound Isaac his son upon the altar and suppressed his own compassion to do Your will with a whole heart. So may Your compassion suppress Your anger toward us, and in Your great goodness may Your fierce wrath turn back from Your people, Your city, Your land, and Your heritage. Fulfill for us, Eternal our God, the word You promised us in Your Torah through Moses Your servant, from the mouth of Your glory, as it is said: 'And I will remember for them the covenant of the first ones, whom I brought out of the land of Egypt before the eyes of the nations, to be their God — I am the Eternal.' For You are the One who remembers all that is forgotten, from of old; there is no forgetting before Your throne of glory. And the binding of Isaac — for the sake of his descendants (the line of Jacob) — on this day may You remember in mercy.")

  ]
}
#chatimah("Baruch ata Adonai, zocher habrit.",
  "בָּרוּךְ אַתָּה יְיָ, זוֹכֵר הַבְּרִית.")
#eng(translates: 3, "Blessed are You, Eternal One, who remembers the covenant.")
// R-0803-203 (2026-08-11): the calls print — WAVE-SH (see the note above Malchuyot).
#shofar-calls(station: "Zichronot", ordinal: "Second Sounding")

// The refrain after the Zichronot blasts — Hayom Harat Olam + Areshet (zichronoteinu).
// Body verbatim as after Malchuyot; only the Areshet seal changes to …זִכְרוֹנוֹתֵינוּ (Sefaria-verified).
#startprayer("Hayom Harat Olam", "הַיּוֹם הֲרַת עוֹלָם", sec: "The Shofar Service", unit: "Hayom Harat Olam · Zichronot", id: "shofar.hayom-harat-olam@zichronot")
// R-0803-203 (2026-08-11): rubric trimmed — the call-rows print at the seam.

#hho-stanza()
#engn(translates: 1, HHO-EN,
  [_Harat olam_ is a participle, not an event: the root _h-r-h_ is to conceive, to be
  pregnant — giving birth is a different verb altogether. The phrase comes from Jeremiah
  20:17, where the prophet wishes his mother had been his grave and her womb _harat olam_,
  carrying him forever and never delivering: a curse about a gestation that cannot end. The
  liturgy keeps the words and asks them for generativity instead. Read strictly, the line
  rendered here “Today, the world is born” says the world is _conceived_ — still being
  carried, not yet finished.])
#areshet-stanza("zichronoteinu", "זִכְרוֹנוֹתֵינוּ")
#engn(translates: 2, "Let the word of our lips be sweet before You — high and lifted-up God, who understands and listens, watches and hears the sound of our shofar — and receive, in mercy and favor, our order of remembrance-verses.",
  [_Areshet s’fateinu_ — “the utterance of our lips” — turns on a rare word borrowed from
  Psalm 21:3, where it names a request God did not deny. The piyyut asks the same treatment
  for a sound that has no words in it at all: the blast has just ended, and the poem asks
  that it be received as though it had been speech.])

// =========================== SHOFAROT ===========================
// R-0803-513(6) (Daniel, RN-18, 2026-08-24): SHOFAROT OPENS A FRESH PAGE. Its heading
// stood at the foot of one page with the prayer on the next -- his "huge category error."
#startprayer("Shofarot", "שׁוֹפָרוֹת", sec: "The Shofar Service", id: "shofar.shofarot@rh-shacharit", newpage: true)
// fable-panel reviewed 2026-07-11 — English voice clean; translit fixes applied; chatimah meteg restored to source (Daniel 2026-07-11). Hebrew verbatim from sources/6-03 (Name → יְיָ;
// the Adonai-Elohim form יֱהֹוִה in the Zechariah verse kept as source, do not normalize).
// R-0803-509 (Daniel, 2026-08-21) -- THE INTERLEAVE. One #stanza()/#eng() pair of 1079
// stranded characters becomes three, split at the citation formulas the text itself
// supplies: the theophany with its `Kakatuv` proof-text, then each `V'ne'emar` citation
// with its own English. NO forced break -- natural flow lands it clean. Not one
// character of Hebrew, transliteration or English changes: each of the three strings is
// cut at the formula and the pieces are asserted to rejoin byte-identical
// (tmp/mk-exec/close/shofar_split.py). The chatimah below is untouched.
#stanza("Ata nigleita ba’anan k’vodecha al am kodsh’cha l’daber imam. Min hashamayim hishmatam kolecha, v’nigleita aleihem b’arflei tohar. Gam (kol) ha’olam kulo chal mipanecha, uvriyot b’reshit char’du mimeka b’higalot’cha malkeinu al har Sinai l’lamed l’am’cha Torah umitzvot. Vatashmi’em et hod kolecha v’dibrot kodsh’cha milahavot esh. B’kolot uvrakim aleihem nigleita, uvkol shofar aleihem hofa’ta. Kakatuv b’toratecha: Vay’hi vayom hash’lishi bihyot haboker, vay’hi kolot uvrakim v’anan kaved al hahar, v’kol shofar chazak m’od, vayecherad kol ha’am asher bamachaneh.",
  "אַתָּה נִגְלֵֽיתָ בַּעֲנַן כְּבוֹדֶֽךָ עַל עַם קָדְשֶׁךָ לְדַבֵּר עִמָּם. מִן הַשָּׁמַֽיִם הִשְׁמַעְתָּם קוֹלֶֽךָ וְנִגְלֵֽיתָ עֲלֵיהֶם בְּעַרְפְלֵי טֹֽהַר. גַּם (כָּל) הָעוֹלָם כֻּלּוֹ חָל מִפָּנֶֽיךָ וּבְרִיּוֹת בְּרֵאשִׁית חָרְדוּ מִמֶּֽךָּ בְּהִגָּלוֹתְךָ מַלְכֵּֽנוּ עַל־הַר סִינַי לְלַמֵּד לְעַמְּךָ תּוֹרָה וּמִצְווֹת. וַתַּשְׁמִיעֵם אֶת הוֹד קוֹלֶֽךָ וְדִבְּרוֹת קָדְשְׁךָ מִלַּהֲבוֹת אֵשׁ. בְּקוֹלוֹת וּבְרָקִים עֲלֵיהֶם נִגְלֵֽיתָ וּבְקוֹל שׁוֹפָר עֲלֵיהֶם הוֹפָֽעְתָּ: כַּכָּתוּב בְּתוֹרָתֶֽךָ, וַיְהִי בַיּוֹם הַשְּׁלִישִׁי בִּהְיֹת הַבֹּֽקֶר וַיְהִי קֹלֹת וּבְרָקִים וְעָנָן כָּבֵד עַל הָהָר וְקֹל שֹׁפָר חָזָק מְאֹד וַיֶּחֱרַד כָּל הָעָם אֲשֶׁר בַּמַּחֲנֶה:")
#eng(translates: 1, "You revealed Yourself in the cloud of Your glory to Your holy people, to speak with them. From the heavens You made them hear Your voice, and revealed Yourself to them in clouds of purity. The whole world, too, trembled before You, and the creatures of the beginning shook in awe of You, when You were revealed to us on Mount Sinai — to teach Your people Torah and mitzvot. You made them hear the majesty of Your voice, Your holy words out of flames of fire. In thunder and lightning You were revealed to them, and in the sound of the shofar You shone forth upon them. As it is written in Your Torah: 'And on the third day, as morning broke, there was thunder and lightning and a heavy cloud on the mountain, and a very strong shofar-sound, and all the people in the camp trembled.'")
#stanza("V’ne’emar: Vay’hi kol hashofar holech v’chazek m’od, Moshe y’daber v’ha’Elohim ya’anenu v’kol.",
  "וְנֶאֱמַר וַיְהִי קוֹל הַשֹּׁפָר הוֹלֵךְ וְחָזֵק מְאֹד מֹשֶׁה יְדַבֵּר וְהָאֱלֹהִים יַעֲנֶֽנּוּ בְקוֹל:")
#eng(translates: 2, "And it is said: 'And the sound of the shofar grew steadily stronger; Moses spoke, and God answered him in a voice.'")
#stanza("V’ne’emar: V’chol ha’am ro’im et hakolot v’et halapidim v’et kol hashofar v’et hahar ashen, vayar ha’am vayanu’u vaya’amdu merachok.",
  "וְנֶאֱמַר וְכָל הָעָם רֹאִים אֶת הַקּוֹלֹת וְאֶת הַלַּפִּידִם וְאֵת קוֹל הַשֹּׁפָר וְאֶת הָהָר עָשֵׁן וַיַּרְא הָעָם וַיָּנֻֽעוּ וַיַּעַמְדוּ מֵרָחֹק:")
#eng(translates: 3, "And it is said: 'And all the people saw the thunder and the flames and the sound of the shofar and the mountain smoking; the people saw, and they trembled and stood at a distance.'")
// R-0803-225 preservation (see the Malchuyot station above for the full note).
// FROZEN AND DECLARED — R-0803-457(1) (Daniel, 2026-08-18). This block is DELIBERATELY
// DORMANT, and that is a ruling, not an open question. The text is preserved so it can
// never be lost; it does not print because this congregation does not say it; and NO
// English is drafted for it, by ruling — an unprinted block gets no translation work.
// Both halves are gated (check.sh, "shofar-full gate"): the flagged build must keep
// COMPILING, and the default build must keep printing NOTHING. Measured 2026-08-18:
// 281pp flagged vs 267pp default, +14. Do not re-open this as ambiguity, do not draft
// English for it, and do not delete it.
#context {
  let ed = ss-edition.get()
  if ed.at("shofar-full", default: false) [
#stanza("Uvdivrei kodsh’cha katuv lemor: Ala Elohim bitru’a, Adonai b’kol shofar. V’ne’emar: Bachatzotzrot v’kol shofar hari’u lifnei hamelech Adonai. V’ne’emar: Tik’u vachodesh shofar, bakeseh l’yom chageinu, ki chok l’Yisra’el hu, mishpat lelohei Ya’akov. V’ne’emar: Hal’luyah, hal’lu El b’kodsho, hal’luhu birki’a uzo. Hal’luhu vigvurotav, hal’luhu k’rov gudlo. Hal’luhu b’teka shofar, hal’luhu b’nevel v’chinor. Hal’luhu b’tof umachol, hal’luhu b’minim v’ugav. Hal’luhu b’tziltz’lei shama, hal’luhu b’tziltz’lei t’ru’a. Kol han’shama t’halel Yah, hal’luyah.",
  "וּבְדִבְרֵי קָדְשְׁךָ כָּתוּב לֵאמֹר: עָלָה אֱלֹהִים בִּתְרוּעָה יְיָ בְּקוֹל שׁוֹפָר: וְנֶאֱמַר בַּחֲצוֹצְרוֹת וְקוֹל שׁוֹפָר הָרִֽיעוּ לִפְנֵי הַמֶּֽלֶךְ יְיָ: וְנֶאֱמַר, תִּקְעוּ בַחֹֽדֶשׁ שׁוֹפָר בַּכֵּסֶה לְיוֹם חַגֵּֽנוּ: כִּי חֹק לְיִשְׂרָאֵל הוּא מִשְׁפָּט לֵאלֹהֵי יַעֲקֹב: וְנֶאֱמַר, הַלְלוּיָהּ הַלְלוּ אֵל בְּקָדְשׁוֹ הַלְלֽוּהוּ בִּרְקִֽיעַ עֻזּוֹ: הַלְלֽוּהוּ בִגְבוּרֹתָיו הַלְלֽוּהוּ כְּרֹב גֻּדְלוֹ: הַלְלֽוּהוּ בְּתֵֽקַע שׁוֹפָר הַלְלֽוּהוּ בְּנֵֽבֶל וְכִנּוֹר: הַלְלֽוּהוּ בְתֹף וּמָחוֹל הַלְלֽוּהוּ בְּמִנִּים וְעֻגָב: הַלְלֽוּהוּ בְצִלְצְלֵי שָֽׁמַע הַלְלֽוּהוּ בְּצִלְצְלֵי תְרוּעָה: כֹּל הַנְּשָׁמָה תְּהַלֵּל יָהּ הַלְלוּיָהּ:")
#eng("And in Your sacred words it is written: 'God has ascended amid the blast, the Eternal amid the sound of the shofar.' And it is said: 'With trumpets and the sound of the shofar, raise a shout before the Sovereign, the Eternal.' And it is said: 'Sound the shofar at the new moon, at the covering of the moon for our festival day, for it is a statute for Israel, a judgment of the God of Jacob.' And it is said: 'Halleluyah! Praise God in the holy place, praise God in the firmament of strength. Praise God for mighty acts, praise God for abundant greatness. Praise God with the blast of the shofar, praise God with harp and lyre. Praise God with drum and dance, praise God with strings and pipe. Praise God with resounding cymbals, praise God with clanging cymbals. Let all that breathes praise Yah — Halleluyah!'")
#stanza("V’al y’dei avadecha han’vi’im katuv lemor: Kol yosh’vei tevel v’shochnei aretz, kinso nes harim tiru, v’chitkoa shofar tishma’u. V’ne’emar: V’haya bayom hahu yitaka b’shofar gadol, uva’u ha’ov’dim b’eretz Ashur v’hanidachim b’eretz Mitzrayim, v’hishtachavu la’Adonai b’har hakodesh biYrushalayim. V’ne’emar: Va’Adonai aleihem yera’eh, v’yatza chabarak chitzo, va’Adonai Elohim bashofar yitka, v’halach b’sa’arot teiman. Adonai tz’va’ot yagen aleihem. Ken tagen al am’cha Yisra’el bishlomecha.",
  "וְעַל יְדֵי עֲבָדֶֽיךָ הַנְּבִיאִים כָּתוּב לֵאמֹר: כָּל יֹשְׁבֵי תֵבֵל וְשֹֽׁכְנֵי אָֽרֶץ כִּנְשֹׂא נֵס הָרִים תִּרְאוּ וְכִתְקֹֽעַ שׁוֹפָר תִּשְׁמָֽעוּ: וְנֶאֱמַר, וְהָיָה בַּיּוֹם הַהוּא יִתָּקַע בְּשׁוֹפָר גָּדוֹל וּבָֽאוּ הָאֹבְדִים בְּאֶֽרֶץ אַשּׁוּר וְהַנִּדָּחִים בְּאֶֽרֶץ מִצְרָֽיִם וְהִשְׁתַּחֲווּ לַיְיָ בְּהַר הַקֹּֽדֶשׁ בִּירוּשָׁלָֽםִ: וְנֶאֱמַר, וַיְיָ עֲלֵיהֶם יֵרָאֶה וְיָצָא כַבָּרָק חִצּוֹ וַאדֹנָי יֱהֹוִה בַּשּׁוֹפָר יִתְקָע וְהָלַךְ בְּסַעֲרוֹת תֵּימָן: יְיָ צְבָאוֹת יָגֵן עֲלֵיהֶם. כֵּן תָּגֵן עַל עַמְּךָ יִשְׂרָאֵל בִּשְׁלוֹמֶֽךָ:")
#eng("And by the hand of Your servants the prophets it is written: 'All you who dwell in the world, who inhabit the earth — when a banner is raised on the mountains, look; when the shofar sounds, listen.' And it is said: 'And on that day a great shofar will be sounded, and the lost in the land of Assyria and the scattered in the land of Egypt will come and bow to the Eternal on the holy mountain in Yerushalayim.' And it is said: 'And the Eternal will appear over them, and God's arrow will go forth like lightning; the Eternal God will sound the shofar and march in the storms of the south. Source of all being will shield them.' So shield Your people Israel in Your peace.")
#rubric([And the blessing rises to #emph[t'ka b'shofar gadol l'cheiruteinu] — sound the great
  shofar for our freedom, and gather us home:])
#stanza("Eloheinu ve’lohei imoteinu va’avoteinu, t’ka b’shofar gadol l’cheiruteinu, v’sa nes l’kabetz galuyoteinu, v’karev p’zureinu mibein hagoyim, unfutzoteinu kanes miyark’tei aretz. Vahavi’einu l’Tzion ir’cha b’rina, v’liYrushalayim beit mikdash’cha b’simchat olam. V’sham na’aseh l’fanecha et korb’not chovoteinu kimtzuva aleinu b’toratecha al y’dei Moshe avdecha mipi ch’vodecha ka’amur: Uvyom simchatchem uvmo’adeichem uvrashei chodsheichem, utkatem bachatzotz’rot al oloteichem v’al zivchei shalmeichem, v’hayu lachem l’zikaron lifnei Eloheichem, ani Adonai Eloheichem. Ki ata shomea kol shofar uma’azin t’ru’a, v’ein domeh lach.",
  "אֱלֹהֵֽינוּ וֵאלֹהֵי אִמּוֹתֵֽינוּ וַאֲבוֹתֵֽינוּ תְּקַע בְּשׁוֹפָר גָּדוֹל לְחֵרוּתֵֽנוּ וְשָׂא נֵס לְקַבֵּץ גָּלֻיּוֹתֵֽינוּ וְקָרֵב פְּזוּרֵֽינוּ מִבֵּין הַגּוֹיִם וּנְפוּצוֹתֵֽינוּ כַּנֵּס מִיַּרְכְּתֵי אָֽרֶץ וַהֲבִיאֵֽנוּ לְצִיּוֹן עִירְךָ בְּרִנָּה וְלִירוּשָׁלַֽםִ בֵּית מִקְדָּשְׁךָ בְּשִׂמְחַת עוֹלָם וְשָׁם נַעֲשֶׂה לְפָנֶֽיךָ אֶת קָרְבְּנוֹת חוֹבוֹתֵֽינוּ כִּמְצֻוָּה עָלֵֽינוּ בְתוֹרָתֶֽךָ עַל יְדֵי מֹשֶׁה עַבְדֶּךָ מִפִּי כְבוֹדֶֽךָ כָּאָמוּר: וּבְיוֹם שִׂמְחַתְכֶם וּבְמוֹעֲדֵיכֶם וּבְרָאשֵׁי חָדְשֵׁיכֶם וּתְקַעְתֶּם בַּחֲצֹצְרֹת עַל עֹלֹתֵיכֶם וְעַל זִבְחֵי שַׁלְמֵיכֶם וְהָיוּ לָכֶם לְזִכָּרוֹן לִפְנֵי אֱלֹהֵיכֶם אֲנִי יְיָ אֱלֹהֵיכֶם: כִּי אַתָּה שׁוֹמֵֽעַ קוֹל שׁוֹפָר וּמַאֲזִין תְּרוּעָה וְאֵין דּֽוֹמֶה לָּךְ:")
#eng("Our God and God of our ancestors: sound the great shofar for our freedom, raise a banner to gather our exiles, bring near our scattered ones from among the nations, and bring in our dispersed from the ends of the earth. Bring us to Zion, Your city, in song, and to Yerushalayim, the house of Your Sanctuary, in everlasting joy — there to offer before You the offerings we owe, as commanded in Your Torah through Moses Your servant, from the mouth of Your glory, as it is said: 'And on your day of gladness, on your festivals and new moons, you shall sound the trumpets over your offerings and over your peace-sacrifices, and they shall be for you a remembrance before your God — I am the Eternal your God.' For You hear the sound of the shofar and give ear to the shout, and there is none like You.")

  ]
}
#chatimah("Baruch ata Adonai, shomea kol teruat amo Yisra’el b’rachamim.",
  "בָּרוּךְ אַתָּה יְיָ, שׁוֹמֵֽעַ קוֹל תְּרוּעַת עַמּוֹ יִשְׂרָאֵל בְּרַחֲמִים.")
#engn(translates: 4, "Blessed are You, Eternal One, who hears the sound of the shofar-cry of Your people Israel, in mercy.",
  [Orientation, memory, and the call — the tradition says these are the three things the day is
  about, and sounds the shofar for each: that we are a piece of something much larger and not the
  purpose of it, that what we remember lays a claim on us, and that the shofar calls us toward a
  redeemed world even when we have trouble believing in one. The shofar is the one prayer with no
  words; we surround it with so many precisely because it needs none.])
// R-0803-203 (2026-08-11): the calls print — WAVE-SH; final: true sets the last
// row's TEKIAH GEDOLAH (this station only). Composed — for Daniel's review.
#shofar-calls(final: true, station: "Shofarot", ordinal: "Third Sounding")

// The refrain after the Shofarot blasts — Hayom Harat Olam + Areshet (shofroteinu).
// Body verbatim as after Malchuyot; only the Areshet seal changes to …שׁוֹפְרוֹתֵינוּ (Sefaria-verified).
#startprayer("Hayom Harat Olam", "הַיּוֹם הֲרַת עוֹלָם", sec: "The Shofar Service", unit: "Hayom Harat Olam · Shofarot", id: "shofar.hayom-harat-olam@shofarot")
// R-0803-203 (2026-08-11): rubric trimmed — the call-rows print at the seam.

#hho-stanza()
#eng(translates: 1, HHO-EN)
#areshet-stanza("shofroteinu", "שׁוֹפְרוֹתֵינוּ",
  note: [_Areshet s’fateinu_ prints three times in this service, and across the three it
  changes exactly one word: _malchuyoteinu_, then _zichronoteinu_, now _shofroteinu_.
  Everything else, down to the epithets, is identical. The repetition is the whole design —
  the same petition filed three times, each time naming which of the three it has come to
  close.])
#engn(translates: 2, "Let the word of our lips be sweet before You — high and lifted-up God, who understands and listens, watches and hears the sound of our shofar — and receive, in mercy and favor, our order of shofar-verses.",
  [The Talmud assigns the three sections in God’s own voice: say sovereignty-verses so that
  you crown Me, remembrance-verses so that your remembrance rises before Me — and with what
  does it rise? With the shofar (_Rosh Hashanah_ 16a). _Shofarot_ is not a third subject
  standing beside the other two. It is the instrument that carries them, which is why its
  blasts are the last the service sounds.])


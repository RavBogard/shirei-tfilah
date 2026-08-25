#import "../../book.typ": *
// R-0803-501(1): the five service labels have ONE definition, in the edition manifest, and this file is
// one of its two consumers (the other is the five title leaves in shirei-tshuvah-FULL.typ).
#import "../../editions/shirei-tshuvah.typ": SERVICE-LABELS
// ===================== TITLE PAGE =====================
// FIRST-DRAFT copy from planning/rosh-hashanah/FRONTMATTER-DRAFT.md (R2-5).
// RH-NAME-NOTE: "Shirei Tshuvah"/"Shirei Tfilah" are proper names — NOT glossed
// as "Songs of…". AR-6: the series mark "Shirei Tfilah" sits above the wordmark.
#{
  set align(center)
  v(1fr)
  text(size:9.5pt, tracking:3pt, fill:GOLDD, weight:"bold")[#upper("Shirei Tfilah")]
  v(18pt)
  text(font:"David Libre", lang:"he", dir:rtl, size:44pt, weight:"bold", fill:GOLD)[שִׁירֵי תְּשׁוּבָה]
  v(12pt)
  text(size:34pt, weight:"bold", fill:TWID)[Shirei Tshuvah]
  v(22pt); line(length:28%, stroke:1pt+GOLD); v(20pt)
  text(size:12.5pt, fill:INK)[A machzor for Rosh Hashanah]
  v(4pt)
  text(size:10.5pt, style:"italic", fill:MUT)[both days — evening through Havdalah]
  v(14pt)
  text(size:12.5pt, fill:INK)[Rabbi Daniel Bogard, editor]
  v(4pt)
  text(size:10.5pt, fill:MUT)[Central Reform Congregation · St. Louis]
  v(4pt)
  context text(size:8.5pt, style:"italic", fill:MUT)[#ss-edition.get().printing.full]
  v(1fr)
  text(size:8.5pt, style:"italic", fill:MUT)[One of the #emph[Shirei Tfilah] books. Adapted from #emph[Shirei Shabbat].]
  // R-0803-194 (2026-08-11): CC BY-NC attribution for the RJPS reading
  // translations (licensed lane). Landed HERE because the shared colophon's
  // per-edition params are passed from shirei-tshuvah-FULL.typ — the assembly
  // agent's surface; its `sources:` line ("Translations … are original to this
  // siddur") also needs amending there, reported separately. NOTE for Daniel:
  // this line prints in BOTH lanes; in the public fallback the readings print
  // house excerpts, so the wording credits the licensed edition explicitly —
  // WAVE-SH.
  v(6pt)
  text(size:8.5pt, style:"italic", fill:MUT)[In licensed printings, Torah and Haftarah translations are from THE JPS TANAKH: Gender-Sensitive Edition (Jewish Publication Society, 2023), via Sefaria, CC BY-NC. The CC BY-NC-SA grant below covers this book’s own text, not material licensed from others.]
  v(0.4in)
}
#pagebreak()

// ===================== CONTENTS =====================
// R-0803-394(1), Wave D, VARIANT C2: the contents list alone moves to directly after the
// title page; the 'What the page is telling you' legend STAYS in the How-to-use block,
// where it belongs editorially and where it goes on absorbing that section's continuation
// leaf. Folios are still #folio-of(id).
#{
// AUTO-GENERATED FOLIOS: every number below is #folio-of(id) — the SAME
// <ss-unit>-mark query book.typ's own folio-of() (used book-wide for printed
// cross-references, e.g. "see p. X") and sectionopener()'s own compact item grid
// (unit-folio) already use. Nothing here is hand-typed; a repagination changes
// these automatically on the next compile. The 17 ids are the book's own
// sectionopener(...) id: values, unchanged, from shirei-tshuvah-FULL.typ.
v(0.2in)
eyebrow("In this book"); v(6pt)
text(size:25pt, weight:"bold", fill:TWID)[Contents]
v(10pt); line(length:100%, stroke:1pt+GOLD); v(16pt)
set par(leading:0.7em)
// R-0803-501(2) (Daniel, 2026-08-21): THE CONTENTS GOES TWO-LEVEL. The five SERVICES
// sit flush-left in a heavier treatment; each service's SECTIONS indent beneath it. The
// row population is UNCHANGED -- 17 rows, same order, same ids -- so this is a change of
// rank, not of content: any proposal to add or drop a row is a future sitting.
//
// WHAT THE NESTING FIXES. "Candle Lighting" is a startprayer sub-unit that had been
// printing at the same rank as a whole movement; indented under Ma'ariv its false rank
// resolves. And the two names that print TWICE -- "Sh'ma & Its Blessings" and
// "Concluding", once in the evening and once in the morning -- are now disambiguated by
// their parent instead of by a qualifier nobody wanted.
//
// The five service labels are read from SERVICE-LABELS in the edition manifest, the ONE
// definition these rows share with the five title leaves (R-0803-501(1)).
for (n, (kind, label, tocid)) in (
  // R-0803-403 (Daniel, 2026-08-16): the evening gains a service-header row, as the
  // morning already has, so the post-rename duplicate rows (Sh’ma & Its Blessings,
  // Concluding — one pair evening, one pair morning) each sit under the service that
  // owns them. No middle-dot Ma’ariv qualifier — Daniel’s explicit choice. It points
  // at the same id as the section-0 row below it, which IS the folio the service
  // begins on (the morning’s header row has a divider page of its own to point at;
  // the evening has none, and adding one is not this order).
  // R-0803-501(1) SUPERSEDES the "no middle-dot qualifier" half of that note: the
  // unified Service · Occasion form is now Daniel's ruled choice for all five.
  ("service", SERVICE-LABELS.erev, "erev-maariv@rh1-maariv"),
  // R-0803-394(2) closes R-0803-403(1)'s open note: the evening now HAS a divider page of
  // its own — the standalone Erev opener leaf — so the service-header row points at the
  // leaf and the first unit row points at the unit, exactly as the morning pair does.
  ("section", "Candle Lighting", "erev-maariv.in-preparation@rh1-maariv"),
  ("section", "Sh’ma & Its Blessings", "emaariv-shma@rh1-maariv"),
  ("section", "Amidah", "emamidah@rh1-maariv"),
  ("section", "Concluding", "econcluding@rh1-maariv"),
  ("section", "Kiddush", "ekiddush@rh1-maariv"),
  ("service", SERVICE-LABELS.shacharit, "shacharit-divider@rh-shacharit"),
  ("section", "Awakening", "awakening@rh-shacharit"),
  ("section", "P’sukei D’zimra", "psukei@rh-shacharit"),
  ("section", "Sh’ma & Its Blessings", "shma@rh-shacharit"),
  ("section", "The Amidah", "amidah@rh-shacharit"),
  ("section", "The Torah Service", "torah@rh-shacharit"),
  ("section", "The Shofar Service", "shofar@rh-musaf"),
  ("section", "Concluding", "concluding@rh-shacharit"),
  ("service", SERVICE-LABELS.mincha, "mincha@rh1-mincha"),      // R-0803-251.5
  ("service", SERVICE-LABELS.havdalah, "havdalah@rh-havdalah"),
  ("service", SERVICE-LABELS.tashlich, "tashlich@rh1-tashlich"),
).enumerate() {
  let folio = text(size:10.5pt, fill:GOLDD, weight:"bold")[#folio-of(tocid)]
  if kind == "service" {
    // a little air ABOVE each service, so the groups read as groups -- but not before
    // the first one, which already sits under the gold rule.
    if n > 0 { v(7pt) }
    grid(columns:(1fr, auto), column-gutter: 10pt,
      text(size:10.5pt, fill:TWID, weight:"bold", tracking:0.3pt)[#label], folio)
    v(3.5pt)
  } else {
    grid(columns:(1fr, auto), column-gutter: 10pt,
      pad(left:14pt, text(size:10.5pt, fill:INK)[#label]), folio)
    v(4.5pt)
  }
}
}
#pagebreak()

// ===================== WELCOME =====================
#{
  v(0.2in)
  eyebrow("Welcome"); v(6pt)
  text(size:25pt, weight:"bold", fill:TWID)[This book is for two days of the year]
  v(10pt); line(length:100%, stroke:1pt+GOLD); v(16pt)
  set par(leading:0.82em, justify:true)
  text(size:11pt)[
    Like all Hebrew books, this one opens from the right — what feels like the back is the front.
  ]
  v(8pt)
  text(size:11pt)[
    This is a machzor for the days the world is said to be born again — and we with it.
  ]
  v(8pt)
  text(size:11pt)[
    It is the Rosh Hashanah companion to #emph[Shirei Shabbat], our Friday-night book, and it keeps
    the same promises: everything you need on the page in front of you — Hebrew, a way to say it,
    and an English that means it, side by side. Nothing hidden, nothing assumed. If you have never
    done this before, you can follow every word. If you have done it your whole life, the old words
    are all here, whole.
  ]
  v(8pt)
  text(size:11pt)[
    The High Holy Days ask a lot of us — to look honestly at the year behind and the year ahead, at
    who we've been and who we still might be. This book doesn't try to make that easy. It tries to
    make it shared — to give the hardest questions room, and a community to hold them with.
  ]
  v(8pt)
  text(size:11pt)[
    Welcome. We're glad you're here. #emph[Shana tova.]
  ]
}
#pagebreak()

// ===================== HOW TO USE THIS MACHZOR =====================
#{
  v(0.2in)
  eyebrow("How to use this machzor"); v(6pt)
  text(size:25pt, weight:"bold", fill:TWID)[Finding your way through the day]
  v(10pt); line(length:100%, stroke:1pt+GOLD); v(16pt)
  set par(leading:0.78em, justify:true)

  eyebrow("You don't need to know where you are — the book tells you"); v(7pt)
  text(size:10.5pt)[
    Along the outside edge of every page runs a thin map of the whole service; the section you're
    in glows, and a single line beneath it says, plainly, what's happening right now. The closed
    book shows a little staircase down its edge, so a latecomer can find the service from across
    the room.
  ]
  v(10pt)

  eyebrow("When a line turns gold, we gather"); v(7pt)
  text(size:10.5pt)[
    Here and there a line is printed in gold — the closing line of a prayer, where the room arrives
    one, then turns the page together. You'll feel it.
  ]
  v(10pt)

  eyebrow("The notes at the foot of the page are invitations, not instructions"); v(7pt)
  text(size:10.5pt)[
    A small numbered note beneath the words — #emph[some of us cover our eyes here], #emph[some
    rise on our toes], #emph[some kneel all the way down] — names the things people do with their
    bodies that nobody announces. Do them if they're yours; watch if they're not. The other notes
    go deeper — history, a question, a piece of a prayer's story. It is the same quiet voice
    either way: read what calls to you, and let the rest wait.
  ]
  v(10pt)

  eyebrow("Two days, one book"); v(7pt)
  text(size:10.5pt)[
    // R-0803-207 (2026-08-11): day-2 Ma'ariv folded into day 1 — the welcome prose no longer
    // promises separate evenings; second-night differences print as bracketed notes in place — WAVE-M2H.
    Rosh Hashanah is two days kept as one long day. This book holds both of them, start to finish:
    the evening — the same service both nights, begun again at page 1, with the second night's few
    differences marked in place — each
    // R-0803-359 (P7): the old clause put Tashlich inside the day's order, between Mincha and
    // Havdalah, which is not where the book puts it or where the afternoon goes.
    morning, Mincha, and the Havdalah that lets the day go. Tashlich is at the back, where you can
    find it on whichever afternoon you go down to the water. Almost everything
    is the same both days; where they differ — mainly the Torah and haftarah readings, and the new
    fruit on the second night — the page is marked #emph[Day 1] and #emph[Day 2].
  ]
  v(10pt)

  eyebrow("The whole service is here — we never do all of it in one sitting"); v(7pt)
  text(size:10.5pt)[
    This book holds the complete traditional service so it can grow with us over the years. What we
    actually do at any given service is a chosen path through it — follow the leader, and don't
    worry about the rest. Four things here ask for a minyan — ten adults: Bar’chu, the K’dushah, the Kaddishim, and the Torah service. Everything else in this book belongs to any number of us.
  ]
  v(10pt)
  // R-0803-249.2 / P2-TRANSLIT-MZ-516 (PRINT-BLOCKING): the pronunciation key, restored.
  // The 2026-07-09 accent sweep also deleted the sentence that explained the accent mark,
  // and nothing replaced it — leaving thousands of transliterated tokens and no key at all.
  // Text of record, verbatim; same block in all three volumes.
  eyebrow("The left-hand column is Hebrew, written so you can say it"); v(7pt)
  text(size:10.5pt)[
    Three things, and then you’re on your own. #emph[ch] is not the #emph[ch] of #emph[church] —
    it’s a breath at the back of the throat, the sound in #emph[Bach]: #emph[Baruch],
    #emph[m’chayeh]. #emph[tz] is the #emph[ts] at the end of #emph[cats], said all at once:
    #emph[tzedaka], #emph[mitzvot]. And the small raised mark — #emph[b’racha], #emph[l’olam] —
    is a half-vowel, barely a beat; slide through it. One more thing that helps: Hebrew almost
    always leans on the last syllable, so when you’re not sure, land at the end of the word.
    Nobody here is listening for mistakes. Say it out loud with everyone else — that’s the
    whole idea.
  ]
  v(9pt)
  // R-0803-347: the legend, text of record, approved as drafted. Five signals --
  // the SUNG signal left with R-0803-333/348 and is deliberately not listed.
  // R-0803-363 (V8): the ALL/LEADER definition line joins it -- the labels are the
  // one page-marking the book used without ever saying what it meant.
  eyebrow("What the page is telling you"); v(7pt)
  text(size:9.5pt)[
    // R-0803-504 (Daniel, 2026-08-21): R-0803-205's compaction primitive at 2pt, scoped
    // to this legend's own text block and to this volume. R-0803-500's longer legend
    // spent a front-matter page here and stranded two bullets on an 85%-white leaf; this
    // returns the legend to ONE page with one full line of slack. THE VALUE IS RULED,
    // NOT TUNED: the measured cliff is that 4pt fits by 0.5pt and is not a landing,
    // while 2pt survives one added line. The two-page-spread option and leave-as-landed
    // were both declined with renders in hand. The Shabbat volumes' legends are
    // untouched -- neither stranded anything, and this primitive is machzor-scoped.
    #set block(spacing: 2pt)
    #set par(spacing: 2pt)
    *A line printed in gold* is the room coming back together — the seal of a blessing, or the line
    everyone gathers on before the page turns. When you see gold, you’ll hear it.
    #v(4pt)
    *A label beside a line* — #emph[All], #emph[Leader] — says whose voice it is. All means every
    voice; Leader means one; where nothing is marked, the room decides.
    #v(4pt)
    *The rail on the outer edge* is the book’s map. The dark tab is where you are; it sits a little
    lower for each part we’ve passed, so even the closed book shows a staircase you can read with a thumb.
    #v(4pt)
    *A note at the foot of the page* is the book's quiet voice: sometimes a practice nobody
    announces — #emph[some bow here], #emph[some cover their eyes] — offered, never required;
    sometimes history, a question, a piece of the prayer's story. On short pages the note moves up
    to sit beneath its own prayer; it is the same voice either way.
    #v(4pt)
    *A small raised ° inside the transliteration* marks the exact word where some of us bow —
    you'll meet it in Aleinu. Offered, like everything else here.
    #v(4pt)
    *When the liturgy branches* — a season, a weekday, a second night — the page says so out loud: a
    small gold line beside a swap of words, a dotted rule that opens and closes an alternate passage,
    or two wordings printed together. Say the one that is yours.
    #v(5pt)
    #emph[(Everything else explains itself where it happens: a small letter beside Ashrei walks the
    alef-bet; a little caption above a verse names its source; Day 1 and Day 2 say which morning you’re in.)]
  ]
}
#pagebreak()

// ===================== ABOUT THE WORDS (D6) =====================
#{
  v(0.2in)
  eyebrow("About the words"); v(6pt)
  text(size:25pt, weight:"bold", fill:TWID)[How we name God on this day]
  v(10pt); line(length:100%, stroke:1pt+GOLD); v(16pt)
  set par(leading:0.82em, justify:true)
  text(size:11pt)[
    A word about how we name God in these pages. In our books we try not to shrink God to a man or
    a king — we vary the Name (HaShem, the Eternal, the Holy One, the One, Source of the universe), we keep it
    genderless, and you will not find "Lord" here. Where the Hebrew names God, the transliteration keeps the sound our people have sung for
    centuries — #emph[Adonai] — and the translation steps back in reverence: #emph[HaShem], "the Name,"
    or simply #emph[the One]. Where two words are printed with a slash, say the one that is yours.
  ]
  v(8pt)
  text(size:11pt)[
    Rosh Hashanah is the one place we bend that rule on purpose. This day's whole subject is
    scale — that we are a piece of something much larger, and not the purpose of it. The oldest
    language for that is royal, and the prayers built out of it — #emph[HaMelech], the coronation
    verses, the verses gathered in #emph[Malchuyot] — only work if we let the old image stand:
    throne, reign, Sovereign. So on this day, in those verses, we keep it — not because God is a
    king, but because the size of the thing is the point the day is making. What the page says
    around them is our own.
    The parent-image is a different matter: where the Hebrew says #emph[Avinu] we render the
    tenderness rather than the gender, and #emph[Avinu Malkeinu] we leave in Hebrew and translate
    neither name.
    Everywhere else, the Name stays open, as it always is with us.
  ]
  v(8pt)
  text(size:10.5pt)[
    The rest of the page’s quiet machinery — the gold lines, the rail, the
    teaching notes, the branching cues — is named on the legend page; nothing there is required.
    It waits until you want it.
  ]
}
#pagebreak()

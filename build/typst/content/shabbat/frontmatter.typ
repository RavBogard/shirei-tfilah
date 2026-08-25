#import "../../book.typ": *
// ===================== TITLE PAGE =====================
#{
  set align(center)
  v(1fr)
  text(font:"David Libre", lang:"he", dir:rtl, size:44pt, weight:"bold", fill:GOLD)[שִׁירֵי שַׁבָּת]
  v(12pt)
  text(size:34pt, weight:"bold", fill:TWID)[Shirei Shabbat]
  v(3pt)
  text(size:15pt, style:"italic", fill:MUT)[Songs of Shabbat]
  v(22pt); line(length:28%, stroke:1pt+GOLD); v(20pt)
  text(size:12.5pt, fill:INK)[A Friday-Night Siddur]
  v(6pt)
  text(size:12.5pt, fill:INK)[by Rabbi Daniel Bogard]
  v(4pt)
  text(size:10.5pt, fill:MUT)[Central Reform Congregation · St. Louis]
  v(4pt)
  context text(size:8.5pt, style:"italic", fill:MUT)[#ss-edition.get().printing.full]
  v(1fr)
  hb(text(weight:"bold")[מִזְמוֹר שִׁיר לְיוֹם הַשַּׁבָּת], size:14pt)
  v(4pt)
  text(size:10pt, style:"italic", fill:MUT)[A song for the day of Shabbat.]
  v(0.4in)
}
#pagebreak()

// ===================== WELCOME / HOW TO USE =====================
#{
  v(0.2in)
  eyebrow("Welcome"); v(6pt)
  text(size:25pt, weight:"bold", fill:TWID)[This book is for you]
  v(10pt); line(length:100%, stroke:1pt+GOLD); v(16pt)
  set par(leading:0.82em, justify:true)
  text(size:11pt)[
    However you have come to this room — whatever you believe or doubt, whatever your background,
    whoever you love, however you name yourself, whether you have prayed a thousand Friday nights or none — you belong here, and
    this book is yours. It is meant to be sung from, wondered at, and learned from, all at once.
  ]
  v(10pt)
  block(width:100%, inset:11pt, radius:3pt, fill:rgb("#f3eddf"), stroke:0.6pt+GOLDD)[
    #set par(leading:0.72em, justify:true)
    #text(size:10.5pt, weight:"bold", fill:TWID)[If tonight is your first time — or your first time in years]
    #v(5pt)
    #text(size:9.5pt)[There is nothing to get wrong. When the community stands or sits, the rabbi will say so — you cannot miss a cue that is spoken aloud. Sing what you can; hum what you can’t; let the rest be music. In the English letters, #emph[ch] is the soft sound at the back of the throat (as in #emph[Bach]), and an apostrophe (#emph[b’racha]) is just a quick half-breath of a vowel. If you are not Jewish: we are glad you are here. Everything in this book is open to you — join in all of it, some of it, or simply be with us. That is participation too. And the words themselves? Some of us believe every one; some of us sing them as poetry, or memory, or hope. The book holds all of us.]
    #v(5pt)
    #text(size:9.5pt, style:"italic", fill:MUT)[And one thing to know at the door: like all Hebrew books, this one opens from the right — what feels like the back is the front.]
  ]
  v(12pt)
  eyebrow("How the page works"); v(7pt)
  set par(leading:0.72em)
  text(size:10.5pt)[
    On each page, the *Hebrew* and a *transliteration* — the sounds in
    English letters — run side by side, so anyone can join the singing aloud. // Book §7-84 / P2-SHATZ-EV-503 (ACCEPTED): four of the six welcoming psalms print their
// English on the page AFTER the one the room sings from — so the sentence promised something
// the book does not do, to exactly the newcomer it addresses two paragraphs earlier. The
// finding’s preferred fix is to set each psalm’s English on its own page; that is a pagination
// outcome (Psalm 95’s English alone is longer than the white left under it), and it is coupled
// to W2-D’s orphan law. Until then the promise is made true, in the finding’s own wording.
    The *translation* sits
    below, in italics — for the longer psalms, on the page that follows; it is faithful but
    unafraid to be a little free where that lets it sing.
  ]
  v(8pt)
  text(size:10.5pt)[
    A small note at the foot of many prayers offers a piece of their story — a way to
    learn a little Torah simply by turning the pages.
  ]
  v(9pt)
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
  eyebrow("About the words"); v(7pt)
  text(size:10.5pt)[
    Where the Hebrew names God, the transliteration keeps the sound our people have sung for
    centuries — #emph[Adonai] — and the translation steps back in reverence: #emph[HaShem], "the Name,"
    or simply #emph[the One]. Where the Hebrew reaches for the images of an ancient royal court —
    king, lord, master — our English reaches for what we believe those words were always pointing
    at: Presence, Source, the One who was and is and will be. Where a prayer’s whole song is God’s
    sovereignty — as in the crown the High Holy Days keep — the English lets the older image
    stand. The Hebrew is untouched; the English is a door, not a wall — walk through whichever way you can. Where two words are printed with a slash, say the one that is yours.
  ]
  v(8pt)
  text(size:10.5pt)[
    The rail on the outer edge is a map: it shows the four parts of the evening — Kabbalat Shabbat,
    the Sh’ma and Its Blessings, the Amidah, and the Concluding prayers — with the seasonal insertions
    and Kiddush kept at the back, and it quietly marks where you are within them.
  ]
}
#pagebreak()

// ===================== HOW TO USE THIS SIDDUR (spread) =====================
// Verbatim from liturgy-map/HOWTO-COPY.md §1 — fuller §1(b) ritual-mark paragraph
// (the tightened alternative in the notes is NOT used), per DECISIONS-LOG.md
// "HOWTO-COPY Approved" (gate-2 final read, 2026-07-05). No legend block, no
// inside-cover note (cut by ruling).
#{
  v(0.2in)
  eyebrow("How to use this siddur"); v(6pt)
  text(size:25pt, weight:"bold", fill:TWID)[Finding your way through the evening]
  v(10pt); line(length:100%, stroke:1pt+GOLD); v(16pt)
  set par(leading:0.78em, justify:true)

  eyebrow("The rail on the outer edge"); v(7pt)
  text(size:10.5pt)[
    // R-0803-247 / P2-SKEPTIC-EV-507: the rail prints FIVE headings on every page and the
    // staircase has five steps to match; the page that teaches the book counted four, and
    // the one thing a Friday-night room reliably needs to find fast — Kiddush — sat in the
    // stop it did not name. "The other three" is corrected to four in the same breath: it
    // was true only of the four-part count, and leaving it would print a fresh
    // contradiction created by this edit (the Me'ein-Sheva recurrence rule).
    Look to the outer edge of any page and you’ll find a rail — a small map of the whole evening. It
    lists the four parts of our service, top to bottom, in the order we move through them: *Kabbalat
    Shabbat*, welcoming Shabbat in; the *Sh’ma and Its Blessings*; the *Amidah*; and the *Concluding*
    prayers. Below them sits a fifth stop, *Seasonal & Kiddush*, which holds Kiddush and the
    insertions for festivals and the Days of Awe. Wherever we are right now, that section opens up
    and shows its own prayers underneath,
    one after another, with the one we’re singing marked by a slim gold line. The other four
    sections wait quietly above and below, so you can always see not just where you are but where
    you’ve been and where we’re headed.
  ]
  v(10pt)

  eyebrow("The staircase on the fore-edge"); v(7pt)
  text(size:10.5pt)[
    Come in late? Close the book and glance at its edge. The dark tab marking tonight’s section sits
    a little lower for each part we’ve passed — a small staircase you can read without opening a
    thing. Find our stair, open to it, and you’re home.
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

  eyebrow("The gold line"); v(7pt)
  text(size:10.5pt)[
    Now and then the words scatter — some of us read ahead, some linger, some are still finding the
    page. That’s fine. From the Sh’ma and Its Blessings onward, most prayers close with a line set
    apart in gold: gold in the words gathers. Wherever you’ve
    wandered, we arrive there together, and move on together. And that slim italic line tucked beneath
    the rail simply names what’s happening in the moment, in case you’d like the words for it. Two things here ask for a minyan — ten adults: Bar’chu and the Kaddishim. Everything else in this book belongs to any number of us.
  ]
  v(9pt)
  // R-0803-347: the legend, text of record, approved as drafted. Five signals --
  // the SUNG signal left with R-0803-333/348 and is deliberately not listed.
  // R-0803-363 (V8): the ALL/LEADER definition line joins it -- the labels are the
  // one page-marking the book used without ever saying what it meant.
  eyebrow("What the page is telling you"); v(7pt)
  text(size:9.5pt)[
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
// (2026-07-07, Session 3 re-pagination) Deliberate blank verso. Wave 4 grew the
// front matter to five pages, which flipped recto/verso parity for the whole
// book: sung units that sat on one open spread in v7 (L'cha Dodi, Sh'ma +
// V'ahavta, Aleinu...) landed across physical page turns. This blank sixth
// page restores the v7 spread parity book-wide (folio = PDF page - 6).
// (2026-07-09, v1.1 · D3) Re-evaluated and KEPT: D3-B targeted dropping this
// blank for -2pp, but the how-to-use block still needs two pages (the gold-line
// paragraph overflows folio 5), so dropping the blank would leave 5 front-matter
// pages (odd) and flip every spread. Per the ruling, abandon the -2 to keep the
// blank and parity. The redundant "One more small thing" para WAS cut (its one
// new clause folded into "The gold line").
// (2026-08-13, R-0803-239) The leaf STAYS — the parity note above is still true,
// and dropping it would flip every spread in the book. It simply no longer prints
// blank: R-0803-233 ("i do not want, ever full blank pages like that") makes a
// bare verso a defect, and R-0803-239 rules the fix as ink WITHOUT repagination.
// A half-title is the quietest page in book design and belongs in exactly this
// position — after the front matter, facing the first section. Daniel approved
// this treatment from a render, 2026-08-13. Ink 0.89% at 100dpi vs the 0.5% band.
#{
  set align(center)
  v(1fr)
  text(font:"David Libre", lang:"he", dir:rtl, size:36pt, weight:"bold", fill:GOLD)[שִׁירֵי שַׁבָּת]
  v(13pt)
  line(length:24%, stroke:0.9pt+GOLD)
  v(13pt)
  text(size:13pt, weight:"bold", fill:TWID, tracking:2.4pt)[SHIREI SHABBAT]
  v(7pt)
  text(size:10.5pt, style:"italic", fill:MUT)[A Friday-Night Siddur]
  v(1fr)
  text(size:9pt, style:"italic", fill:MUT)[Part of #emph[Shirei Tfilah], the songs of prayer of]
  v(3pt)
  text(size:9pt, style:"italic", fill:MUT)[Central Reform Congregation, St. Louis.]
  v(0.5in)
}
#pagebreak()

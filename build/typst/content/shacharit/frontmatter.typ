#import "../../book.typ": *
// Front matter — Shirei Shabbat (Shabbat MORNING volume). Drafted from
// planning/shacharit/spec-frontmatter.md (SH-12 family naming; SH-34 fresh
// welcome in the Friday-night voice, keva/kavannah beat; SH-13 divine name;
// SH-16 no express-path device; SH-22 rich teaching layer). ⚠ VOICE: the
// welcome essay is Daniel's page above all — a house-voice draft for his hand.

// ===================== TITLE PAGE =====================
#{
  set align(center)
  v(1fr)
  text(font:"David Libre", lang:"he", dir:rtl, size:44pt, weight:"bold", fill:GOLD)[שִׁירֵי שַׁבָּת]
  v(12pt)
  text(size:34pt, weight:"bold", fill:TWID)[Shirei Shabbat]
  v(3pt)
  text(size:15pt, style:"italic", fill:MUT)[Songs of Shabbat · the morning]
  v(22pt); line(length:28%, stroke:1pt+GOLD); v(20pt)
  text(size:12.5pt, fill:INK)[A Shabbat-Morning Siddur]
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
  v(0.2in)
  text(size:8.5pt, style:"italic", fill:MUT)[
    Part of #emph[Shirei Tfilah], the songs of prayer of Central Reform Congregation, St. Louis.]
  v(0.3in)
}
#pagebreak()

// ===================== WELCOME =====================
#{
  v(0.2in)
  eyebrow("Welcome"); v(6pt)
  text(size:25pt, weight:"bold", fill:TWID)[Good morning — you're here]
  v(10pt); line(length:100%, stroke:1pt+GOLD); v(16pt)
  set par(leading:0.82em, justify:true)
  text(size:11pt)[
    However you arrived this morning — early with the first light, or late with the door still
    swinging, whatever you believe or doubt, whoever you love, however you name yourself, whether
    you have prayed a thousand Shabbat mornings or none — you belong here, and this book is yours.
    Come in and take a breath. The morning is long and unhurried on purpose; there is time.
  ]
  v(8pt)
  text(size:11pt)[
    Friday night is arrival — we sing Shabbat in. Shabbat morning is what arrival makes room for:
    to settle, to study, to open the scroll and hear the oldest story we carry read aloud again.
    The service climbs slowly on purpose. It begins with the body waking and blessing the plain
    miracle of a working morning, gathers into song, and only then turns to the great words — the
    Sh'ma, the standing prayer, the Torah lifted for the whole room to see. Nothing here rushes,
    because the point was never to finish.
  ]
  v(8pt)
  text(size:11pt)[
    Our tradition holds prayer in two hands. One is #emph[keva] — the fixed words, the same every
    week, the ones your grandmother's grandmother would recognize: the riverbed the prayer runs in.
    The other is #emph[kavannah] — the intention you bring, the meaning that is yours alone this
    particular morning: the living water. A siddur can only hand you the riverbed. The water you
    bring. Some mornings the fixed words carry you when you have nothing of your own; some mornings
    your own heart overflows the words. Both are prayer. This book is built to hold you on either
    kind of morning.
  ]
  v(8pt)
  text(size:11pt)[
    We are Central Reform Congregation, in the middle of St. Louis, and this is our working
    prayerbook — the real one, sung from real Shabbat mornings, now offered to you. If you are not
    Jewish, we are glad you are here; everything in this book is open to you — join all of it, some
    of it, or simply sit inside the sound of it. That is participation too. And the words
    themselves? Some of us mean every one. Some of us sing them as poetry, or memory, or hope, or a
    question we haven't answered. The book holds all of us. It can hold you.
  ]
  v(10pt)
  block(width:100%, inset:11pt, radius:3pt, fill:rgb("#f3eddf"), stroke:0.6pt+GOLDD)[
    #set par(leading:0.72em, justify:true)
    #text(size:10.5pt, weight:"bold", fill:TWID)[If this is your first Shabbat morning — or your first in years]
    #v(5pt)
    #text(size:9.5pt)[There is nothing to get wrong. Shabbat morning is longer than a Friday night, and it wanders — that is a feature, not a test. When the community stands or sits, the rabbi will say so; you cannot miss a cue that is spoken aloud. Sing what you can, hum what you can't, and let the rest be music. Follow the Hebrew, or the English letters beside it, or just listen — all three are ways of being here. In those English letters, #emph[ch] is the soft sound at the back of the throat (as in #emph[Bach]), and an apostrophe (#emph[b'racha]) is just a quick half-breath of a vowel. When the Torah scroll is carried through the room, you may reach toward it or simply watch it pass — both are old and good. And if you lose the page, don't worry: the map on the outer edge will find you, and so will we.]
    #v(5pt)
    #text(size:9.5pt, style:"italic", fill:MUT)[And one thing to know at the door: like all Hebrew books, this one opens from the right — what looks like the back is the front.]
  ]
  v(9pt)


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

// ===================== HOW THE MORNING WORKS =====================
#{
  v(0.2in)
  eyebrow("How the morning works"); v(6pt)
  text(size:25pt, weight:"bold", fill:TWID)[Finding your way through the morning]
  v(10pt); line(length:100%, stroke:1pt+GOLD); v(16pt)
  set par(leading:0.78em, justify:true)

  eyebrow("The shape of the morning"); v(7pt)
  text(size:10.5pt)[
    The morning moves through six parts, each one opening the next. *Morning Blessings* — the body's first
    blessings, gratitude for a working morning. *Verses of Song* (#emph[P'sukei D'zimra]) — psalms
    and praises that warm the room and carry us from waking into prayer. *The Sh'ma and Its
    Blessings* — the heart's declaration, wrapped in blessings for light, for love, and for the
    crossing of the sea. *The Amidah* — the standing prayer, spoken first together and then in the
    quiet of each person's own words. *The Torah Service* — the scroll taken out, carried through
    the room, opened, read, and lifted for all of us to see. And the *Concluding* prayers — Aleinu,
    the Mourner's Kaddish, a closing song — that gather the morning up and send us back into the
    day. You don't need to hold all six in your head; the map on the edge does that for you. And the back of
    the book keeps more: the festival Hallel, the morning Kiddush, the full Verses of Song,
    and the words the calendar adds.
  ]
  v(9pt)

  eyebrow("The rail on the outer edge"); v(7pt)
  text(size:10.5pt)[
    Look to the outer edge of any page and you'll find a rail — a small map of the whole morning. It
    lists the six parts of the service, top to bottom, in the order we move through them. Wherever
    we are right now, that part opens up and shows its own prayers underneath, one after another,
    with the one we're singing marked by a slim gold line. The other parts wait quietly above and
    below, so you can always see not just where you are, but where you've been and where we're
    headed.
  ]
  v(9pt)

  eyebrow("The staircase on the fore-edge"); v(7pt)
  text(size:10.5pt)[
    Come in late? Close the book and glance at its edge. The dark tab marking the morning's parts
    sits a little lower for each one we've passed — a small staircase you can read without opening a
    thing. Find our stair, open to it, and you're home.
  ]
  v(9pt)

  eyebrow("The notes at the foot of the page are invitations, not instructions"); v(7pt)
  text(size:10.5pt)[
    A small numbered note beneath the words — #emph[some of us cover our eyes here], #emph[some
    rise on our toes], #emph[some kneel all the way down] — names the things people do with their
    bodies that nobody announces. Do them if they're yours; watch if they're not. The other notes
    go deeper — history, a question, a piece of a prayer's story. It is the same quiet voice
    either way: read the ones you want; the rest will keep.
  ]
  v(9pt)

  eyebrow("The gold line"); v(7pt)
  text(size:10.5pt)[
    And now and then the words themselves scatter: some of us read ahead, some linger, some are
    still finding the page. That's fine. A handful of times — at the Sh'ma, at the holiness of the
    K'dushah, as we cross the sea in song, as the Torah is lifted, and as we ask for peace — the
    great moments close with a line set apart in gold. That's where everyone comes back together:
    wherever you've been on the page, join back in at the gold line. And the
    slim italic line beneath the rail simply names what's happening in the moment.
  ]
  v(9pt)

  eyebrow("The words below, and the notes that teach"); v(7pt)
  text(size:10.5pt)[
    On each page, the *Hebrew* and a *transliteration* run side by side, so anyone can join the
    singing aloud; the *translation* sits just below, in italics — faithful, but unafraid to be a
    little free where that lets it sing. Where the Hebrew names God, the transliteration keeps the
    sound our people have sung for centuries — #emph[Adonai] — and the translation steps back in
    reverence: #emph[HaShem], "the Name," or simply _the One_; we do not render it "Lord" or
    "King." Blessings say HaShem; quoted Tanakh says "the Eternal," where the Hebrew calls God
    #emph[melech] we say "Sovereign," and where it says #emph[adon], "Master" — the royal words are
    kept, but stripped of gender. Where two words are printed with a slash, say the one that is yours. At the foot of many prayers you'll find a small note — a piece of a prayer's story, a
    question it has carried for centuries. The morning is a teaching service; these notes are how it
    teaches. Read the ones you want; the rest will keep. Four things here ask for a minyan — ten adults: Bar’chu, the K’dushah, the Kaddishim, and the Torah service. Everything else in this book belongs to any number of us.
  ]
  v(9pt)

  // The 2026-07-09 accent sweep also deleted the sentence that explained the accent mark,
  // and nothing replaced it — leaving thousands of transliterated tokens and no key at all.
  // Text of record, verbatim; same block in all three volumes.
  eyebrow("The left-hand column is Hebrew, written so you can say it"); v(7pt)
  text(size:10.5pt)[
    Three things, and then you’re on your own. #emph[ch] is not the #emph[ch] of #emph[child] —
    it’s a breath at the back of the throat, the sound in #emph[Bach]: #emph[Baruch],
    #emph[m’chayeh]. #emph[tz] is the #emph[ts] at the end of #emph[cats], said all at once:
    #emph[tzedaka], #emph[mitzvot]. And the small raised mark — #emph[b’racha], #emph[l’olam] —
    is a half-vowel, barely a beat; slide through it. One more thing that helps: Hebrew almost
    always leans on the last syllable, so when you’re not sure, land at the end of the word.
    Nobody here is listening for mistakes. Say it out loud with everyone else — that’s the
    whole idea.
  ]
  v(9pt)
  eyebrow("A second Hebrew for the Torah and Haftarah"); v(7pt)
  text(size:10.5pt)[
    The Torah and Haftarah readings look different on purpose: they are set in a second Hebrew
    typeface that carries the cantillation marks — the small signs above and below the letters that
    tell the reader how to chant. Everywhere else, the Hebrew is set plain.
  ]
}
#pagebreak()
// Deliberate blank verso for spread parity (⚠ CHECK after set — mirrors the
// evening book's folio-parity note; adjust once the morning is proofed).
// (2026-08-13, R-0803-239) The leaf STAYS — parity depends on it — but it no
// longer prints blank. R-0803-233 makes a bare verso a defect; R-0803-239 rules
// the fix as ink WITHOUT repagination. Half-title, matching the evening book's
// leaf exactly. Daniel approved from a render, 2026-08-13. Ink 0.91% vs 0.5%.
#{
  set align(center)
  v(1fr)
  text(font:"David Libre", lang:"he", dir:rtl, size:36pt, weight:"bold", fill:GOLD)[שִׁירֵי שַׁבָּת]
  v(13pt)
  line(length:24%, stroke:0.9pt+GOLD)
  v(13pt)
  text(size:13pt, weight:"bold", fill:TWID, tracking:2.4pt)[SHIREI SHABBAT]
  v(7pt)
  text(size:10.5pt, style:"italic", fill:MUT)[A Shabbat-Morning Siddur]
  v(1fr)
  text(size:9pt, style:"italic", fill:MUT)[Part of #emph[Shirei Tfilah], the songs of prayer of]
  v(3pt)
  text(size:9pt, style:"italic", fill:MUT)[Central Reform Congregation, St. Louis.]
  v(0.5in)
}
#pagebreak()

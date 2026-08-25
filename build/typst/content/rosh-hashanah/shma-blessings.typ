#import "../shared/shma-blessings-shacharit.typ": morning-shma-blessings

// ============================================================================
// SH'MA & ITS BLESSINGS — set in full from the shared morning module (MEMO-1 W3,
// 2026-07-26), replacing this file's six scaffolded heading+rubric pairs. ONE text
// across the family (RH-BOOK-SCOPE), so the machzor and the Shacharit volume cannot
// drift; the Sh'ma core arrives with it from shared/maariv-shma.typ with the ruled
// second-paragraph design (D5) and the gold Exodus close unchanged.
//
// Occasion-specific choices, all ruled:
//   * gold-seals: true — SA-4 (Daniel, 2026-07-11): this volume follows the EVENING
//     grammar, every chatimah gold; there is no de-gild pass here. So yotzer ham'orot
//     and habocher b'amo Yisra'el b'ahava are gold, where Shacharit sets them plain.
//   * emet-unit: false — the morning list is six units (manifest _units): Emet
//     v'Yatziv is set INSIDE Mi Chamocha rather than opening a seventh unit.
//   * yotzer: "both" — MM-3 (W4, 2026-07-26): this volume prints the weekday/Yom-Tov
//     track as the body (Or olam → Hame'ir la'aretz with Ps 104:24 → El baruch g'dol
//     de'a → Titbarech), for the common case, AND the Shabbat track (Hakol yoducha →
//     El Adon → La'El asher shavat) inline behind MM-3a's labelled boundary, for the
//     one year in four when Rosh Hashanah falls on Shabbat. Day 2 never does. So the
//     room keeps El Adon every year it applies, and nothing names the seventh day on
//     a Tuesday.
// ============================================================================

#morning-shma-blessings(
  sec: "Sh’ma & Its Blessings",
  id-stem: "rh-shacharit",
  // R-0803-487(1): "both" -> "mhn". The weekday/Yom-Tov + bracketed-Shabbat pair is
  // replaced by Mishkan HaNefesh's single selection: Or olam kept and TAUGHT in the
  // footnote register, Hamei'ir cut after Psalms 104:24, one four-line Titbarach, Or chadash
  // and the seal — and NO El Adon, no Yotzer K'dushah, no weekday acrostic. With El Adon
  // and the K'dushah both gone there is no Shabbat-only material left in the blessing, so
  // MM-3's whole reason for the two-track device is spent for this volume.
  yotzer: "mhn",
  gold-seals: true,
  // R-0803-488(5): false -> TRUE. Emet v'Yatziv becomes a PEER UNIT with its own rail
  // entry and our house header, so the incipit אֱמֶת וְיַצִּיב keeps printing and severance
  // check U binds the header as it does for every other unit. Mi Chamocha keeps its
  // submark, exactly as in shirei-shabbat-SHACHARIT. A NAMED DEPARTURE from MHN, which
  // heads neither — on Daniel's veto register. MK-15 (an emet-head: parameter) was
  // WITHDRAWN rather than added: the ruled shape IS the shipped startprayer arm, so the
  // parameter would have been defined, defaulted true and never passed false by any
  // caller — P11 dead code in a shared file. Recorded so it is not rebuilt.
  emet-unit: true,
  // HANDOFF-CODE-LAYOUT §1 census item 6 (2026-08-20): Mi Chamocha starts fresh in
  // THIS volume. It shared folio 77/78 with Emet v'Yatziv; both halves of the ruled
  // property are load-bearing — fresh AND no stranded page before it — so the page
  // it leaves behind is measured, not assumed.
  mi-chamocha-newpage: true,
  // R-0803-488(3): MHN's central-block cut — Al avoteinu / Al harishonim / chok v'lo
  // ya'avor, the Emet she'atah hu stanza, the Ezrat avoteinu stanza, and the plague
  // narrative, with uvchor'cha ga'alta cutting with its segment. What survives is MHN's
  // two movements: an acclamation, then the Exodus/Song movement into ga'al Yisra'el.
  emet-central: false,
  vahavta-name: "V’ahavta",
  vahavta-slug: "vahavta",
  // R-0803-189 (2026-08-11): the machzor sets each English paragraph under the Hebrew it
  // translates — Ahavah Rabbah, the Sh'ma core (forwarded to maariv-shma), Emet v'Yatziv /
  // Mi Chamocha morning. Yotzer Or is parking-lot and unrestructured. The shared file's
  // default (false) keeps the Shabbat SHACHARIT volume byte-identical — WAVE-SH.
  interleave: true,
  // R-0803-489(2) / MK-26: the Or chadash note's gated truth variant. Our shipped note reads
  // as though Reform's settled instinct were to cut the line — true of the Union Prayer Book
  // and Gates of Repentance, FALSE of the current CCAR machzor, whose selection this morning
  // has just adopted. A falsified note is a ruled defect class. The one factual claim is
  // dated to the two books it describes and the last sentence states what is now true; both
  // hearings are kept. The Shabbat-visible arm is byte-untouched, which is why this is a
  // parameter and not an edit. Composed, and on Daniel's veto register.
  or-chadash-note: [_Or chadash_ — "a new light upon Zion" — is a later insertion, and prayer books have split over it. Read one way it is messianic and particular: a new light kindled for a rebuilt Zion, the reading that led classical Reform — the Union Prayer Book, and Gates of Repentance after it — to bracket or remove the line. Read another way the "renewed light" is universal: a longing for a dawn not yet arrived, a light promised to the whole world. The current Reform machzor keeps it in full, and so do we — letting both hearings stand.],
)

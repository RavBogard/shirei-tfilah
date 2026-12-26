#import "../../book.typ": *
#import "../shared/psukei-reserve.typ": ashrei
#import "../shared/awakening.typ": chatzi-kaddish
#import "amidah-silent-rh.typ": amidah-silent-rh
#import "concluding-rh.typ": avinu-malkeinu
#import "../shared/kaddish-shalem.typ": kaddish-shalem
#import "../shared/concluding-body.typ": aleinu-plain, mourners-kaddish, birkat-kohanim-close

// ============================================================================
// MINCHA · Day 1 (HANDOFF-MACHZOR-DRAFTING Wave 3). A real Conservative/Reform
// afternoon service (RH-MIN-1), built ENTIRELY from reused, parameterized units
// (RH-BOOK-SCOPE: one text across the family, no drift) under the "Mincha"
// section + "mincha." AR-3 stem + @rh1-mincha:
//   Ashrei (shared psukei) → Chatzi Kaddish (shared awakening) → the HHD Amidah
//   (amidah-silent-rh, show-ut:false — Un'taneh Tokef belongs to the morning
//   Kedushah only, RH-MIN-5; Sim Shalom, not the evening Shalom Rav) → Avinu
//   Malkeinu REPEATED (RH-MIN-3) → Full Kaddish → plain Aleinu → Mourner's Kaddish.
// Tashlich is its own back-of-book section (RH-MIN-2), not part of this flow.
// ============================================================================
#let mincha-rh() = [
// Ashrei — the same psalm the morning sang, opening the afternoon.
// R-0803-211 (2026-08-11): Ashrei design rework — verse-flow setting — WAVE-MIN.
#ashrei(sec: "Mincha", id: "mincha.ashrei@rh1-mincha", flow: true, amos-virgin: false, gold-seals: true)

// RH-SHAB-3: when Day 1 falls on Shabbat, Shabbat-afternoon Mincha carries a
// Torah reading it otherwise lacks — read after Ashrei and before the Chatzi
// Kaddish and Amidah (MIN-1/MIN-2). Rubric note only (the reading is
// date-variable; no fixed text pinned into the machzor).
#conditional([On Shabbat: the week’s portion is read before the Amidah, in three aliyot.])
#rubric([The blessings are on p. #folio-of("torah.blessing-before-the-torah@rh-shacharit") and p. #folio-of("torah.blessing-after-the-torah@rh-shacharit").])

// Chatzi Kaddish — here it closes Ashrei and opens the way to the afternoon Amidah.
#chatzi-kaddish(sec: "Mincha", id: "mincha.chatzi-kaddish@rh1-mincha",
  note: [The Chatzi (Half) Kaddish marks a seam in the service; here it closes Ashrei and opens
    the way to the silent Amidah of the afternoon.])

// The seven-blessing HHD Amidah — the SAME as the morning, MINUS Un'taneh Tokef
// (its home is the morning Kedushah only, RH-MIN-5), sealed with Sim Shalom.
#amidah-silent-rh(sec: "Mincha", stem: "mincha.", occ: "@rh1-mincha", show-ut: false, kedushah-note: true,
  rtzei-note: [_R’tzei_ is where the Temple service was spliced onto prayer: the _Tur_
  places it on the logic that once prayer has come, service comes with it (_Orach Chayim_
  120, on Isaiah 56:7). Most Ashkenazi texts continue with _v’ishei Yisrael_, “and the
  fire-offerings of Israel,” a clause this book does not print, as most Reform and much
  Conservative practice does not. The blessing is also the designated site for insertions:
  _Shabbat_ 24a assigns the added paragraph for New Moon and festival days to this blessing,
  and requires the _Amidah_ repeated if it was left out.])

// Avinu Malkeinu — repeated at Mincha (RH-MIN-3), the same sung set. `ark: true` is
// passed explicitly: RH-CMP-COV-2-4 gave up the MORNING's ark-opening (the Torah
// service opens it minutes later), so the default is now ark: false. The afternoon has
// no Torah service, so its open ark stands and is the only one the morning-and-
// afternoon pair now stages.
#avinu-malkeinu(sec: "Mincha", id: "mincha.avinu-malkeinu@rh1-mincha")

// Full Kaddish → plain Aleinu → Mourner's Kaddish — the shared close.
// RH-1B-11 (#45/#32): the shared default names Friday night and Me'ein Sheva —
// false at Mincha. Same note the machzor's Ma'ariv passes; both placements run
// Kaddish Shalem → Aleinu, so one wording is true at both.
#kaddish-shalem(sec: "Mincha", id: "mincha.kaddish-shalem@rh1-mincha", titkabel-page: true,
  note: [Kaddish comes in sizes. The Half-Kaddish marks a seam; this, the Full Kaddish, seals a whole service of prayer — its distinctive sentence, titkabel, dares to ask that everything just prayed be received. Here it closes the Amidah's arc before Aleinu turns us toward home.])
// R-0803-206 (2026-08-11): Mi-3 mirror — the same bow-mark + interleave the other Aleinus carry — WAVE-MIN.
#aleinu-plain(sec: "Mincha", id: "mincha.aleinu@rh1-mincha", bow-mark: true, interleave: true,
  none-else: false, censors-note: false)
// R-0803-206 (2026-08-11): Mi-4 — translations under their Aramaic — WAVE-MIN.
#mourners-kaddish(sec: "Mincha", id: "mincha.mourners-kaddish@rh1-mincha", interleave: true,
  rise-note: false, hide-notes: true,
  p4-newleaf: true,   // ROUND-13 delta (b): the Y'hei sh'lama seam — same repair Wave A made at the morning printing
  note-mid: [The Kaddish began in the study house, not at the grave: _Sifrei Devarim_ 306
  already knows a congregation answering _y’he sh’meh raba m’varach_ to a teacher, and
  _Sotah_ 49a says the world holds together on that response after a lesson in _aggadah_.
  Its assignment to mourners is first documented in thirteenth-century Ashkenaz, in the
  _Or Zarua_ and _Machzor Vitry_, carried by a legend in which Rabbi Akiva teaches a dead
  man’s son to lead the congregation in praise. The eleven-month custom trims the twelve
  months _Eduyot_ 2:10 assigns to the judgment of the wicked, so that a full year would not
  read as a verdict on one’s parent.])
// R-0803-258 3d.3: Mincha has no Adon Olam, so the blessing is the service’s last word.
#birkat-kohanim-close(sec: "Mincha", id: "mincha.birkat-kohanim@rh1-mincha",
  gold-all-verses: true, three-names: true, trim-crc: true)
]

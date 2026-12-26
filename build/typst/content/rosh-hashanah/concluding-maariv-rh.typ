#import "../../book.typ": *
#import "../shared/kaddish-shalem.typ": kaddish-shalem
#import "../shared/concluding-body.typ": aleinu-plain, mourners-kaddish, adon-olam, birkat-kohanim-close
#import "psalm-27-rh.typ": psalm-27

// ============================================================================
// EREV MA'ARIV · CONCLUDING — Day of Remembrance (HANDOFF-MACHZOR-DRAFTING
// Wave 2, part 3; parameterized 2026-07-21 for the Day-2 fork — approach A).
// 100% reuse of shared, parameterized text (RH-BOOK-SCOPE: one text across the
// family, no drift). Exposed as a function so BOTH evenings #include the SAME
// text under their own service section + AR-3 id; the defaults reproduce the
// Day-1 call byte-for-byte. sec/stem/occ vary per night — Day 1:
// "Ma’ariv · Concluding" / "econcluding." / "@rh1-maariv"; Day 2:
// "Ma’ariv Day 2 · Concluding" / "d2concluding." / "@rh2-maariv".
//   · Kaddish Shalem — the Full Kaddish (titkabel) sealing the evening Amidah.
//   · Aleinu — the PLAIN standing Aleinu (RH-MAAR-2), not the morning prostration.
//   · Mourner's Kaddish, then Adon Olam (RH-MAAR-5), to close.
// Avinu Malkeinu is CUT at Ma'ariv (RH-MAAR-1); Mi Shebeirach and the Priestly
// Blessing are not part of the evening close.
// ============================================================================
// psalm27 (RH-CMP-COV-001, placement ruled by Daniel 2026-07-26): "full" prints the
// psalm here; "xref" prints a one-line pointer to wherever it IS set. Day 1 = full,
// Day 2 = xref. Default none keeps this function's old output for any other caller.
#let concluding-maariv-rh(
  sec: "Concluding",
  stem: "econcluding.",
  occ: "@rh1-maariv",
  psalm27: none,
) = [
// RH-1B-11 (#45/#32/#33): the shared closing footnotes named Friday night and
// "each Shabbat". Both are false here — there is no Me'ein Sheva on Rosh Hashanah
// evening, and this is a Yom-Tov night. Defaults keep the evening book unchanged.
// R-0803-486(3) LIFTED (census item 15): the ONE `newpage: false` call site. On Rosh
// Hashanah evening this unit opens the Concluding section, so its own page break left the
// opener alone on folio 33. Passing false lets the opener and the Kaddish share the leaf.
#kaddish-shalem(sec: sec, id: stem + "kaddish-shalem" + occ, newpage: false,
  note: [Kaddish comes in sizes. The Half-Kaddish marks a seam; this, the Full Kaddish, seals a whole service of prayer — its distinctive sentence, titkabel, dares to ask that everything just prayed be received. Here it closes the Amidah's arc before Aleinu turns us toward home.])
// R-0803-197 (2026-08-11): M-13 — the machzor's evening Aleinu opts in to the two
// shared-body options: the inline gold mark at the bend-and-bow words themselves
// (RITUAL-MARKS.md M11 anchor, in addition to the margin note) and the English
// interleaved under its Hebrew paragraphs. Defaults elsewhere unchanged; the
// evening volume renders byte-identically — WAVE-M1.
#aleinu-plain(sec: sec, id: stem + "aleinu" + occ, bow-mark: true, interleave: true,
  none-else: false, censors-note: false)
#mourners-kaddish(sec: sec, id: stem + "mourners-kaddish" + occ, bind-english: true,
  rise-note: false)
#if psalm27 == "xref" [
  #rubric([Psalm 27 is said here — p. #folio-of("econcluding.psalm-27@rh1-maariv").])
]
#if psalm27 == "full" [
  #psalm-27(sec: sec, id: stem + "psalm-27" + occ)
]
#birkat-kohanim-close(sec: sec, id: stem + "birkat-kohanim" + occ,
  gold-all-verses: true, three-names: true, trim-crc: true)
#[
#set block(spacing: 8pt)
#set par(spacing: 8pt)
#adon-olam(sec: sec, id: stem + "adon-olam" + occ, gathered: true, four-line: true,
  drop-note: true,
  note: [A song of pure trust, sung to countless melodies. Often credited to Solomon ibn Gabirol of eleventh-century Spain, its author is finally unknown. Its closing lines — "into Your hand I entrust my spirit… I will not fear" — are the words said at bedtime and at the very end of life; ending the evening with them lets each night of the new year close as a gentle rehearsal of letting go and being held.])
]
]

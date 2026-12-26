#import "../../book.typ": *
// ============================================================================
// P'sukei D'zimra — THE DAILY CORE (Wave B of the P'sukei rethink, R-0803-21/-22).
// The nine-unit sung path CRC's room actually walks, assembled BY REFERENCE from
// content/shared/psukei-reserve.typ (the canonical 19-unit set) — no Hebrew is
// duplicated (concluding-hymns.typ precedent, SPEC-PSUKEI-SPLIT §1). The full set
// prints compressed in back matter ("The Full P'sukei D'zimra",
// content/shacharit/full-psukei.typ). Chatzi Kaddish moves here from the end of
// Awakening — its traditional seam before Bar'chu (R-0803-21 §2); its footnote's
// first sentence is the R-0803-113 ruled text. nm() is NOT redefined here
// (R-0803-53 §E / Wave A §3): the divine-name switch lives in psukei-reserve.typ.
// ============================================================================
#import "psukei-reserve.typ": baruch-sheamar, psalm-91, psalm-92, ashrei, psalm-150, nishmat-kol-chai, shochein-ad, yishtabach
#import "awakening.typ": chatzi-kaddish

#baruch-sheamar()

#psalm-91(
  title: "from Psalm 91",
  unit: "Psalm 91",
  only: ("14", "15", "16"),
  sung: ("16",),

  // The classical homes (hard nights / accompanying the dead) are named in the
  // unit's own closing footnote, which prints with v.16.
  lifeline: [God’s closing oracle of shelter, vv. 14–16 — the whole psalm is on p. #folio-of("reserve.psalm-91@shabbat-shacharit").],
)

#psalm-92(sung: ("1", "2", "3", "5", "6"))

#ashrei(
  sung: ("1", "2"),
  open-ritual: [some of us rise to dance],
  opening-note: [Ashrei opens with two borrowed "happy" verses set before Psalm 145 long ago — this first line is Psalm 84:5, the fragment this room sings; the second is Psalm 144:15. The prayer begins with arrival: happy are those already dwelling in the house.],
)

#psalm-150(
  sung: ("6",),
  open-ritual: [some of us dance],
)

#nishmat-kol-chai(
  only: ("open", "ilu-finu", "mimitzrayim", "al-ken", "close"),
  lifeline: [Nishmat, abridged — the opening, the ocean of song, the redemption remembered, the body’s own praise, and the close; the whole prayer is on p. #folio-of("reserve.nishmat-kol-chai@shabbat-shacharit").],
)

#shochein-ad()

#yishtabach(join-k2: true)

// One printed pointer near Yishtabach (R-0803-21 §5), through the xref gate, with
// the pedigree footnote (R-0803-22 §5: SA OC 52:1 / Mishkan T'filah).
#rubric([The full Verses of Song begin on p. #folio-of("full-psukei").#footnote([Praying a shorter P’sukei D’zimra is itself traditional: when the morning is short, the Shulchan Arukh ranks which psalms to keep (Orach Chayim 52:1), and Mishkan T’filah prints a brief sung path. The whole set waits at the back of this book.])])

// Chatzi Kaddish at its traditional seam, sealing the psalms of praise before
// Bar'chu. First footnote sentence is R-0803-113 VERBATIM (apostrophe normalized
// to the house ’); the second sentence is byte-copied from awakening.typ:208.
#chatzi-kaddish(
  sec: "P’sukei D’zimra",
  id: "psukei.chatzi-kaddish@shabbat-shacharit",
  note: [The Chatzi (Half) Kaddish marks a seam in the service; here it seals the psalms of praise and turns us toward Bar’chu, the call to prayer itself. Though famous as a mourner’s prayer, the Kaddish names no death: it is everyday Aramaic, at heart a communal yearning for a world made whole.],
)

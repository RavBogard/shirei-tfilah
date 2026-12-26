#import "../../book.typ": *

// ============================================================================
// HADLAKAT NEROT SHEL YOM TOV · festival candle-lighting (RH-CMP-COV-003,
// ruled IN for this printing by RH-CMP-COV-1 — "both nights").
//
// A FUNCTION, called on both nights, so the two settings cannot drift:
//   · Day 1 — called bare, with no #startprayer of its own, inside the evening
//     threshold unit that already exists ("Erev Ma'ariv · The First Evening"),
//     and BEFORE the Kabbalat Shabbat alternate, so that in the years when Day 1
//     falls on Friday night the candles are kindled first.
//   · Day 2 — called under its own #startprayer, in the new Day-2 threshold unit
//     that opens the second evening (Daniel, 2026-07-26, stop-and-ask #1: a new
//     unit mirroring Day 1, rather than a cross-reference back).
// `full-note` carries the teaching footnote on the first night only; the second
// night prints the same blessing without repeating it.
//
// The Hebrew is NOT hand-typed. It is the house's own shipped Shabbat candle
// stanza (content/shabbat/kabbalat-inline.typ, print-locked volume) carried over
// byte-for-byte with the standard festival ending substituted for שֶׁל שַׁבָּת:
//     …לְהַדְלִיק נֵר שֶׁל (שַׁבָּת וְשֶׁל) יוֹם טוֹב.
// Checked equal, under the house normalisations, to the Metsudah festival-eve
// formula. The parenthesised words are the Shabbat insertion, added only when the
// festival falls on Friday night — the same bracketed convention the machzor
// already uses for RH-SHAB-2. RH-1CD-12 (RH-COVERAGE-014): the bracket and its
// instruction are gated on `night`, because the SECOND night can never be erev
// Shabbat — Day 1 falls only Mon/Tue/Thu/Shabbat — so on night 2 both were dead text.
// ============================================================================

#let CANDLE-PRACTICE-NOTE = [On Shabbat we light first and then bless with covered eyes, so the blessing can come "before" a
    flame that is already burning; on a festival, where carrying fire is permitted and only striking
    new fire is not, many keep their eyes open and light from a flame kept burning since before the
    holiday. When the festival falls on Friday night, the words in parentheses gather Shabbat into the
    blessing — and that year the candles are kindled before sunset, as on every Friday. Most follow with #emph[Shehecheyanu] — gratitude for having reached this season at all; it is
    set in full at the Kiddush, on p. #folio-of("ekiddush.kiddush@rh1-maariv"). On the second night the lights are kindled from a flame already burning, and the blessing is said without the Shabbat words.]

#let candle-blessing(full-note: true, night: 1, note: auto) = [
// shb(s) prints s on the FIRST night only — the only night of Rosh Hashanah that can
// be Shabbat (Day 1 falls Mon/Tue/Thu/Shabbat, so night 2 is never erev Shabbat).
#let shb(s) = if night == 1 { s } else { "" }

// R-0803-195 (2026-08-11): head renamed "Kindling" → "Candle Lighting" — WAVE-M1 (M-1).
// R-0803-458(8): the notation note becomes a footnote on the line it describes.
#stanza(condnote: if night == 1 { [When the festival falls on Shabbat, add the words in parentheses.] } else { none }, "Baruch ata Adonai Eloheinu melech ha’olam, asher kid’shanu b’mitzvotav v’tzivanu l’hadlik ner shel " + shb("(Shabbat v’shel) ") + "yom tov.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, אֲשֶׁר קִדְּשָׁנוּ בְּמִצְוֹתָיו וְצִוָּנוּ לְהַדְלִיק נֵר שֶׁל " + shb("(שַׁבָּת וְשֶׁל) ") + "יוֹם טוֹב.")
#if full-note [
  #engn(translates: 2, "Blessed are You, Eternal our God, Source of the universe, who calls us toward holiness as we kindle the lights of " + shb("(Shabbat and of) ") + "the festival day.",
    if note == auto { CANDLE-PRACTICE-NOTE } else { note })
] else [
  #eng(translates: 2, "Blessed are You, Eternal our God, Source of the universe, who calls us toward holiness as we kindle the lights of " + shb("(Shabbat and of) ") + "the festival day.")
]
// R-0803-207 (2026-08-11): with Ma'ariv Day 2 cut, the second night's kindling (which
// this function already renders byte-identically via the `night: 2` call — full-note:
// false, no distinct footnote) is surfaced here as a bracketed rubric rather than lost —
// WAVE-M2H.
// R-0803-471(8): the second-night kindling was said twice on one page — once as an
// unconditional italic instruction (deleted with the rest of that class) and once here as a
// conditional block. It is a fact about how the light is lit, not an instruction to the room,
// and it now lives once, in the footnote above.
]

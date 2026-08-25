#import "../../book.typ": *

// ============================================================================
// PSALM 121:1-2 — MHN's addition to P'sukei D'zimra, R-0803-487(1) / MK-06.
// NEW TO THIS BOOK, and machzor-only: not traditionally part of the verses of
// song, and taken here because Mishkan HaNefesh puts it here. Two verses, set
// between Baruch She'amar and the season's Psalm 27, on the way from the
// blessing of song into the psalms themselves.
//
// HEBREW: MAM (Sefaria, "Miqra according to the Masorah"), Psalms 121:1-2,
// transformed to the house's liturgical-psalm form by
// research/rh-cov-additions-sources/mam_to_house.py — the converter with the two
// destroying rules REMOVED under R-0803-145 (maqaf -> space and qamats-qatan ->
// qamats, both struck 2026-08-07). So ta'amim and meteg are stripped, sof pasuq
// becomes a full stop, the major cantillation divisions (etnachta, ole) become
// commas, the Name is set as the house יְיָ, and THE MAQAF IS KEPT — אֶל־הֶהָרִים
// prints with it. Verified at landing against a fresh fetch: consonantal
// skeleton, nikud and every codepoint identical to the payload's stated line,
// both verses. A converter's fixture is verified against its SOURCE.
//
// THE TRANSLITERATIONS AND THE ENGLISH ARE COMPOSED — four lines, all four on
// Daniel's veto register (R-0803-487(4)). Tanakh register is literal (charter
// §I.1) with the Name overlay: running biblical prose whose subject is the Name
// takes "the Eternal" by the seat rule (R-0803-410). No "Lord", no monarchic
// framing, one em-dash and no pileup. Transliteration follows the house scheme —
// ’ for shva and for the glottal seam, maqaf rendered as a space (el heharim) —
// exactly as hodu-davids-song and psalm-150 do.
//
// DELIBERATELY ABSENT, each for a reason:
//   * no `label:` on either stanza — the unit title already carries the citation,
//     and "Psalm 121:1" under a unit called "Psalm 121" is the exact duplication
//     P8 exists to catch (candles-rh.typ:39's class).
//   * no `rubric()` and no `conditional()` — P1 and P6 stay untouched; this wave
//     adds zero of either, and P6's source census must not move by one entry.
//   * no footnote. Composing one is not ordered, and R-0803-488(6) settles the
//     furniture lane without adding an item here.
//   * `stanza`, not `ts` — a psalm verse recited liturgically takes nikud-only
//     Hebrew and the plain Hebrew face, per the rule the weekday Hame'ir's
//     Psalms 104:24 insert already follows (charter §V).
// ============================================================================

#startprayer("Psalm 121", "שִׁיר לַמַּעֲלוֹת", sec: "P’sukei D’zimra", id: "psukei.psalm-121@rh-shacharit")

#stanza("Shir lama’alot, esa einai el heharim, me’ayin yavo ezri.",
  "שִׁיר לַמַּעֲלוֹת, אֶשָּׂא עֵינַי אֶל־הֶהָרִים, מֵאַיִן יָבֹא עֶזְרִי.")
#eng("A song for the ascents. I lift my eyes to the mountains — where will my help come from?")
#stanza("Ezri me’im Adonai, oseh shamayim va’aretz.",
  "עֶזְרִי מֵעִם יְיָ, עֹשֵׂה שָׁמַיִם וָאָרֶץ.")
#eng("My help comes from the Eternal, maker of heaven and earth.")

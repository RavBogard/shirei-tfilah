#import "../../book.typ": *

// ============================================================================
// NEW TO THIS BOOK, and machzor-only: not traditionally part of the verses of
//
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
//
//
// Daniel's veto register (R-0803-487(4)). Tanakh register is literal (charter
// §I.1) with the Name overlay: running biblical prose whose subject is the Name
// takes "the Eternal" by the seat rule (R-0803-410). No "Lord", no monarchic
// framing, one em-dash and no pileup. Transliteration follows the house scheme —
// ’ for shva and for the glottal seam, maqaf rendered as a space (el heharim) —
// exactly as hodu-davids-song and psalm-150 do.
//
// DELIBERATELY ABSENT, each for a reason:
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

// ----------------------------------------------------------------------------
// ----------------------------------------------------------------------------

#stanza("Shir lama’alot, esa einai el heharim, me’ayin yavo ezri. Ezri me’im Adonai, oseh shamayim va’aretz. Al yiten lamot raglecha, al yanum shom’recha. Hineh lo yanum v’lo yishan, shomer Yisra’el. Adonai shom’recha, Adonai tzil’cha al yad y’minecha. Yomam hashemesh lo yakeka, v’yareach balaila. Adonai yishmorcha mikol ra, yishmor et nafshecha. Adonai yishmor tzeit’cha uvoecha, me’ata v’ad olam.",
  "שִׁיר לַמַּעֲלוֹת, אֶשָּׂא עֵינַי אֶל־הֶהָרִים, מֵאַיִן יָבֹא עֶזְרִי. עֶזְרִי מֵעִם יְיָ, עֹשֵׂה שָׁמַיִם וָאָרֶץ. אַל־יִתֵּן לַמּוֹט רַגְלֶךָ, אַל־יָנוּם שֹׁמְרֶךָ. הִנֵּה לֹא־יָנוּם וְלֹא יִישָׁן, שׁוֹמֵר יִשְׂרָאֵל. יְיָ שֹׁמְרֶךָ, יְיָ צִלְּךָ עַל־יַד יְמִינֶךָ. יוֹמָם הַשֶּׁמֶשׁ לֹא־יַכֶּכָּה, וְיָרֵחַ בַּלָּיְלָה. יְיָ יִשְׁמׇרְךָ מִכׇּל־רָע, יִשְׁמֹר אֶת־נַפְשֶׁךָ. יְיָ יִשְׁמׇר־צֵאתְךָ וּבוֹאֶךָ, מֵעַתָּה וְעַד־עוֹלָם.")
#eng(translates: 1, "A song for the ascents. I lift my eyes to the mountains — where will my help come from? My help comes from the Eternal, maker of heaven and earth. HaShem will not let your foot give way; the One who guards you does not slumber. The Guardian of Israel neither slumbers nor sleeps. The Eternal is your keeper, the Eternal is your shade at your right hand. By day the sun will not strike you, nor the moon by night. The Eternal will guard you from all harm — will guard your life. The Eternal will guard your going out and your coming in, from now and forever.")

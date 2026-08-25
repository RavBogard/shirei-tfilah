#import "../../book.typ": *

// ============================================================================
// HaMelech — THE RH-SPECIFIC CAPSTONE OF THE VERSES OF SONG.
// The shared morning front (Tallit · Awakening · P'sukei D'zimra) is now wired
// as verbatim reuse of content/shared/{tallit,awakening,psukei-reserve}.typ
// (promoted 72ea64c; the same source Shacharit uses — cannot drift). HaMelech is
// the one RH-specific transformation: the reader lifts a single word out of
// Shochein Ad — which the congregation has just sung in P'sukei — into the
// coronation entrance. R-0803-130 seats it where the RH morning node order
// witnesses it: after Shochein Ad and BEFORE Yishtabach, which seals P'sukei
// last (2026-07-19, Code, HANDOFF-MACHZOR-DRAFTING Wave 0/1; reseated 2026-08-05).
// Rendered in full from spec-sovereignty-cluster §1; RH-DEF-1a bridge (Uvmak'halot).
// ============================================================================

// =========================== HaMelech (RH-specific) ===========================
// ============================================================================
// R-0803-489(2) / MK-25: SPLIT INTO TWO FUNCTIONS, bytes MOVED, no string retyped.
// Mishkan HaNefesh files B'fi y'sharim under YISHTABACH; we print it inside HaMelech.
// The PRINTED SEQUENCE IS IDENTICAL EITHER WAY — HaMelech's line, then the Shochein Ad
// verse and B'fi y'sharim, then Uvmak'halot, then Yishtabach's opening words. What
// attribution depends on is where the YISHTABACH HEADER falls: today after the run-in, and
// per R-0803-489(2) before it. So the header moves, and not one word does.
//
// MK-04 STAYS WITHDRAWN. The Hebrew still comes from this file's own literals in the
// HaMelech recension (titromam · titbarach · titkadash · tit'halal); nothing is hoisted out
// of psukei-reserve.typ's shochein-ad, and no second copy of the line exists in either
// volume. The draft's hoist would have printed it twice, in two verb orders, two pages
// apart.
//
// TWO CONSEQUENCES, both seat changes with NO WORD CHANGED, both on the veto register:
//   (a) HaMelech's first English moves up under its own Hebrew — the interleave: true idiom
//       this volume already uses at Baruch She'amar, Ahavah Rabbah, Emet v'Yatziv and Mi
//       Chamocha, so it reads as the book's own convention rather than a new one.
//   (b) the engn that teaches haMelech yoshev now prints under the Yishtabach header,
//       within a page of the word it explains.
//
// MK-08 IS ZERO EDITS AND IS RECORDED AS A LANDED OP: HaEl b'taatzumot uzecha is ABSENT
// from this file and from the tree, and R-0803-489(1) rules that it is NOT ADDED. Our own
// runway stands. The plan's "ours, cut" row for that clause is recorded as factually wrong
// about our tree — the clause never printed in it. The omission rides the veto register.
// ============================================================================
// R-0803-511 (Daniel, 2026-08-24, READ-WAVE-2): HAMELECH INTEGRATES INTO YISHTABACH.
// R-0803-489(2)/MK-25 above moved the run-in under Yishtabach's header by passing it as
// that unit's `prelude:`; this ruling sends the entrance the same way. The printed
// sequence is UNCHANGED -- HaMelech's line and its English, then Shochein Ad and B'fi
// y'sharim, then Uvmak'halot, then Yishtabach's opening words -- and the one thing that
// goes is this unit's own bold heading, with its id, its rail entry, its manifest row,
// its _spread key and its caption key. No own heading, no own unit; the words do not move.
#let hamelech-entrance() = [
#stanza("HaMelech — yoshev al kise ram v’nisa.",
  "הַמֶּלֶךְ יוֹשֵׁב עַל כִּסֵּא רָם וְנִשָּׂא.")
#eng("The Sovereign sits — on a high and lofty throne.")
]

#let hamelech-runin() = [
#stanza("Shochein ad marom v’kadosh sh’mo. V’chatuv: ran’nu tzadikim ba’Adonai, laysharim nava t’hila. B’fi y’sharim titromam, uvdivrei tzadikim titbarach, uvilshon chasidim titkadash, uvkerev k’doshim tit’halal.",
  "שׁוֹכֵן עַד מָרוֹם וְקָדוֹשׁ שְׁמוֹ. וְכָתוּב רַנְּנוּ צַדִּיקִים בַּיְיָ, לַיְשָׁרִים נָאוָה תְהִלָּה. בְּפִי יְשָׁרִים תִּתְרוֹמָם, וּבְדִבְרֵי צַדִּיקִים תִּתְבָּרַךְ, וּבִלְשׁוֹן חֲסִידִים תִּתְקַדָּשׁ, וּבְקֶרֶב קְדוֹשִׁים תִּתְהַלָּל.")
#stanza("Uvmakhalot riv’vot am’cha beit Yisra’el, b’rina yitpa’ar shimcha malkeinu b’chol dor vador.",
  "וּבְמַקְהֲלוֹת רִבְבוֹת עַמְּךָ בֵּית יִשְׂרָאֵל, בְּרִנָּה יִתְפָּאַר שִׁמְךָ מַלְכֵּנוּ בְּכָל דּוֹר וָדוֹר.")
#engn("The One dwells forever, exalted and holy is that name. And it is written: sing out, you just ones, to the One — praise is fitting on the lips of the upright. On the mouth of the upright You are lifted up, in the words of the just You are blessed, on the tongue of the faithful You are made holy, and in the midst of the holy You are praised.",
  [On an ordinary Shabbat this sentence of the morning praise reads _hamelech hayoshev al kisei
  ram v'nisa_ — "the Sovereign who sits enthroned, high and lifted up" (Isaiah 6:1's throne-vision,
  the same chapter whose _kadosh, kadosh, kadosh_ we reach minutes later in the K'dushah). On the
  Days of Awe one syllable falls away: _haMelech yoshev_ — the Sovereign _sits_, present tense,
  right now — and the leader begins the High Holy Day morning on that word. Sung, by custom, as
  the reader walks in from the back of the room.])
#eng("And in the great gatherings of Your people, the house of Israel, in song Your Name is glorified, our Sovereign, in every generation.")
]

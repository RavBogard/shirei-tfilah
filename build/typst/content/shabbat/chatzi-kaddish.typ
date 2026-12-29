#import "../../book.typ": *

// ===================== CHATZI KADDISH (Friday night, printed twice) =====================
#let chatzi-kaddish(sec: none, id: none, note-key: none, leader-gloss: false, gold-answers: false, k: 0.92, gap: 8pt, footnote) = [
#startprayer("Chatzi Kaddish", "חֲצִי קַדִּישׁ", sec: sec, newpage: true, id: id)
#fit(k, gap: gap)[
#if gold-answers { answers-cue(); v(3.5pt) }
#answers(k: k, on: gold-answers)[#stanza(label: if leader-gloss { "Shaliach tzibur · Leader" } else { "Shaliach tzibur" }, answers-say("Yitgadal v’yitkadash sh’meh raba. (Amen.) B’alma di v’ra chir’uteh, v’yamlich malchuteh b’chayeichon uvyomeichon uvchayei d’chol beit Yisra’el, ba’agala uvizman kariv, v’imru: Amen.", on: gold-answers),
  answers-say("יִתְגַּדַּל וְיִתְקַדַּשׁ שְׁמֵהּ רַבָּא. (אָמֵן.) בְּעָלְמָא דִּי־בְרָא כִרְעוּתֵהּ וְיַמְלִיךְ מַלְכוּתֵהּ בְּחַיֵּיכוֹן וּבְיוֹמֵיכוֹן וּבְחַיֵּי דְכָל־בֵּית יִשְׂרָאֵל בַּעֲגָלָא וּבִזְמַן קָרִיב וְאִמְרוּ אָמֵן.", on: gold-answers), rows: if gold-answers { ((4, 1, 4, 2, 2, 4, 3, 2), (4, 1, 3, 2, 2, 3, 3, 2)) } else { none })]
#if gold-answers and not LPMODE { v(3.5pt) }
#answers(all: true, on: gold-answers)[#stanza("Y’he sh’meh raba m’varach l’alam ul’almei almaya.",
  "יְהֵא שְׁמֵהּ רַבָּא מְבָרַךְ לְעָלַם וּלְעָלְמֵי עָלְמַיָּא.", label: "All", rows: if gold-answers { ((4, 3), (4, 3)) } else { none })]
#if gold-answers and not LPMODE { v(3.5pt) }
#answers(k: k, on: gold-answers)[#stanza(label: "Shaliach tzibur", "Yitbarach v’yishtabach v’yitpa’ar v’yitromam v’yitnase v’yit’hadar v’yit’aleh v’yit’halal sh’meh d’kudsha b’rich hu, l’eila min kol birchata v’shirata, tushb’chata v’nechamata da’amiran b’alma, v’imru: Amen.",
  "יִתְבָּרַךְ וְיִשְׁתַּבַּח וְיִתְפָּאַר וְיִתְרוֹמַם וְיִתְנַשֵּׂא וְיִתְהַדָּר וְיִתְעַלֶּה וְיִתְהַלָּל שְׁמֵהּ דְקוּדְשָׁא בְּרִיךְ הוּא לְעֵלָּא מִן־כָּל־בִּרְכָתָא וְשִׁירָתָא תֻּשְׁבְּחָתָא וְנֶחָמָתָא דַּאֲמִירָן בְּעָלְמָא וְאִמְרוּ אָמֵן.",
  note: tendays-leila-note("לְעֵלָּא וּלְעֵלָּא מִכָּל"), note-at: ("l’eila", "לְעֵלָּא", note-key),
  rows: if gold-answers { ((2, 3, 3, 4, 5, 2, 4), (2, 3, 3, 4, 3, 2, 4)) } else { none })]
#if gold-answers and not LPMODE { v(3.5pt) }
#eng(translates: 1, "May the great Name be made great and holy in the world that was created by divine will. May a world made whole take hold in your lifetime and in your days and in the life of all the house of Israel, swiftly and soon, and say: Amen.")
#engn(translates: (2, 3), "May the great Name be blessed forever and to all eternity. Blessed and praised, glorified and exalted, raised and honored, uplifted and celebrated be the Name of the Holy One of blessing, far beyond any blessing or song, any praise or consolation that can be spoken in the world, and say: Amen.",
  footnote)
]
]

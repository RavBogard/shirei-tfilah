#import "../../book.typ": *
// ===================== ANA B’KOACH =====================
// Verse structure (Daniel, 2026-07-08): the seven-line acrostic is set as
// paired verses — lines 1+2, 3+4, 5+6 — with line 7 folded into the whispered
// "Baruch shem" coda as the closing verse. Pairing also compacts the unit onto
// one folio, which pulls L'cha Dodi's Hebrew onto a single open spread.
#startprayer("Ana B’koach", "אָנָּא בְּכֹחַ", id: "kabbalat.ana-bkoach@shabbat-maariv")
#fit(1.0, gap: 6pt)[
#stanza("Ana b’koach g’dulat y’mincha tatir tz’rura. Kabel rinat am’cha, sag’veinu, tahareinu, nora.",
  "אָנָּא בְּכֹחַ גְּדֻלַּת יְמִינְךָ תַּתִּיר צְרוּרָה. קַבֵּל רִנַּת עַמְּךָ, שַׂגְּבֵנוּ, טַהֲרֵנוּ, נוֹרָא.", rows: ((4, 2, 3, 3), (4, 2, 3, 3)))
#v(5pt)
#stanza("Na gibor, dor’shei yichudcha k’vavat shomrem. Barchem, taharem, rachamem, tzidkatcha tamid gomlem.",
  "נָא גִבּוֹר, דּוֹרְשֵׁי יִחוּדְךָ כְּבָבַת שָׁמְרֵם. בָּרְכֵם, טַהֲרֵם, רַחֲמֵם, צִדְקָתְךָ תָּמִיד גָּמְלֵם.", rows: ((4, 2, 3, 3), (4, 2, 3, 3)))
#v(5pt)
#stanza("Chasin kadosh, b’rov tuvcha nahel adatecha. Yachid ge’eh, l’am’cha p’neh, zoch’rei k’dushatecha.",
  "חֲסִין קָדוֹשׁ, בְּרֹב טוּבְךָ נַהֵל עֲדָתֶךָ. יָחִיד גֵּאֶה, לְעַמְּךָ פְּנֵה, זוֹכְרֵי קְדֻשָּׁתֶךָ.", rows: ((4, 2, 4, 2), (4, 2, 4, 2)))

#v(5pt)
#stanza("Shav’ateinu kabel ushma tza’akateinu, yode’a ta’alumot.",
  "שַׁוְעָתֵנוּ קַבֵּל וּשְׁמַע צַעֲקָתֵנוּ, יוֹדֵעַ תַּעֲלוּמוֹת.", rows: ((3, 3), (3, 3)))
#v(2pt)
#[#show text: set text(fill: MUT)
#stanza("Baruch shem k’vod malchuto l’olam va’ed.", "בָּרוּךְ שֵׁם כְּבוֹד מַלְכוּתוֹ לְעוֹלָם וָעֶד.", rows: ((4, 2), (4, 2)))]
#v(5pt)
#eng(translates: 1, "Please, by the great strength of Your right hand, set the bound ones free. Receive the glad song of Your people; lift us, purify us, Awesome One.")
#eng(translates: 2, "Please, Mighty One, guard those who seek Your oneness like the pupil of an eye. Bless them, purify them, show them compassion; let Your justice always be their reward.")
#eng(translates: 3, "Mighty and holy One, in Your abundant goodness, guide Your community. You who are one and exalted, turn toward Your people, those who call Your holiness to mind.")
#engn(translates: (4, 5), "Accept our cry and hear our plea, You who know all that is hidden. Blessed is the Name of God’s glorious reign, forever and ever.",
  [The poem has seven verses of six words each. Kabbalists, Jewish mystics, read the forty-two initial letters as a forty-two-letter Name of God. The poem is traditionally attributed to the first-century sage Nechunya ben HaKanah. The verses are followed by #emph[Baruch shem], the response said quietly after the Sh’ma (p. #folio-of("shma.the-shma@shabbat-maariv")).])
]

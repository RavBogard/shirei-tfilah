#import "../../book.typ": *

// ============================================================================
// UN'TANEH TOKEF (spec-untaneh-tokef.md, QS-RH-B). Placement: the Kedushah of
// the reader's repetition, its traditional silluk home (RQ3). Rendered here
// after the silent Amidah as the repetition's still center. Hebrew: Koren/
// Goldschmidt via sources/3-06 (no Tetragrammaton to normalize). Decree framed
// as human-vulnerability. The turn is NO LONGER "avert the evil decree":
// R-0803-444(1) VACATES RH-1B2-1 and the RULINGS-STAGED RQ3-turn record it restored,
// and the hinge now reads "intentional change ... communal reflection ... acts of
// economic justice: what they change is us, and through us, the world" -- Daniel's
// own triplet. What the decree does is no longer averted; what changes is us.
// The four ruled footnotes (theological-honest · pastoral · how-you-meet-it ·
// historical) are folded into the two teaching notes for this first draft.
// ============================================================================

#startprayer("Un’taneh Tokef", "וּנְתַנֶּה תֹּקֶף", sec: "The Amidah", id: "amidah.untaneh-tokef@rh-shacharit")

#stanza("Un’taneh tokef k’dushat hayom, ki hu nora v’ayom, uvo tinasei malchutecha, v’yikon b’chesed kisecha, v’teshev alav be’emet.",
  "וּנְתַנֶּה תֹּקֶף קְדֻשַּׁת הַיּוֹם כִּי הוּא נוֹרָא וְאָיֹם וּבוֹ תִּנָּשֵׂא מַלְכוּתֶךָ וְיִכּוֹן בְּחֶסֶד כִּסְאֶךָ וְתֵשֵׁב עָלָיו בֶּאֱמֶת")
#engn("Let us tell the sheer power of this day’s holiness — how full of awe and dread it is. On this day what is beyond us comes into view: founded in love, and settled in truth.",
  [Un’taneh Tokef is not a free-standing prayer but the last and longest of the piyyutim that carry the morning Amidah into the K’dushah — which is why it ends where kadosh, kadosh, kadosh begins.])

#stanza("Emet ki ata hu dayan umochiach v’yodea va’ed, v’chotev v’chotem v’sofer umoneh, v’tizkor kol hanishkachot, v’tiftach et sefer hazichronot, ume’elav yikarei, v’chotam yad kol adam bo.",
  "אֱמֶת כִּי אַתָּה הוּא דַּיָּן וּמוֹכִיחַ וְיוֹדֵעַ וָעֵד וְכוֹתֵב וְחוֹתֵם וְסוֹפֵר וּמוֹנֶה וְתִזְכֹּר כָּל הַנִּשְׁכָּחוֹת וְתִפְתַּח אֶת סֵפֶר הַזִּכְרוֹנוֹת וּמֵאֵלָיו יִקָּרֵא וְחוֹתָם יַד כָּל אָדָם בּוֹ")
#eng("True — nothing is hidden and nothing is lost: all of it known, all of it witnessed, written and sealed, counted and reckoned; even what we had forgotten is remembered. The book of remembrance opens — and it reads itself, for every human hand has signed it.")

#stanza("Uvshofar gadol yitaka, v’kol d’mama daka yishama, umal’achim yechafezun, v’chil ur’ada yochezun, v’yomru: hineh yom hadin, lifkod al tz’va marom badin, ki lo yizku v’einecha badin. V’chol ba’ei olam ya’avrun l’fanecha kivnei maron. K’vakarat ro’eh edro, ma’avir tzono tachat shivto, ken ta’avir v’tispor v’timneh, v’tifkod nefesh kol chai, v’tachtoch kitzba l’chol b’riya, v’tichtov et g’zar dinam.",
  "וּבְשׁוֹפָר גָּדוֹל יִתָּקַע וְקוֹל דְּמָמָה דַקָּה יִשָּׁמַע וּמַלְאָכִים יֵחָפֵזוּן וְחִיל וּרְעָדָה יֹאחֵזוּן וְיֹאמְרוּ הִנֵּה יוֹם הַדִּין לִפְקֹד עַל צְבָא מָרוֹם בַּדִּין כִּי לֹא יִזְכּוּ בְעֵינֶיךָ בַּדִּין וְכָל בָּאֵי עוֹלָם יַעַבְרוּן לְפָנֶיךָ כִּבְנֵי מָרוֹן כְּבַקָּרַת רוֹעֶה עֶדְרוֹ מַעֲבִיר צֹאנוֹ תַּחַת שִׁבְטוֹ כֵּן תַּעֲבִיר וְתִסְפֹּר וְתִמְנֶה וְתִפְקֹד נֶפֶשׁ כָּל חָי וְתַחְתֹּךְ קִצְבָה לְכָל בְּרִיָּה וְתִכְתֹּב אֶת גְּזַר דִּינָם")
#eng("A great shofar sounds — and a thin, whispering silence is heard. The angels rush, gripped by trembling and dread, and cry: here it is, the day of reckoning — to call even the hosts of heaven to account, for they are not innocent in Your eyes. Every being who enters the world passes before You like a flock, one by one. As a shepherd counts the flock, each one passing under the staff, so we pass before You — and You count, and number, and take account of every living soul, mark out the measure of each life, and write out their decree.")

// R-0803-201 (2026-08-11): Daniel ruled the opening sentence — "B'Rosh Hashanah yikatevun, uvyom
// tzom Kippur yechatemun." — gold + bold. The former single stanza is SPLIT at that sentence
// boundary: translit + Hebrew of the first sentence move into their own stanza (gold: true, both
// columns wrapped text(fill:GOLDD, weight:"bold") — the K'dushah-pillar content pattern, book.typ
// stanza() accepts content); the remainder keeps the shipped rendering and its engn unchanged.
// Bytes MOVED, not retyped — the concatenation of the two stanzas' strings (single joining space
// restored) equals the originals byte-for-byte. COMPACTION guard (2026-08-10 note above): the
// split adds at most one physical line; Un'taneh Tokef verified still ≤4 pages — WAVE-SH.
// R-0803-243.1, re-applied under R-0803-298: from here to the climax the passage leaves the
// grid. The two strings below are the SAME strings the grid printed — unchanged, unsplit in
// the source — and book.typ's mi-clauses() breaks them at their own commas and stops at
// compile time. The transliteration stands alone on the verso and the Hebrew alone on the
// facing recto, both at full page measure. R-0803-201's gold-and-bold opening sentence keeps
// its colour and leads both. The companion words ride above the climax on each side.
// R-0803-485(3) once moved the display's own translation and its companions footnote, with
// Ki k'shimcha and its English, above the forced break to fill the page this passage left
// blank. R-0803-494(1) REVERTED that fill: those three blocks are back in their traditional
// seats AFTER the mi-he recto, and Un'taneh Tokef's received order is restored. The forced
// break stays, and so does P2's ruled exception to it. The leaf parity now places before
// this display is RULED PAPER under R-0803-494(2) -- deliberate breathing room, the one
// named exception to R-0803-485(1). NO FUTURE WAVE RE-TUNES THIS LEAF.
#let UT-GOLD-TR = "B’Rosh Hashanah yikatevun, uvyom tzom Kippur yechatemun."
#let UT-GOLD-HE = "בְּרֹאשׁ הַשָּׁנָה יִכָּתֵבוּן, וּבְיוֹם צוֹם כִּפּוּר יֵחָתֵמוּן."
#let UT-TR = "Kama ya’avrun, v’chama yibare’un. Mi yichyeh, umi yamut. Mi v’kitzo, umi lo b’kitzo. Mi vamayim, umi va’esh, mi vacherev, umi vachaya, mi vara’av, umi vatzama, mi vara’ash, umi vamagefa, mi vachanika, umi vaskila. Mi yanuach, umi yanua, mi yishakeit, umi yitaref, mi yishalev, umi yityasar, mi ya’ani, umi ya’ashir, mi yushpal, umi yarum. Ut’shuva ut’fila utz’daka ma’avirin et ro’a hag’zera."
#let UT-HE = "כַּמָּה יַעַבְרוּן, וְכַמָּה יִבָּרֵאוּן, מִי יִחְיֶה, וּמִי יָמוּת, מִי בְקִצּוֹ, וּמִי לֹא בְקִצּוֹ, מִי בַמַּיִם, וּמִי בָאֵשׁ, מִי בַחֶרֶב, וּמִי בַחַיָּה, מִי בָרָעָב, וּמִי בַצָּמָא, מִי בָרַעַשׁ, וּמִי בַמַּגֵּפָה, מִי בַחֲנִיקָה, וּמִי בַסְּקִילָה, מִי יָנוּחַ, וּמִי יָנוּעַ, מִי יִשָּׁקֵט, וּמִי יִטָּרֵף, מִי יִשָּׁלֵו, וּמִי יִתְיַסָּר, מִי יַעֲנִי, וּמִי יַעֲשִׁיר, מִי יֻשְׁפַּל, וּמִי יָרוּם. וּתְשׁוּבָה וּתְפִלָּה וּצְדָקָה מַעֲבִירִין אֶת רֹעַ הַגְּזֵרָה."
#let UT-COMPANIONS = [tzom · kol · mamon]
// the feed still receives exactly the two stanzas it always did, so the extractor, the
// content floor and the scaffold scan see no change from a layout ruling.
#feed-mark((type:"stanza", tr:UT-GOLD-TR, he:UT-GOLD-HE, label:none, gold:true, sung:false))
#feed-mark((type:"stanza", tr:UT-TR, he:UT-HE, label:none, gold:false, sung:false))

// R-0803-458(2): the silence mark is seated on the climax's own opening line, both sides.
#let UT-RIT = ritmarks([some let the room fall silent here])
#pagebreak(to:"even")
#mi-tr(UT-GOLD-TR, gold: true, ritmark: UT-RIT.at(0))
#v(4pt)
#mi-tr(UT-TR, companions: UT-COMPANIONS)

#pagebreak()
#mi-he(UT-GOLD-HE, gold: true, size: 15pt, ritmark: UT-RIT.at(1))
#v(5pt)
#mi-he(UT-HE, companions: UT-COMPANIONS)

#engn("On Rosh Hashanah it is written, and on the fast of Yom Kippur it is sealed: how many will pass, and how many be born; who will live and who will die; who in their time, and who before it; who by water and who by fire, who by sword and who by beast, who by hunger and who by thirst, who by earthquake and who by plague, who by choking and who by stoning; who will rest and who will wander, who will be at peace and who will be torn, who will be calm and who will be tormented, who will be poor and who will be rich, who will be brought low and who will be raised up. — And intentional change, and communal reflection, and acts of economic justice: what they change is us, and through us, the world.",
  [Above the three words, tradition writes their companions in the margin — _tzom_ (fasting),
  _kol_ (voice), _mamon_ (giving): the body, the breath, and the open hand, each a way to turn.
  This is not a claim that God keeps a ledger of who dies by fire and who by water — it is the
  liturgy refusing to let us look away, for one hour a year, from the plain fact that we do not
  know how much time we have. What the prayer cannot promise is _whether_; what it insists we can
  still shape is _how_ — how we turn, how we reach for one another, how we live inside a year whose
  ending we cannot see.])

#stanza("Ki k’shimcha ken t’hilatecha, kasheh lich’os v’noach lirtzot, ki lo tachpotz b’mot hameit, ki im b’shuvo midarko v’chaya, v’ad yom moto t’chakeh lo, im yashuv miyad t’kablo. Ki ata hu yotz’ram v’yodea yitzram, ki hem basar vadam.",
  "כִּי כְּשִׁמְךָ כֵּן תְּהִלָּתֶךָ, קָשֶׁה לִכְעוֹס וְנוֹחַ לִרְצוֹת, כִּי לֹא תַחְפֹּץ בְּמוֹת הַמֵּת, כִּי אִם בְּשׁוּבוֹ מִדַּרְכּוֹ וְחָיָה, וְעַד יוֹם מוֹתוֹ תְּחַכֶּה לוֹ, אִם יָשׁוּב מִיַּד תְּקַבְּלוֹ. כִּי אַתָּה הוּא יוֹצְרָם וְיוֹדֵעַ יִצְרָם, כִּי הֵם בָּשָׂר וָדָם.")
#eng("For as Your Name is, so is Your praise — slow to anger and easily reconciled; for You do not want the death of anyone who dies, but that they turn from their way and live. To the very last day You wait for them; the moment they turn, You welcome them back. For You are the one who formed them, and You know what they are made of — that they are flesh and blood.")

#stanza("Adam y’sodo me’afar v’sofo le’afar. B’nafsho yavi lachmo. Mashul k’cheres hanishbar, k’chatzir yavesh, uch’tzitz novel, k’tzel over, uch’anan kala, uch’ruach noshavet, uch’avak porei’ach, v’chachalom ya’uf. V’ata hu melech El chai v’kayam.",
  "אָדָם יְסוֹדוֹ מֵעָפָר וְסוֹפוֹ לֶעָפָר. בְּנַפְשׁוֹ יָבִיא לַחְמוֹ. מָשׁוּל כְּחֶרֶס הַנִּשְׁבָּר, כְּחָצִיר יָבֵשׁ, וּכְצִיץ נוֹבֵל, כְּצֵל עוֹבֵר, וּכְעָנָן כָּלָה, וּכְרוּחַ נוֹשָׁבֶת, וּכְאָבָק פּוֹרֵחַ, וְכַחֲלוֹם יָעוּף. וְאַתָּה הוּא מֶלֶךְ אֵל חַי וְקַיָּם.")
// R-0803-132 (MZ-203, option B2): the closing English carries footnote
// marker 2, whose entry does not fit in this page's notes area and split
// across the leaf. Send the English and its note to the next page together;
// the Hebrew/translit stanza above stays put. Layout-only, no text changed.
// COMPACTION (2026-08-10): at the wave's type sizes this forced break now
// pushes Un'taneh Tokef to 5 physical pages (must be <=4). Removed --
// natural reflow keeps this paragraph and its footnote on the same page
// as the preceding stanza; no overlap at 150dpi verification.
#engn("A human being: dust at the start, dust at the end — spending a life just to bring home bread. Like a broken shard, like withering grass and a fading flower, a passing shadow, a vanishing cloud, a gust of wind, a scatter of dust, a dream that flies off. — And You: the living and enduring God, being that is always becoming.",
  [The poem sets our fragility against the one thing that endures, and rises straight into the
  K’dushah — from _we are a passing shadow_ to _holy, holy, holy_. If you are reading this in grief,
  or in fear for someone you love: it does not mean to frighten you. Its whole purpose is to return
  us to the worth of a single life. Tradition tells that Rabbi Amnon of Mainz composed it as he was
  dying, martyred for his faith — a legend, and a powerful one; the poem is in fact older still,
  found in the Cairo Genizah generations before Amnon's story was told.])

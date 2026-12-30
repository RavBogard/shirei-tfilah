#import "../../book.typ": *

// ===================== EMET V’EMUNAH → MI CHAMOCHA =====================
#startprayer("Emet v’Emunah", "אֱמֶת וֶאֱמוּנָה", sec: "Sh’ma & Its Blessings", id: "shma.emet-vemunah@shabbat-maariv")
#fit(0.88)[
#stanza("Emet v’emuna kol zot v’kayam aleinu, ki hu Adonai Eloheinu v’ein zulato, va’anachnu Yisra’el amo. Hapodeinu miyad m’lachim, malkeinu hago’aleinu mikaf kol he’aritzim.",
  "אֱמֶת וֶאֱמוּנָה כָּל־זֹאת וְקַיָּם עָלֵינוּ כִּי הוּא יְיָ אֱלֹהֵינוּ וְאֵין זוּלָתוֹ וַאֲנַחְנוּ יִשְׂרָאֵל עַמּוֹ. הַפּוֹדֵנוּ מִיַּד מְלָכִים מַלְכֵּנוּ הַגּוֹאֲלֵנוּ מִכַּף כָּל־הֶעָרִיצִים.")
#stanza("Ha’oseh g’dolot ad ein cheker, v’nifla’ot ad ein mispar. Hasam nafsheinu bachayim, v’lo natan lamot ragleinu. Ha’oseh lanu nisim b’Far’o, otot umoftim b’admat b’nei Cham, vayotze et amo Yisra’el mitocham l’cherut olam.",
  "הָעֹשֶׂה גְדוֹלוֹת עַד־אֵין חֵקֶר וְנִפְלָאוֹת עַד־אֵין מִסְפָּר. הַשָּׂם נַפְשֵׁנוּ בַּחַיִּים וְלֹא־נָתַן לַמּוֹט רַגְלֵנוּ. הָעֹשֶׂה לָּנוּ נִסִּים בְּפַרְעֹה, אוֹתוֹת וּמוֹפְתִים בְּאַדְמַת בְּנֵי חָם, וַיּוֹצֵא אֶת־עַמּוֹ יִשְׂרָאֵל מִתּוֹכָם לְחֵרוּת עוֹלָם.")
#stanza("Hama’avir banav bein gizrei yam suf. V’ra’u vanav g’vurato, shib’chu v’hodu lishmo, umalchuto v’ratzon kib’lu aleihem. Moshe uMiryam uvnei Yisra’el l’cha anu shira b’simcha raba, v’amru chulam:",
  "הַמַּעֲבִיר בָּנָיו בֵּין גִּזְרֵי יַם סוּף. וְרָאוּ בָנָיו גְּבוּרָתוֹ, שִׁבְּחוּ וְהוֹדוּ לִשְׁמוֹ, וּמַלְכוּתוֹ בְרָצוֹן קִבְּלוּ עֲלֵיהֶם. מֹשֶׁה וּמִרְיָם וּבְנֵי יִשְׂרָאֵל לְךָ עָנוּ שִׁירָה בְּשִׂמְחָה רַבָּה, וְאָמְרוּ כֻלָּם:")
#eng("All this we hold true and faithful, binding upon us: there are no gods other than You above us, and we are Your people. May we be redeemed from the hand of kings; may we be freed from the grasp of every tyrant.")
#eng("You do great things beyond all searching, wonders beyond number. Keep our souls among the living, and do not let our feet give way. In Egypt You worked signs and wonders for us before Pharaoh and led Your people Israel out into lasting freedom.")
#eng(translates: 3, "You led us through the parted sea. Beholding Your power, we praised and gave thanks, and willingly took Your sovereignty upon ourselves. Moses and Miriam and the children of Israel sang to You in great joy, and all of them said:")
#submark("Mi Chamocha", id: "shma.mi-chamocha@shabbat-maariv")
#fit(0.98)[
// R-0803-472(6): the Song at the Sea is one display group — the Mi Chamocha verse, the
// Malchut'cha verse, Adonai yimloch and their translations. Bound, it is taller than any
// page-tail, so it moves whole to the next page instead of opening in the last inch of
// this one. This is the convergent form of the rule; see the doctrine note in book.typ.
#dorn()
#v(12pt)
#let sea-verse(n, size, tr, he, en, label: none) = {
  let plain(s) = s.replace("\u{2002}", "").replace("\n", " ")
  dline(trope: true, size: size, label: label, measure: if n == 2 { 100% }, trmeasure: 100%,
    plain(tr), plain(he), display: (tr, he))
  dcenter(width: 100%, eng(translates: n, plain(en), display: en))
}
#sea-verse(1, 17pt,
  "Mi chamocha ba’elim Adonai,\u{2002} mi kamocha ne’dar bakodesh,\nnora t’hilot oseh fele.",
  "מִֽי־כָמֹ֤כָה בָּֽאֵלִם֙ יְיָ֔\u{2002} מִ֥י כָּמֹ֖כָה נֶאְדָּ֣ר בַּקֹּ֑דֶשׁ\nנוֹרָ֥א תְהִלֹּ֖ת עֹ֥שֵׂה פֶֽלֶא׃",
  "Who is like You among the mighty, O Source of freedom?\nWho is like You, glorious in holiness, awesome in praises, working wonders!",
  label: "Mi Chamocha · The Song at the Sea")
#v(7pt)
#sea-verse(2, 15pt,
  "Malchut’cha ra’u vanecha,\u{2002} boke’a yam lifnei Moshe uMiryam,\nzeh Eli anu v’amru:",
  "מַלְכוּתְךָ רָאוּ בָנֶיךָ,\u{2002} בּוֹקֵעַ יָם לִפְנֵי מֹשֶׁה וּמִרְיָם,\nזֶה אֵלִי עָנוּ וְאָמְרוּ:",
  "Your children beheld Your majesty as You split the sea before Moses and Miriam;\n“This is my God!” they answered, and said:")
#v(7pt)
#dline(trope: true, size: 17pt, "Adonai yimloch l’olam va’ed.",
  "יְיָ֥ ׀ יִמְלֹ֖ךְ לְעֹלָ֥ם וָעֶֽד׃")
#dcenter[#eng(translates: 3, "The Eternal will reign forever and ever.")]
#v(1fr)
#keeptail[
#stanza("V’ne’emar: ki fada Adonai et Ya’akov, ug’alo miyad chazak mimenu.",
  "וְנֶאֱמַר כִּי־פָדָה יְיָ אֶת יַעֲקֹב וּגְאָלוֹ מִיַּד חָזָק מִמֶּנּוּ.", rows: ((6, 4), (5, 4)))
#chatimah("Baruch ata Adonai, ga’al Yisra’el.",
  "בָּרוּךְ אַתָּה יְיָ גָּאַל יִשְׂרָאֵל.")
]
#engn-near(translates: (4, 5), "And it is said: the Eternal has redeemed us and freed us from a hand stronger than our own. Blessed are You, Eternal One, who redeemed Israel.",
  [Mi Chamocha comes from the song Israel sang at the Sea of Reeds (Exodus 15:11, 18). Miriam led the women in its refrain (15:20–21), so this book adds her name beside Moses’s. The blessing after the Sh’ma always recalls the Exodus.])
#v(1fr)
]

]
// ===================== HASHKIVENU =====================
// Adapted: the v'haser-satan clause is not printed; malkeinu → shomreinu (Daniel, 2026-07-08). Logged in DECISIONS-LOG.
#startprayer("Hashkivenu", "הַשְׁכִּיבֵנוּ", sec: "Sh’ma & Its Blessings", newpage: true, id: "shma.hashkivenu@shabbat-maariv")
#fit(0.86)[
#stanza("Hashkivenu Adonai Eloheinu l’shalom, v’ha’amideinu shom’reinu l’chayim, ufros aleinu sukat sh’lomecha, v’tak’neinu b’etza tova mil’fanecha, v’hoshi’einu l’ma’an sh’mecha.",
  "הַשְׁכִּיבֵנוּ יְיָ אֱלֹהֵינוּ לְשָׁלוֹם, וְהַעֲמִידֵנוּ שׁוֹמְרֵנוּ לְחַיִּים, וּפְרוֹשׂ עָלֵינוּ סֻכַּת שְׁלוֹמֶךָ, וְתַקְּנֵנוּ בְּעֵצָה טוֹבָה מִלְּפָנֶיךָ, וְהוֹשִׁיעֵנוּ לְמַעַן שְׁמֶךָ.", rows: ((4, 3, 4, 4, 3), (4, 3, 4, 4, 3)))
#stanza("V’hagen ba’adeinu, v’haser me’aleinu oyev, dever v’cherev, v’ra’av v’yagon, uvtzel k’nafecha tastireinu, ki El shom’reinu umatzileinu ata, ki El melech chanun v’rachum ata.",
  "וְהָגֵן בַּעֲדֵנוּ, וְהָסֵר מֵעָלֵינוּ אוֹיֵב, דֶּבֶר וְחֶרֶב, וְרָעָב וְיָגוֹן, וּבְצֵל כְּנָפֶיךָ תַּסְתִּירֵנוּ, כִּי אֵל שׁוֹמְרֵנוּ וּמַצִּילֵנוּ אָתָּה, כִּי אֵל מֶלֶךְ חַנּוּן וְרַחוּם אָתָּה.", rows: ((5, 4, 3, 5, 6), (5, 4, 3, 5, 6)))
#keeptail[
#stanza("Ushmor tzeteinu uvo’einu l’chayim ulshalom me’ata v’ad olam. Ufros aleinu sukat sh’lomecha.",
  "וּשְׁמוֹר צֵאתֵנוּ וּבוֹאֵנוּ לְחַיִּים וּלְשָׁלוֹם מֵעַתָּה וְעַד עוֹלָם. וּפְרוֹשׂ עָלֵינוּ סֻכַּת שְׁלוֹמֶךָ.", rows: ((3, 5, 4), (3, 5, 4)))
#chatimah("Baruch ata Adonai, hapores sukat shalom aleinu v’al kol amo Yisra’el v’al Yerushalayim.",
  "בָּרוּךְ אַתָּה יְיָ, הַפּוֹרֵשׂ סֻכַּת שָׁלוֹם עָלֵינוּ וְעַל כָּל עַמּוֹ יִשְׂרָאֵל וְעַל יְרוּשָׁלָיִם.", rows: ((3, 4, 4, 2), (3, 4, 4, 2)))
]
#eng(translates: 1, "Let us lie down in peace, Eternal our God. Our Guardian, raise us up to life. Spread over us Your shelter of peace; set us right with good counsel, and help us for the sake of Your Name.")
#eng(translates: 2, "Shield us: turn away from us the enemy, plague and sword, famine and grief. Hide us in the shadow of Your wings, for You are the One who guards and rescues us: God, gracious and compassionate.")
#engn(translates: (3, 4), "Watch over our going out and our coming in, for life and for peace, now and forever. Spread over us Your shelter of peace. Blessed are You, Eternal One, who spreads a shelter of peace over us, over all Your people Israel, and over Yerushalayim.",
  [On weeknights this blessing ends by calling God the guardian of Israel. On Shabbat it ends with the #emph[sukat shalom], the shelter of peace, because Shabbat itself guards (Tur, a medieval code of Jewish law, Orach Chayim 267).])
]

// ===================== V’SHAMRU =====================
#startprayer("V’shamru", "וְשָׁמְרוּ", sec: "Sh’ma & Its Blessings", newpage: true, id: "shma.vshamru@shabbat-maariv")
#fit(1.0, gap: 12pt)[
#v(0.5fr)
#ts("V’shamru v’nei Yisra’el et haShabbat, la’asot et haShabbat l’dorotam b’rit olam.",
  "וְשָׁמְר֥וּ בְנֵֽי־יִשְׂרָאֵ֖ל אֶת־הַשַּׁבָּ֑ת לַעֲשׂ֧וֹת אֶת־הַשַּׁבָּ֛ת לְדֹרֹתָ֖ם בְּרִ֥ית עוֹלָֽם׃", rows: ((3, 2, 3, 3), (2, 1, 2, 3)))
#ts("Beini uvein b’nei Yisra’el ot hi l’olam,",
  "בֵּינִ֗י וּבֵין֙ בְּנֵ֣י יִשְׂרָאֵ֔ל א֥וֹת הִ֖וא לְעֹלָ֑ם", rows: ((4, 3), (4, 3)))
#ts("ki sheshet yamim asa Adonai et hashamayim v’et ha’aretz,",
  "כִּי־שֵׁ֣שֶׁת יָמִ֗ים עָשָׂ֤ה יְיָ֙ אֶת־הַשָּׁמַ֣יִם וְאֶת־הָאָ֔רֶץ", rows: ((3, 2, 4), (2, 2, 2)))
#ts("uvayom hash’vi’i shavat vayinafash.",
  "וּבַיּוֹם֙ הַשְּׁבִיעִ֔י שָׁבַ֖ת וַיִּנָּפַֽשׁ׃", rows: ((2, 2), (2, 2)))
#v(0.6fr)
#eng(translates: 1, "The people of Israel shall keep Shabbat, observing Shabbat in every generation as a covenant for all time.")
#engn(translates: (2, 4), "It is a sign forever between Me and the people of Israel, for in six days the Eternal made heaven and earth, and on the seventh day rested and drew breath.",
  [These verses are Exodus 31:16–17, which call Shabbat an #emph[ot], a sign. Their last word, #emph[vayinafash], “and drew breath,” comes from #emph[nefesh], breath or soul. From it Resh Lakish taught that a person is given an extra soul on Friday evening, which leaves when Shabbat ends (Beitzah 16a).])
#v(1fr)
]

// ===================== CHATZI KADDISH =====================
#import "chatzi-kaddish.typ": chatzi-kaddish
#chatzi-kaddish(sec: "Sh’ma & Its Blessings", id: "shma.chatzi-kaddish@shabbat-maariv", note-key: "tendays-leila-chatzi", gold-answers: true, k: 0.88, gap: 6pt,
  [Here the Chatzi Kaddish, the Half Kaddish, closes the Sh’ma and its blessings. Tosafot on Berakhot 3a describes the custom of saying Kaddish after a lesson. The Talmud says the world is sustained by the Kedushah said with the daily portion of study and by the response #emph[y’he sh’meh raba] said after a lesson (Sotah 49a).])

// ============================================================================
// Shirei Shabbat · Songs of Shabbat — COMPLETE FRIDAY-NIGHT SIDDUR (single doc)
// Front matter unnumbered; page 1 begins at Kabbalat Shabbat; continuous numbering.
// ============================================================================
#import "book.typ": *
#import "editions/shabbat-maariv.typ": EDITION
#show: book.with(edition: EDITION)

// ============================ THE METEG SWEEP ================================
#show regex("\u{05BD}"): it => context {
  if text.font == "ezra sil" { it } else { [] }
}

// ---------- FRONT MATTER (unnumbered) ----------
#if LPMODE { include "content/shabbat/frontmatter-largeprint.typ" } else { include "content/shabbat/frontmatter.typ" }

// ---------- page numbering begins at Kabbalat Shabbat ----------
// (2026-07-05 stray-folio fix: frontmatter.typ now ends on its own hard
// #pagebreak(), so this reset and sectionopener's started.update(true) land
// on that already-fresh page instead of leaking onto frontmatter's last
// printed page. Seed at 1, not 0, since no further pagebreak occurs before
// the Kabbalat Shabbat opener prints.)
#start-pagination()

// ================= 1 · KABBALAT SHABBAT =================
#sectionopener(0, "Welcoming Shabbat", "קַבָּלַת שַׁבָּת",
  [Kabbalat Shabbat — "welcoming Shabbat" — is the youngest part of the service, built in the
   1500s by the mystics of Tzfat, who walked into the fields at sunset to greet Shabbat as a bride.
   We begin with song and candlelight, move through the psalms that crown Creation, and rise to
   meet Shabbat with L’cha Dodi.],
  ("Lighting the Candles","Shalom Aleichem","Yedid Nefesh","Psalm 95","Psalm 96","Psalm 97",
   "Psalm 98","Psalm 99","Psalm 29","Ana B’koach","L’cha Dodi","Psalm 92","Psalm 93","Chatzi Kaddish"),
  epithet: [singing the week out, welcoming her in],
  id: "kabbalat@shabbat-maariv",
  compact: true,
  notitle: true,
  bare: true)
#include "content/shabbat/kabbalat-inline.typ"
#include "content/shabbat/psalms-A.typ"
#include "content/shabbat/psalms-B.typ"
#include "content/shabbat/ana-bkoach.typ"
#include "content/shabbat/lcha-dodi.typ"
#include "content/shabbat/psalms-92-93.typ"

// ================= 2 · SH'MA & ITS BLESSINGS =================
// (2026-07-06/07) Compact opener (R6 dedupe): Daniel wants this opener and
// the whole Bar'chu unit (incl. its footnote) to share one page. Formerly an
// inline copy; now sectionopener(..., compact: true) in book.typ — same
// structure, copy, metrics, and state/rail behavior, render-verified identical.
#import "content/shabbat/chatzi-kaddish.typ": chatzi-kaddish
#chatzi-kaddish(sec: "Kabbalat Shabbat", id: "kabbalat.chatzi-kaddish@shabbat-maariv", note-key: "tendays-leila-chatzi-kabbalat",
  gold-answers: true, k: 0.88, gap: 7pt, leader-gloss: true,
  [This Chatzi Kaddish, the Half Kaddish, closes Kabbalat Shabbat before Ma’ariv begins. The siddur of the Mizrachi communities (Edot HaMizrach) also places one here, before Bar’chu. Like Bar’chu, it needs a minyan of ten.])
#pagebreak(weak: true)
#feed-mark((type: "rubric", text: [He came upon the place and stayed the night there, for the sun had set (Genesis 28:11). “Jacob established the evening prayer” (Talmud, Berakhot 26b).]))
#{
  set page(background: none, footer: none)
  lp-headblank()
  set align(center)
  std.v(1fr)
  text(font:"David Libre", lang:"he", dir:rtl, size:if LPMODE {60pt} else {44pt}, weight:"bold", fill:GOLD)[מַעֲרִיב]
  v(12pt)
  text(size:34pt, weight:"bold", fill:TWID)[Ma’ariv]
  v(22pt); line(length:28%, stroke:1pt+GOLD); v(20pt)
  text(size:if LPMODE {20pt} else {12.5pt}, style:TRSTYLE, fill:MUT)[The evening service]
  std.v(0.8fr)
  block(width: if LPMODE {100%} else {86%}, {
    set par(leading: 0.86em, justify: false)
    hb("וַיִּפְגַּע בַּמָּקוֹם וַיָּלֶן שָׁם", size: if LPMODE {HBSIZE} else {19pt}, fill: TWID)
    linebreak()
    hb("כִּי־בָא הַשֶּׁמֶשׁ", size: if LPMODE {HBSIZE} else {19pt}, fill: TWID)
    v(7pt)
    text(size: if LPMODE {TRSIZE} else {11.5pt}, style: TRSTYLE, fill: TRINK)[Vayifga bamakom vayalen sham, ki va hashemesh.]
    v(5pt)
    text(size: if LPMODE {ENGSIZE} else {12pt}, fill: ENGINK)[He came upon the place and stayed the night there, \ for the sun had set.]
    v(7pt)
    text(size: if LPMODE {16pt} else {7.5pt}, tracking: 1.6pt, fill: GOLDD, weight: "bold")[#"GENESIS 28:11"]
    v(20pt)
    text(size: if LPMODE {21pt} else {13.5pt}, fill: TWID, weight: "bold")[“Jacob established the evening prayer.”]
    v(7pt)
    text(size: if LPMODE {16pt} else {7.5pt}, tracking: 1.6pt, fill: GOLDD, weight: "bold")[TALMUD, BERAKHOT 26B]
  })
  std.v(1fr); v(0.4in)
}
#sectionopener(1, "Sh’ma & Its Blessings", "שְׁמַע וּבִרְכוֹתֶיהָ",
  [The heart of the evening: Israel’s watchword of God’s oneness, wrapped in blessings for the One
   who brings on evening, who loves us through Torah, and who redeems. We rise for Bar’chu and move
   through creation, revelation, and redemption to the Sh’ma itself.],
  ("Bar’chu","Ma’ariv Aravim","Ahavat Olam","The Sh’ma","V’ahavta & Tzitzit","Emet v’Emunah","Mi Chamocha","Hashkivenu","V’shamru","Chatzi Kaddish"),
  epithet: [one God: creation, love, freedom],
  id: "shma@shabbat-maariv",
  compact: true, eyebrow: true,
  bare: true)
#include "content/shabbat/maariv-before.typ"
#import "content/shared/maariv-shma.typ": maariv-shma
#fit(0.97, maariv-shma(third-label: "The third paragraph · Tzitzit", jps: true, quiet-note: true, hide-markers: true, second-par-note: false, gold-close: true,
  shma-size: 20.5pt, pair-spacing: 7pt, head-lift: 6pt, split-second: true, second-air: true,
  drought-note: [The passage speaks to a whole people. It is not a verdict on any one person’s suffering.],
  air: true,
  phrases: true,
  interleave: true))
#include "content/shabbat/maariv-after.typ"

// ================= 3 · AMIDAH =================
// (2026-07-06) Renamed "The Standing Prayer"/עֲמִידָה → "T'filah"/תְּפִלָּה (Daniel).
// (2026-07-08, Wave 4 · D1) Reverted to AMIDAH everywhere per Daniel's panel ruling —
// the opener now joins the rest of the book (tab/rail/mini-TOCs/eyebrows already said Amidah).
// (2026-07-07) Compact opener (R6 dedupe): "We Open Our Lips" (Adonai s'fatai,
// the first unit of amidah-silent.typ) begins ON the opener page. Formerly an
// inline copy; now sectionopener(..., compact: true) in book.typ — same
// structure, copy, metrics, and state/rail behavior, render-verified identical.
#sectionopener(2, "Amidah", "עֲמִידָה",
  [The #emph[Amidah] — "the standing" — is the prayer of prayers; tradition also calls it simply #emph[T’filah], "prayer." We pray it silently — seven
   blessings for Shabbat — then rise together for Vayechulu and Me’ein Sheva, Friday night's own
   communal blessing that gathers the whole Amidah into one.],
  ("The Amidah","Imahot v’Avot","G’vurot","K’dushat HaShem","K’dushat HaYom","Avodah","Modim","Shalom Rav","Elohai N’tzor","Vayechulu","Me’ein Sheva","Kaddish Shalem"),
  epithet: [standing close, each in our own silence],
  id: "amidah@shabbat-maariv",
  compact: true, eyebrow: true,
  bare: true)
#include "content/shabbat/amidah-silent.typ"
#include "content/shabbat/amidah-vayechulu.typ"
#include "content/shabbat/amidah-meein-sheva.typ"
#import "content/shared/kaddish-shalem.typ": kaddish-shalem
#fit(1.0, gap: 11pt, kaddish-shalem(leila-foot: true, eng-facing: true, eng-fit: (0.95, 10pt), leader-labels: true, tail-over: true, gold-answers: true,
  note: [#emph[Kaddish Shalem], the Full Kaddish, closes a whole service of prayer, and the Half Kaddish a part of one. On Friday night the Full Kaddish follows Me’ein Sheva.]))

// ================= 4 · CONCLUDING =================
#sectionopener(3, "Concluding Prayers", "סִיּוּם",
  [We gather what the evening has opened. We pray for healing, bow the ancient bow that seals
   every service, hold our dead in the community’s arms, receive a blessing as old as Torah,
   and close with a song of trust — Shabbat carrying us out as gently as it drew us in.],
  ("Kiddush","Aleinu","Mourner’s Kaddish","Birkat Kohanim","Adon Olam","Yigdal"),
  epithet: [healing, memory, blessing — and out into the week],
  id: "concluding@shabbat-maariv",
  compact: true, titlescale: 0.72, eyebrow: true,
  bare: true)
#include "content/shabbat/kiddush.typ"
#pagebreak(weak: true)
#import "content/shared/concluding-body.typ": aleinu-plain, mourners-kaddish, birkat-kohanim-close, adon-olam
#import "content/shared/concluding-hymns.typ": yigdal
#fit(0.9, gap: 7pt, aleinu-plain(interleave: true,
  open-note: [The small circle (°) marks a customary bow. *After Aleinu* we add Psalm 27 from Rosh Chodesh Elul through Sukkot (p. #folio-of("seasonal.psalm-27@shabbat-maariv")).],
  written-label: false, air: true,
  bow-mark-english: true,
  nearer-english: true,
  peaks: true,
  bow-mark: true,
  none-else: false, censors-note: true))
#fit(1.0, gap: 10pt, mourners-kaddish(rise-note: false, spread: true, leila-foot: true, mourner-label: true, oseh-note: true))
#v(1fr)
#fit(0.94, birkat-kohanim-close(sec: "Concluding", id: "concluding.priestly-blessing@shabbat-maariv",
  three-names: true, verse-lines: true, trim-crc: true, gold-all-verses: true, gold-third: true, eng-facing: false,
  children-frame: [In many homes on Friday night, parents rest their hands on their children’s heads and say these words.],
  intro: false, hands: false,
  children-turn: ("Bilha", "בִּלְהָה", "Bilhah"),
  children-blessing: ("Y’simcha/Y’simech Elohim k’Sara, Rivka, Le’a, Rachel, Bilha v’Zilpa, k’Efrayim v’chiM’nashe.",
    "יְשִׂמְךָ/יְשִׂימֵךְ אֱלֹהִים כְּשָׂרָה רִבְקָה לֵאָה רָחֵל בִּלְהָה וְזִלְפָּה, כְּאֶפְרַיִם וְכִמְנַשֶּׁה.",
    "May God make you like Sarah, Rebecca, Leah, Rachel, Bilhah and Zilpah, like Ephraim and Manasseh.")))
#teachpage(source: "Numbers 6:24–26")[In 1979, in a burial cave at Ketef Hinnom outside the walls of Jerusalem’s Old City, archaeologists found two tiny silver scrolls, rolled tight to be worn as amulets. Some twenty-six centuries later, we still bless one another with words found on that silver.]
#[
#set block(spacing: 16pt)
#set par(spacing: 16pt)
#fit(1.0, adon-olam(gathered: true, four-line: true, verse-gap: 9pt,
  eng-break: true, eng-fit: (0.96, 11pt),
  note: [#emph[Adon Olam] is sung to many melodies. It is often credited to Solomon ibn Gabirol of eleventh-century Spain, but its author is unknown.]))
#teachpage(fresh: false, source: "Psalm 31:6 · Berakhot 5a")[The last stanza echoes Psalm 31: “Into Your hand I entrust my spirit.” The Talmud names that verse as one to say before sleep.]
]
#fit(0.93, gap: 7pt, yigdal(sec: "Concluding", id: "concluding.yigdal@shabbat-maariv",
  opening: "Great is the living God, worthy of praise, beyond the reach of time.",
  eng-break: true, numbers: false, eng-fit: (1.075, 11pt), loose-close: true, you-throughout: true))

// ================= BACK MATTER =================
#pagebreak(weak:true)
#feed-mark((type:"section-head", en:"Additions"))
#block(sticky: true, breakable: false, below: if LPMODE {16pt} else {7pt}, sec-eyebrow("Additions"))
#unit-mark((sec: 4, unit: -1, cap: ""))  // the rail opens Additions on the index page
#let _ix-p(id) = text(weight: "bold", fill: GOLDD)[p.~#folio-of(id)]
#let _ix-at(id) = if LPMODE { box[p. #folio-of(id)] } else [p.~#folio-of(id)]
#let _ix-span(n, occ) = if LPMODE { occ } else { grid.cell(rowspan: n, occ) }
#let _ix-row(occ, what, pg) = (
  text(weight: "bold", fill: TWID)[#occ], text(fill: INK)[#what], align(right, pg))
#block(width: 100%, {
  block(below: 6pt, text(size: if LPMODE {27pt} else {19pt}, weight: "bold", fill: TWID)[What to add, and where])
  line(length: 100%, stroke: 0.7pt + GOLD)
  v(4pt)
  text(size: if LPMODE {17pt} else {10pt}, style: TRSTYLE, fill: MUT)[Find the occasion. Each line names the addition, where in the service it is said, and the page with its words.]
  v(8pt)
  set text(size: if LPMODE {17pt} else {10pt})
  set par(justify: false, leading: if LPMODE {0.7em} else {0.55em})
  let rule = grid.hline(stroke: 0.4pt + FAINT)
  let rows = (
    _ix-row([Rosh Chodesh \ #text(size: if LPMODE {17pt} else {9pt}, weight: "regular", fill: MUT)[and the intermediate days of Pesach and Sukkot]], [#emph[Ya’aleh V’yavo], in the Amidah at the star in the Avodah blessing (#_ix-at("amidah.avodah@shabbat-maariv")).], _ix-p("seasonal.rise-and-come@shabbat-maariv")),
    (rule,),
    _ix-row([Hanukkah], [#emph[Al HaNisim], in the Amidah at the star in Modim (#_ix-at("amidah.modim@shabbat-maariv")).], _ix-p("seasonal.for-the-miracles@shabbat-maariv")),
    ([], [The blessings over the #emph[Hanukkah candles], lit before the Shabbat candles.], align(right, _ix-p("seasonal.hanukkah-candles@shabbat-maariv"))),
    (rule,),
    _ix-row([Rosh Hashanah through Yom Kippur], [#emph[Remember Us for Life]: four lines in the Amidah, each at a star: Imahot v’Avot (#_ix-at("amidah.avot-vimahot@shabbat-maariv")), G’vurot (#_ix-at("amidah.gvurot@shabbat-maariv")), Modim (#_ix-at("amidah.modim@shabbat-maariv")) and Shalom Rav (#_ix-at("amidah.shalom-rav@shabbat-maariv")).], _ix-p("seasonal.remember-us-for-life@shabbat-maariv")),
    ([], text(size: if LPMODE {17pt} else {9pt}, fill: MUT, if LPMODE [The shorter changes (Me’ein Sheva, K’dushat HaShem, every Kaddish) are printed at a star where they are said.] else [The shorter changes (Me’ein Sheva, K’dushat HaShem, every Kaddish) are star footnotes where they are said.]), []),
    (rule,),
    (_ix-span(3, text(weight: "bold", fill: TWID)[A festival \ #text(size: if LPMODE {17pt} else {9pt}, weight: "regular", fill: MUT)[Pesach, Shavuot, Sukkot, Sh’mini Atzeret, Simchat Torah; not the intermediate days]]), [The festival blessing of the Amidah, in place of K’dushat HaYom (#_ix-at("amidah.kdushat-hayom@shabbat-maariv")).], align(right, _ix-p("seasonal.festival-amidah@shabbat-maariv"))),
    ([#emph[Festival Kiddush], in place of the Shabbat Kiddush (#_ix-at("seasonal.kiddush@shabbat-maariv")).], align(right, _ix-p("seasonal.festival-kiddush@shabbat-maariv"))),
    ([On the first night, #emph[Shehecheyanu], after the Kiddush.], align(right, _ix-p("seasonal.shehecheyanu@shabbat-maariv"))),
    (rule,),
    _ix-row([The second night of Pesach until the night before Shavuot], [#emph[Counting the Omer], before Aleinu (#_ix-at("concluding.aleinu@shabbat-maariv")).], _ix-p("seasonal.counting-the-omer@shabbat-maariv")),
    (rule,),
    _ix-row([Elul through Sukkot], [#emph[Psalm 27], after Aleinu (#_ix-at("concluding.aleinu@shabbat-maariv")).], _ix-p("seasonal.psalm-27@shabbat-maariv")),
    (rule,),
    _ix-row([Any week], [#emph[Mi Shebeirach], the prayer for healing, before Aleinu (#_ix-at("concluding.aleinu@shabbat-maariv")).], _ix-p("concluding.mi-" + "shebeirach-" + "healing@shabbat-maariv")),
    (rule,),
    )
  if LPMODE {
    for r in rows {
      if r.len() == 2 { r = ([], ..r) }   // a row under _ix-span()
      if r.len() == 1 { v(4pt); line(length: 100%, stroke: 1pt + INK); v(4pt) } else {
        if r.at(0) != [] { block(sticky: true, width: 100%, below: 9pt, text(size: ENGSIZE, r.at(0))) }
        block(breakable: false, width: 100%, above: 9pt, below: 9pt, inset: (left: 14pt),
          grid(columns: (1fr, 62pt), column-gutter: 14pt, r.at(1), text(size: ENGSIZE, r.at(2))))
      }
    }
  } else {
    grid(columns: (31%, 1fr, 34pt), column-gutter: 10pt, row-gutter: 0pt, inset: (y: 6.5pt), ..rows.flatten())
  }
})
#pagebreak(weak: true)
#import "content/shared/seasonal-insertions.typ": counting-the-omer
#fit(0.84, gap: 4pt, counting-the-omer(under: true))
// (escaping fix 2026-07-05: `line`/`v` were markup-mode text after the first
// `#v(6pt);` — they printed literally on this opener page. Each call needs
// its own `#`.)
#include "content/shared/seasonal-insertions.typ"
#import "content/rosh-hashanah/psalm-27-rh.typ": psalm-27
#fit(0.87, gap: 5.5pt, psalm-27(sec: "Additions", id: "seasonal.psalm-27@shabbat-maariv", nodash: true,
  verse-ten: "Even if my parents abandon me, the Eternal will gather me in."))
#backreturn([Return to the Mourner’s Kaddish, p. #folio-of("concluding.mourners-kaddish@shabbat-maariv").])
#include "content/shabbat/festival-amidah.typ"
#import "content/shared/seasonal-insertions.typ": shehecheyanu
#shehecheyanu(under: true, centered: true, lead: 12pt)
#include "content/shared/mi-shebeirach.typ"
#dline(size: 17pt, label: "Moses’s prayer for Miriam · Numbers 12:13", "El na, r’fa na lah.", "אֵל נָא רְפָא נָא לָהּ.")
#dcenter[#eng("Please, God, heal her.")]
#backreturn([Return to Aleinu, p. #folio-of("concluding.aleinu@shabbat-maariv").])
#v(0.5fr)
#import "content/shared/colophon.typ": colophon
#unscaled(colophon(
  printing: context ss-edition.get().printing.full,
  art-credit: [The back cover shows the sanctuary floor of Central Reform Congregation, by Siona Benjamin.],
  ragged: true,
  thanks: [Our thanks to the people of Central Reform Congregation, and to the anonymous donors who made
    this book possible.],
  home: [siddur.centralreform.org],
  care: [This book contains the Divine Name. Please treat it with care, and return worn copies to Central
    Reform Congregation for burial.],
  gap: 1pt, lead: 0.68em,   // the page is full: closer paragraphs, the same type size
  sources-both: ([the Sh’ma translation, adapted from #emph[The JPS Tanakh: Gender-Sensitive Edition] (JPS, 2023),
    via Sefaria (CC BY-NC)],),
  making-trim: true,
  making-open: [This siddur was coded rather than merely edited.],
  making-public: [The source, apart from the Mi Shebeirach for healing, is public.],
  ai-gloss: false,
  licensed-hedge: false,
  sources-lead: [Hebrew texts follow the Masoretic text and standard siddurim, verified against
    Sefaria. In a few places this book follows Reform practice in shortening or rewording a
    traditional text, and the English is sometimes an interpretation and not a literal translation.],
))
#xref-anchor("colophon@shabbat-maariv")

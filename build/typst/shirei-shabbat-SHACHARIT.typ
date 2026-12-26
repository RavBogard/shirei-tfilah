// ============================================================================
// Shirei Shabbat — SHACHARIT (Shabbat MORNING) volume (single doc)
// The morning companion to the Friday-night Shirei Shabbat, in the Shirei
// Tfilah family. Front matter unnumbered; page 1 begins at Awakening.
// FIRST DRAFT (2026-07-11, Code) per HANDOFF-SHACHARIT-WIRING.md.
// ============================================================================
#import "book.typ": *
#import "editions/shabbat-shacharit.typ": EDITION
#show: book.with(edition: EDITION)

// ============================ THE METEG SWEEP ================================
#show regex("\u{05BD}"): it => context {
  if text.font == "ezra sil" { it } else { [] }
}

// ---------- FRONT MATTER (unnumbered) ----------
#include "content/shacharit/frontmatter.typ"

// ---------- page numbering begins at Awakening ----------
#start-pagination()

// ================= 1 · AWAKENING =================
#sectionopener(0, "Morning Blessings", "בִּרְכוֹת הַשַּׁחַר",
  [The morning gathers slowly. We wrap in the tallit, wake body and soul with the morning
   blessings, study a first word of Torah, and warm the room with a psalm or two — the shared
   morning liturgy of every day, blessing the plain gift of a working morning before a single
   great word is spoken.],
  ("Modeh Ani","Mah Tovu","Asher Yatzar","Elohai N’shamah","Birchot HaShachar","Birkot HaTorah","Eilu D’varim","Hareini","Hineh Mah Tov","Lev Tahor","Hodu"),
  epithet: [waking body and soul, blessing the plain morning],
  id: "awakening@shabbat-shacharit",
  compact: true)
#include "content/shared/tallit.typ"
#include "content/shared/awakening.typ"
// Chatzi Kaddish moved to the end of P'sukei D'zimra (shared/psukei-core.typ) —
// its traditional seam before Bar'chu (R-0803-21 §2, R-0803-113). The machzor's
// own call (shirei-tshuvah-FULL.typ:140) is untouched.

// ================= 2 · P'SUKEI D'ZIMRA =================
#sectionopener(1, "P’sukei D’zimra", "פְּסוּקֵי דְּזִמְרָה",
  [Verses of song: psalms and praises that carry us from waking into prayer, sung our
   way up toward the Sh’ma. This is where the joy gets into the body before it gets into
   the head — some of us sing seated, some sway, some rise to dance. The whole
   traditional set waits at the back of the book, for the mornings that want more.],
  ("Baruch She’amar","Psalm 91","Psalm 92","Ashrei","Psalm 150","Nishmat Kol Chai","Shochein Ad","Yishtabach","Chatzi Kaddish"),
  epithet: [the psalms that warm the room],
  id: "psukei@shabbat-shacharit",
  compact: true)
#include "content/shared/psukei-core.typ"

// ================= 3 · SH'MA & ITS BLESSINGS =================
#sectionopener(2, "Sh’ma & Its Blessings", "שְׁמַע וּבִרְכוֹתֶיהָ",
  [The heart of the morning: Israel's watchword of God's oneness, wrapped in blessings for the
   One who forms light, who loves us through Torah, and who redeems. We rise for Bar'chu and move
   through creation, revelation, and the crossing of the sea.],
  ("Bar’chu","Yotzer Or","Ahavah Rabbah","The Sh’ma","V’ahavta & Tzitzit","Emet v’Yatziv","Mi Chamocha"),
  epithet: [one God: light, love, freedom],
  id: "shma@shabbat-shacharit",
  compact: true)
#include "content/shacharit/shma-blessings.typ"

// ================= 4 · THE AMIDAH =================
#sectionopener(3, "The Amidah", "עֲמִידָה",
  [The standing prayer — sung aloud together through the K'dushah, then each in our own silence.
   The ancestors and the power that revives; the holiness of the day and of the Name; and the
   plea that ends, as it always has been reaching to end, in peace.],
  ("We Open Our Lips","Imahot v’Avot","G’vurot","Kedushah","K’dushat HaYom","Avodah","Modim","Birkat Kohanim","Sim Shalom","Elohai N’tzor"),
  epithet: [standing close, reaching for the angels' song],
  id: "amidah@shabbat-shacharit",
  compact: true)
#include "content/shacharit/amidah.typ"

// ================= 5 · THE TORAH SERVICE =================
#sectionopener(4, "The Torah Service", "סֵדֶר קְרִיאַת הַתּוֹרָה",
  [We open the ark and carry the Torah through the room; read it, bless it, and lift it high for
   the whole assembly to see; pray for healing and for those who have come through; and carry it
   home a tree of life.],
  ("Ein Kamocha","Vay’hi Binso’a","Av HaRachamim","Sh’ma","L’cha Adonai HaGedulah","Blessing Before the Torah","Blessing After the Torah","Birkat HaGomel","Mi Shebeirach — Healing","El Na R’fa Na","V’zot HaTorah","Haftarah Blessing","Blessings After the Haftarah","Blessing the New Month","Y’halelu","Psalm 29","Eitz Chayim"),
  epithet: [the scroll carried close, opened, and raised],
  id: "torah@shabbat-shacharit",
  compact: true)
#include "content/shacharit/torah-service.typ"

// ================= 6 · CONCLUDING =================
#sectionopener(5, "Concluding", "סִיּוּם",
  [We gather the morning up — Ein Keloheinu, the great bow of Aleinu, the Mourner's Kaddish held
   in the community's arms, and a closing song — and carry it back out into the day.],
  ("Ein Keloheinu","Aleinu","Mourner’s Kaddish","Kaddish Shalem","Birkat Kohanim","Adon Olam","Yigdal"),
  epithet: [singing, bowing, remembering — and out into the day],
  id: "concluding@shabbat-shacharit",
  compact: true)
#include "content/shacharit/concluding.typ"

// ================= BACK MATTER · HALLEL (festival) & KIDDUSH =================
// Rail-only section (beyond opener-count); reached by "turn to p. NN" pointers
// left at the liturgical points (after the Amidah; and in Concluding).
#include "content/shacharit/hallel.typ"
#include "content/shacharit/kiddush.typ"

// ===== BACK MATTER · THE FULL P'SUKEI D'ZIMRA (rail-only; R-0803-21 §4, R-0803-61, R-0803-111) =====
#include "content/shacharit/full-psukei.typ"

// ===== BACK MATTER · SEASONAL (rail-only; R-0803-25, morning subset R-0803-112) =====
#include "content/shacharit/seasonal.typ"

#import "content/shared/colophon.typ": colophon
#colophon(
  printing: context ss-edition.get().printing.full,

  // carve-out of its own; the healing one is derived from the verses selector below.
  sources-lead: [Hebrew texts follow the Masoretic text and standard siddurim, with
    emendations this book names where they occur.],
  sources-both: ([the Sh’ma translation, adapted from #emph[The JPS Tanakh: Gender-Sensitive Edition] (JPS, 2023),
    via Sefaria (CC BY-NC)],),
  title: [#emph[Shirei Shabbat — Songs of Shabbat · the morning]],
  series: [Part of #emph[Shirei Tfilah], the songs of prayer of Central Reform
    Congregation, St. Louis.],

  // (shared/torah-service-body.typ), so the colophon reads that selector's state.
  healing-via: "verses")

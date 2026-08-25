// ============================================================================
// Shirei Tshuvah — ROSH HASHANAH MORNING MACHZOR (single doc)
// Volume 3 of the Shirei Tfilah family. Front matter unnumbered; page 1 begins
// at the Front of Service; continuous numbering.
// FIRST DRAFT (2026-07-10, Code) per HANDOFF-ROSH-HASHANAH-WIRING.
// ============================================================================
#import "book.typ": *
#import "editions/shirei-tshuvah.typ": EDITION, SERVICE-LABELS
#show: book.with(edition: EDITION)

// R-0803-505(1) (Daniel, 2026-08-21): THE LEAVES KEEP THE NAME WHOLE. At 34pt the title
// lockups broke "Rosh Hashanah" across two lines on three of the five leaves. The fix is
// a non-breaking space, applied HERE AT THE CONSUMER and nowhere else: R-0803-501(1)'s
// label strings stay BYTE-EXACT at their one definition in the edition manifest, and the
// Contents rows keep an ordinary breaking space, which is what a 10.5pt row wants. Applied
// uniformly to all five labels — a no-op on the two that do not carry the name (Tashlich,
// Havdalah), so the leaves stay one idiom rather than three call sites with a special case.
// R-0803-508(2) — RETURNED TO COWORK 2026-08-21, and AMENDED KNOWINGLY by
// R-0803-513(14) (Daniel, 2026-08-24). What follows is the measurement that sent it
// back; the ruling then took the one form that paragraph names, and it is applied below.
// The ruling asks that the leaf lockup break "at a natural word boundary, never immediately
// after ·". MEASURED, and the geometry refuses it: the content box is 352.9pt wide, at 34pt
// "Rosh Hashanah" alone is 244.1pt, and "Shacharit · Rosh Hashanah" is 417.4pt. With the
// name unbreakable (R-0803-505(1), above) the lockup NEEDS THREE LINES at this size, and
// only two arrangements exist -- the dot ENDS line 1 (what ships today, and what the ruling
// forbids) or the dot OPENS line 2 (what the nbsp idiom produces). The second was applied,
// compiled and RENDERED: it hangs the dot off the left of a centred lockup, where it reads
// as a bullet, on the Shacharit leaf AND on Mincha, which breaks the same way. That is not
// the ruling's "natural word boundary" either, so the change was reverted rather than
// shipped into a printed read on Code's taste.
// THE ONE FORM THAT DOES PRODUCE THE RULED OUTCOME: 28pt with the dot glued on both sides
// prints "Shacharit · Rosh Hashanah" (342.9pt) / "Morning" -- two lines, dot mid-line,
// natural break, and the machzor stays 208pp. It is measured and rendered
// (HANDOFF-CODE-BOARD-CLOSE-RETURN-2026-08-21.md §5). It also drops this leaf's type below
// the four sectionopener leaves at 34pt, which is a DESIGN decision about the lockup and not
// a decision about where a line breaks -- so it is Cowork's, not this order's.
// RULED AND APPLIED (R-0803-513(14), Daniel, 2026-08-24): the Shacharit and Mincha
// leaves set their lockups at 28pt with the dot glued on both sides -- the name never
// splits, and the other four leaves stay 34pt, which sectionopener's `leafsize` default
// guarantees. BOTH LEAVES OR NEITHER: landing only the hand-built Shacharit half would
// leave the two service leaves at different sizes. R-0803-501(1)'s label strings stay
// byte-exact at their one definition either way -- leafglue() wraps leaflabel() at the
// CONSUMER, exactly as leaflabel() wraps the manifest's strings, and the four leaves
// that do not carry a dot are untouched because they never call it.
#let leaflabel(s) = s.replace("Rosh Hashanah", "Rosh\u{00A0}Hashanah")
#let leafglue(s) = leaflabel(s).replace(" · ", "\u{00A0}·\u{00A0}")

// Wave-2 evening content is parameterized (approach A, RH-BOOK-SCOPE): ONE source
// per unit, imported once and called per night with sec:/stem:/occ: — Day 1 uses
// the defaults; Day 2 passes "Ma’ariv Day 2 · …" sections + "d2*." stems + @rh2-maariv.
#import "content/rosh-hashanah/maariv-rh.typ": maariv-rh, vshamru-rh
#import "content/rosh-hashanah/amidah-maariv-rh.typ": amidah-maariv-rh, vatodieinu-rh
#import "content/rosh-hashanah/meein-sheva-rh.typ": meein-sheva-rh
#import "content/rosh-hashanah/concluding-maariv-rh.typ": concluding-maariv-rh
#import "content/rosh-hashanah/kiddush-maariv-rh.typ": kiddush-maariv-rh, kiddush-vayechulu-rh, yaknehaz-rh
// Wave 3: the morning HHD Amidah is now a function (UT-optional) so Mincha reuses it;
// the morning call below uses the defaults (show-ut:true), so morning is byte-identical.
#import "content/rosh-hashanah/amidah-silent-rh.typ": amidah-silent-rh
#import "content/rosh-hashanah/concluding-rh.typ": avinu-malkeinu as avinu-malkeinu-rh
// Wave 3: Mincha (all-reuse) + Tashlich (new).
#import "content/rosh-hashanah/mincha-rh.typ": mincha-rh
#import "content/rosh-hashanah/tashlich-rh.typ": tashlich-rh
// C1/C2 (RH-CMP-COV-003): ONE candle blessing, called on both nights.
#import "content/rosh-hashanah/candles-rh.typ": candle-blessing
// R-0803-204 (2026-08-11): Kaddish Shalem now called directly in this doc — the morning's
// Full Kaddish moved out of concluding-rh.typ to directly after Avinu Malkeinu — WAVE-SH.
#import "content/shared/kaddish-shalem.typ": kaddish-shalem

// ---------- FRONT MATTER (unnumbered) ----------
#include "content/rosh-hashanah/frontmatter.typ"

// ---------- page numbering begins at the evening of Day 1 ----------
#start-pagination()

// ================= 0 · EREV MA'ARIV · DAY 1 (threshold + l'shana tova greeting) =================
#sectionopener(0, leaflabel(SERVICE-LABELS.erev), "מַעֲרִיב לְעֶרֶב רֹאשׁ הַשָּׁנָה",
  [The new year begins at nightfall. The evening service of — #emph[Yom HaZikaron], the Day of
   Remembrance — opens here — the Sh'ma and its blessings, the festival Amidah, the concluding prayers, and
   Kiddush for the new year.],
  ("Candle Lighting","Shehecheyanu"),   // R-0803-513(1): the second unit, RN-1
  epithet: [the year turns at dusk],
  id: "erev-maariv@rh1-maariv",
  compact: true,
  bare: true,
  // R-0803-405: the one opener title that keeps the stacked heading. On one row its
  // transliteration wraps to three lines beside its Hebrew and the block measures
  // 108.58pt — worse than the 108.25pt it costs stacked — so the exception saves the
  // page nothing and costs the title its shape. Stacked here is byte-identical to
  // every build before V3b. R-394's standalone opener page supersedes this in Wave D.
  // R-0803-394(2): the standalone opener leaf supersedes R-0803-405's onerow:false
  // stacked fallback — this title no longer sets in flow at all.
  titleleaf: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-M1.
#startprayer("The First Evening", "מַעֲרִיב", sec: "Candle Lighting", unit: "Candle Lighting", id: "erev-maariv.in-preparation@rh1-maariv")
// R-0803-472(4): the last posture instruction in the corpus. R-0803-471(3) took 73 of these
// out of content/; this one lived in the entry file and survived the sweep.
#stanza("L’shana tova tikatevu.",
  "לְשָׁנָה טוֹבָה תִּכָּתֵבוּ", label: "A blessing for the new year")
#eng("May you be written for a good year.")

// RH-CMP-COV-003 (ruled IN by RH-CMP-COV-1, "both nights"): festival candle-lighting.
// Called bare — no #startprayer of its own — so it lives inside this threshold unit and
// needs no manifest entry. BEFORE the Kabbalat Shabbat alternate on purpose: in the
// years when Day 1 is Friday night, the candles are kindled first.
#candle-blessing()

// R-0803-513(1) (Daniel, RN-1, 2026-08-24): "Shehecheyanu should be there too, with a
// note about it." The blessing is NOT retyped -- Hebrew, transliteration and English are
// carried byte-exact from the Kiddush setting (content/rosh-hashanah/kiddush-maariv-rh.typ,
// itself the shipped festival formula). The footnote is Daniel's own text of record.
// ONE PAGE is a hard bar here: this unit and the threshold unit above it share folio 2.
#startprayer("Shehecheyanu", "שֶׁהֶחֱיָנוּ", sec: "Candle Lighting", id: "erev-maariv.shehecheyanu@rh1-maariv")
#stanza("Baruch ata Adonai, Eloheinu melech ha’olam, shehecheyanu v’kiy’manu v’higi’anu lazman hazeh.",
  "בָּרוּךְ אַתָּה יְיָ אֱלֹהֵינוּ מֶלֶךְ הָעוֹלָם, שֶׁהֶחֱיָנוּ וְקִיְּמָנוּ וְהִגִּיעָנוּ לַזְּמַן הַזֶּה.")
#engn("Blessed are You, Eternal our God, Source of the universe, who has kept us alive, sustained us, and brought us to this moment.",
  [On the year's first night we bless the light, and then the time itself — that we have been kept alive to reach this season.])

// R-0803-195 (2026-08-11): Psalms 92-93 (Kabbalat Shabbat lead-in) cut per ruling Q-2 — WAVE-M1.
// The RH-SHAB-2 bracketed alternate (#include "content/rosh-hashanah/kabbalat-shabbat-rh.typ")
// no longer prints; the file stays on disk (PSUKEI precedent — cut the include, keep the source).
// It carried no manifest units, captions or required ids of its own (its #startprayer headings
// were dropped at drafting, RH-1B-10), so no other order-bearing surface moves.

// ================= 1 · EREV MA'ARIV · SH'MA & ITS BLESSINGS =================
// Reused evening skeleton (V'shamru bracketed to the first night — RH-1CD-10); Sh'ma+V'ahavta
// from the shared
// parameterized core. Evening-specific section + ids so nothing collides with the morning.
#sectionopener(1, "Sh’ma & Its Blessings", "שְׁמַע וּבִרְכוֹתֶיהָ",
  [We call one another to bless, and move through the evening blessings of creation and love to the
   Sh'ma itself; we remember the crossing of the sea, and lie down under a shelter of peace.],
  ("Bar’chu","Ma’ariv Aravim","Ahavat Olam","The Sh’ma","V’ahavta & Tzitzit","Emet v’Emunah","Mi Chamocha","Hashkivenu","V’shamru","Tik’u vaChodesh","Chatzi Kaddish"),
  epithet: [one God: evening, love, the sea, and sleep in peace],
  id: "emaariv-shma@rh1-maariv",
  compact: true,
  bare: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-M1.
#maariv-rh()

// ================= 2 · MA'ARIV · THE FESTIVAL AMIDAH (Day 1) =================
// Evening Amidah of Yom HaZikaron (Wave 2 part 2): the morning Amidah transplanted
// MINUS Un'taneh Tokef (Ma'ariv omits it), with Sim Shalom → Shalom Rav + the HHD
// oseh-hashalom seal (RH-MAAR-7). Evening-specific section + "emamidah." ids so it
// never collides with the morning Amidah under CHECK-G.
// R-0803-456(6) hygiene (was residual N-06): the silent-Amidah pace phrasing that
// R-0803-449(1) bans from print was carried in this blurb as dead text under bare: true.
// It is CUT here, not rewritten, so that un-baring a machzor opener can never resurrect
// a banned string in print. Re-read R-0803-449(1) before restoring any pace wording.
#sectionopener(2, "Amidah", "עֲמִידָה",
  [The festival Amidah of the evening — #emph[Yom HaZikaron], the Day of Remembrance, in seven
   blessings, prayed silently: the ancestors and the plea to be remembered for
   life; the holiness of the day, where holy God becomes holy Sovereign; the coronation of
   _Uv'chein_; and the evening's plea for peace.],
  ("The Silent Amidah","Avot v’Imahot","G’vurot","K’dushat HaShem","Uv’chein","K’dushat HaYom","Avodah","Modim","Shalom Rav","Elohai N’tzor"),
  epithet: [standing close, each in our own silence],
  id: "emamidah@rh1-maariv",
  compact: true,
  bare: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-M1.
#amidah-maariv-rh()

// R-0803-512 (Daniel, 2026-08-24, READ-WAVE-2): the Me'ein Sheva complex MOVES to the
// back-matter addendum, and this seat keeps a one-line reference carrying the live page.
#rubric([On Shabbat: Vayechulu and Me’ein Sheva are at the back — p. #folio-of("addendum.vayechulu-meein-sheva@rh-shabbat").])

// ================= 3 · MA'ARIV · CONCLUDING (Day 1) =================
// Evening close (Wave 2 part 3): Kaddish Shalem → plain standing Aleinu (RH-MAAR-2)
// → Mourner's Kaddish → Adon Olam (RH-MAAR-5). 100% reuse of the shared,
// parameterized concluding text; "econcluding." ids. Avinu Malkeinu is cut at
// Ma'ariv (RH-MAAR-1).
#sectionopener(3, "Concluding", "סִיּוּם",
  [The evening service gathers to a close. The Full Kaddish seals the Amidah; we rise for the plain
   standing Aleinu — the sovereignty-song born on this very day — hold our dead in the community's
   arms with the Mourner's Kaddish, and close with Adon Olam, a song of trust and letting go.],
  ("Kaddish Shalem","Aleinu","Mourner’s Kaddish","Psalm 27","Birkat Kohanim","Adon Olam"),
  epithet: [sealing the prayer, and out into the year],
  id: "econcluding@rh1-maariv",
  compact: true,
  bare: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-M1 (M-12, folio 33).
#concluding-maariv-rh(psalm27: "full")

// ================= 4 · MA'ARIV · KIDDUSH (Day 1) =================
// Kiddush in the evening flow (RH-MAAR-4): wine + the new Yom-HaZikaron day-blessing
// + Shehecheyanu (both nights, night-2 new-fruit rubric — RH-MAAR-3). Flows across
// its 3pp (spread:false — too full to hold one spread; a Wave-6 design call). "ekiddush." id.
#sectionopener(4, "Kiddush", "קִדּוּשׁ",
  [The year is sanctified over a full cup. We bless the wine, name the day — #emph[Yom HaZikaron],
   the Day of Remembrance — and say Shehecheyanu, the blessing for arriving at a beginning.],
  ("Kiddush",),
  epithet: [the cup, the day, and Shehecheyanu],
  id: "ekiddush@rh1-maariv",
  compact: true,
  bare: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-M1 (M-15).
#kiddush-maariv-rh()

// ================= MORNING TITLE LEAF (R-0803-198) =================
// R-0803-198 (2026-08-11): machzor-owned title leaf for the morning service — one full
// page in the frontmatter's title idiom (same lockup metrics as frontmatter.typ), sited
// before the Awakening opener. Weak breaks on both sides so no blank leaf is
// manufactured. States updated BEFORE the pagebreak (state-before-pagebreak rule,
// page-start readers: footer) and a section-level unit-mark dropped AFTER it (the
// rail reads page-anchored <ss-unit> marks, not state) — the sectionopener pattern —
// so the leaf's rail/footer show the morning service, not the tail of Kiddush.
// Display text (title lockup + epigraph) is COMPOSED — flag for Daniel — WAVE-SH.
#cursec.update(5)
#curunit.update(-1)
#caption.update("")
#pagebreak(weak: true)
#unit-mark((sec: 5, unit: -1, cap: ""))
#xref-anchor("shacharit-divider@rh-shacharit")
#{
  // R-0803-471(13): this leaf is a title page and carries no sidebar. R-0803-458(1) reached
  // sectionopener's titleleaf arm and this leaf is hand-built here, so it was the one page in
  // the corpus that kept the accordion beside a bare lockup. Same mechanism, same scope: a
  // page set-rule inside the block the pagebreaks already bound.
  set page(background: none)
  set align(center)
  v(1fr)
  text(font:"David Libre", lang:"he", dir:rtl, size:44pt, weight:"bold", fill:GOLD)[שַׁחֲרִית]
  v(12pt)
  text(size:28pt, weight:"bold", fill:TWID)[#leafglue(SERVICE-LABELS.shacharit)]
  v(22pt); line(length:28%, stroke:1pt+GOLD); v(20pt)
  text(size:10.5pt, style:"italic", fill:MUT)[The world is born again this morning — and we with it.]
  v(1fr)
  v(0.4in)
}
#pagebreak(weak: true)

// ================= 5 · AWAKENING =================
// R-0803-198/199 (2026-08-11): the machzor's morning now diverges structurally from the
// Shacharit volume, so the Awakening prints from the machzor fork
// content/rosh-hashanah/awakening-rh.typ (not content/shared/awakening.typ): Hineni FIRST
// (moved here from the Shofar Service — the leader's own prayer at the threshold of the
// day), then Hareini (moved from the movement's tail), Modeh Ani gains the feminine form,
// and Hineh Mah Tov / Lev Tahor / Hodu are cut. Tallit stays a front-block — WAVE-SH.
#sectionopener(5, "Awakening", "בִּרְכוֹת הַשַּׁחַר",
  [The morning gathers slowly. We wrap ourselves in the tallit, wake body and soul with the
   morning blessings, study a first word of Torah, and begin to warm the room — the shared morning
   liturgy of every day, blessing the plain gift of a working morning before a single great word.],
  // R-0803-488(1) / MK-24: "Chatzi Kaddish" struck — it moves to close P'sukei D'zimra.
  ("Hineni","Hareini","Modah / Modeh Ani","Mah Tovu","Asher Yatzar","Elohai N’shamah","Birchot HaShachar","Birkot HaTorah","Eilu D’varim"),
  epithet: [waking body and soul, blessing the plain morning],
  id: "awakening@rh-shacharit",
  compact: true,
  bare: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-SH.
// R-0803-198 (2026-08-11): Hineni MOVED here from the Shofar Service (was before
// shofar.typ) — the first Awakening unit. R-0803-444(8) (2026-08-17): its id is now
// awakening.hineni@rh-shacharit, no longer the stale shofar. stem — WAVE-SH.
// R-0803-491(3) (Daniel, 2026-08-20) — E3: THE EXCERPT PRINTS HERE. hineni.typ is now a
// function with two modes over one copy of the text; this call takes the first and last
// stanza and the teaching footnote, and points at the full meditation at the back.
#import "content/rosh-hashanah/hineni.typ": hineni
// R-0803-513(3) (Daniel, RN-7, 2026-08-24): "We worked to get Hineni under one page,
// except it's on two." THE COMPACTION PRIMITIVE, R-0803-205's: block/par spacing only,
// SCOPED to the hineni+tallit pair by this content block, at the measured 8pt. No word of
// text changes, and nothing outside these two calls sees the set rules.
#[
#set block(spacing: 8pt)
#set par(spacing: 8pt)
#hineni(pointer: [The leader’s full meditation is at the back — p. #folio-of("backmatter.hineni-full-text@rh-hineni").])
#include "content/shared/tallit.typ"
]
#import "content/rosh-hashanah/awakening-rh.typ": chatzi-kaddish
#include "content/rosh-hashanah/awakening-rh.typ"
// R-0803-488(1) / MK-24: the #chatzi-kaddish() CALL moved to the end of P'sukei D'zimra
// below — MHN's placement, closing the verses of song and handing to Bar'chu. The
// #import two lines above STAYS WHERE IT IS: an import's position is not a print
// position. The Awakening now ends on Eilu D'varim.

// ================= 6 · P'SUKEI D'ZIMRA =================
// Shared verses of song in the ruled canonical order (R-0803-111), then the
// RH-specific HaMelech — the reader lifts Shochein Ad (just sung) into the coronation
// entrance that begins the High Holy Day morning — and Yishtabach seals (R-0803-130).
#sectionopener(6, "P’sukei D’zimra", "פְּסוּקֵי דְּזִמְרָה",
  // R-0803-488(6) / MK-02: the blurb and the epithet are REPLACED, not left to wait. Both
  // are dead text under bare: true and both had become false — the old blurb promised
  // "psalms and praises" where three psalms remain, and named the reader lifting a single
  // word "out of the daily psalms", which was Shochein Ad, now cut. R-0803-456(6)'s
  // precedent is to cut rather than let a stale string wait for someone to un-bare an
  // opener. Both replacements are composed and ride Daniel's veto register, each named.
  [Three psalms and the blessings that frame them, carrying us from waking into prayer. Then
   the reader walks in on a single word — #emph[HaMelech], "the Sovereign" — and the
   coronation morning begins.],
  ("Baruch She’amar","Psalm 121","Psalm 27","Ashrei","Psalm 150","Yishtabach","Chatzi Kaddish"),
  epithet: [three psalms, and the coronation lift],
  id: "psukei@rh-shacharit",
  compact: true,
  bare: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-SH.
// R-0803-472(3): THE STANDFIRST GOES. R-0803-456(2) added it as the one call site of a new
// device; R-0803-471(1) then retired the whole category of section-level prose above the
// liturgy, and Daniel named this instance directly: "'verses of song: psalms and praises'
// -- i thought we removed all of these. REMOVE IT/THEM." The blurb four lines above still
// prints nowhere (the opener is bare: true), so the words are gone from the page entirely.
// N-13 CLOSES by deletion rather than by device. standfirst() now has no call site and
// should be deleted from book.typ by whoever next touches it.
// R-0803-130: the machzor arranges the shared reserve BY REFERENCE (the
// Shacharit pattern of content/shacharit/full-psukei.typ) in the ruled
// canonical order (R-0803-111), with HaMelech at its witnessed seat: after
// Shochein Ad, before Yishtabach, which seals P'sukei last (Machzor RH
// Ashkenaz morning node order, Nishmat -> HaMelech -> Yishtabach -> Bar'chu).
// content/shared/psukei-reserve.typ is untouched: its self-call order now
// prints for no volume, and every call here is at defaults, so each unit's
// sec/id/rendered bytes are exactly what the raw include produced.

// R-0803-251.6's Psalm 100 precedent governs, verbatim: "The import stays." Every name
// below is still imported even where its call is gone, so psukei-reserve.typ is untouched
// and the Shabbat-morning volume's printing is byte-identical.
#import "content/rosh-hashanah/psalm-27-rh.typ": psalm-27
#import "content/rosh-hashanah/hamelech.typ": hamelech-entrance, hamelech-runin
#import "content/shared/psukei-reserve.typ": baruch-sheamar, hodu-davids-song, mizmor-shir, ashrei, psalm-146, psalm-147, psalm-148, psalm-149, psalm-150, yehi-chevod, az-yashir, nishmat-kol-chai, shochein-ad, yishtabach, psalm-100, psalm-91, psalm-92, psalm-93, psalm-84

#baruch-sheamar(interleave: true, abridge: true)  // R-0803-200: the opt-in interleaved English. R-0803-487(1): MHN's abridgment — WAVE-MK.

// R-0803-487(1) / MK-06: Psalm 121:1-2 — MHN's addition, and NEW TO THIS BOOK. Not
// traditionally part of the verses of song; here because Mishkan HaNefesh puts it here.
// Hebrew from Sefaria (MAM) through the house converter, verified at landing; the two
// transliterations and the two English verses are COMPOSED and veto-listed.
// R-0803-513(9) (Daniel, RN-10, 2026-08-24): PSALM 121 AND PSALM 27 COME WHOLE
// ONTO ONE PAGE. The pair overflowed by a single line. R-0803-205's compaction
// primitive -- block/par spacing only, SCOPED to the two units by this content block --
// pulls the line back. Not one word of text changes, and nothing outside the pair sees
// the set rules. Ashrei's three pages stand, accepted (RN-10); Baruch She'amar is
// already one page and is untouched.
#[
#set block(spacing: 9pt)
#set par(spacing: 9pt)
#include "content/rosh-hashanah/psalm-121-rh.typ"

// R-0803-487(1) / MK-07: the SECOND, ABRIDGED appearance of Psalm 27 — vv. 1 and 4, MHN's
// Elul-season selection. Both are MID-STANZA cuts in all three columns (the file groups
// vv. 1-3 and 4-5 into one stanza each), which is why `verses:` and not `only:`.
// newpage: false — a two-verse unit forcing a fresh page is exactly the near-empty page
// R-0803-485(1) forbids. The full psalm keeps its Erev Concluding printing untouched, with
// the v14 season footnote at that seat and no second copy here (R-0803-489(2)).
#psalm-27(sec: "P’sukei D’zimra", id: "psukei.psalm-27@rh-shacharit",
  verses: ("1", "4"), newpage: false)
]   // R-0803-513(9): close the Psalm 121 + Psalm 27 compaction scope

// R-0803-211 (2026-08-11): Ashrei design rework — verse-flow setting — WAVE-MIN.
#ashrei(flow: true)

// R-0803-514(1) (Daniel, RN-10, 2026-08-24): this volume takes the verse-flow setting --
// each English line under the verse it renders. The all-Hebrew-then-all-English wall
// retires here and nowhere else; both Shabbat volumes keep the default and are
// byte-identical, verified against their feed goldens.
#psalm-150(flow: true)

// R-0803-489(2) / MK-25: the entrance, then its run-in as YISHTABACH'S PRELUDE — so B'fi
// y'sharim is filed under Yishtabach, MHN's attribution. Same words, same order; the header
// moves and nothing else does. hamelech.typ carries its own runway whole and unedited, and
// HaEl b'taatzumot uzecha is NOT added (R-0803-489(1), MK-08 = zero edits).
// Nishmat's body is cut in full by not calling nishmat-kol-chai, above — our HaMelech does
// not descend from Nishmat, so nothing else is required.
#yishtabach(abridge: true, prelude: hamelech-entrance() + hamelech-runin())
                    // R-0803-487(1): the opening words + the FULL chatimah; the fifteen
                    // synonyms print in ENGLISH ONLY. The pairing-convention break is the
                    // one place in three volumes where the two columns do not correspond —
                    // MHN's choice, adopted by ruling, and NAMED on Daniel's veto list.

// R-0803-488(1) / MK-24: the Chatzi Kaddish MOVED here from the end of the Awakening —
// MHN's placement in full, closing P'sukei D'zimra and handing to Bar'chu. Its text, its
// footnote and its name-keyed rail caption all travel unchanged; the caption ("A seam in
// the service — one movement closes, and the next begins.") is still true in the new seat.
// The id re-key is R-0803-204's class (Kaddish Shalem's concluding. -> amidah.), and the
// old id psukei/awakening.chatzi-kaddish@shabbat-shacharit was confirmed absent from
// required-units.json BEFORE the move — torah-service-rh's own cut set that precedent.
// R-0803-494(4): the shared default note still says this Kaddish "closes the morning
// blessings before P'sukei D'zimra ... begin" — true in the Awakening seat it came from,
// FALSE in the seat MK-24 gave it. A per-caller note: says what is true at THIS seat,
// which is the whole purpose of the mechanism; the shipped default stays the default for
// every other caller, including Shabbat Shacharit, where it is still true. Only the seat
// clause changes — the teaching sentence after it is the shipped bytes, unaltered.
#chatzi-kaddish(sec: "P’sukei D’zimra", id: "psukei.chatzi-kaddish@rh-shacharit",
  note: [The Chatzi (Half) Kaddish marks a seam in the service; here it closes P'sukei D'zimra, the psalms of praise, and hands us to Bar'chu. Though famous as a mourner’s prayer, the Kaddish names no death: it is everyday Aramaic, at heart a communal yearning for a world made whole.])

// ================= 7 · SH'MA & ITS BLESSINGS =================
#sectionopener(7, "Sh’ma & Its Blessings", "שְׁמַע וּבִרְכוֹתֶיהָ",
  [The heart of the morning: Israel's watchword of God's oneness, wrapped in blessings for the One
   who forms light, who loves us through Torah, and who redeems. We rise for Bar'chu and move
   through creation, revelation, and redemption to the Sh'ma itself.],
  // R-0803-488(5) / MK-17: the new peer, in print order. The blurb above ("creation,
  // revelation, and redemption") stays true and is not touched.
  ("Bar’chu","Yotzer Or","Ahavah Rabbah","The Sh’ma","V’ahavta","Emet v’Yatziv","Mi Chamocha"),
  epithet: [one God: light, love, freedom],
  id: "shma@rh-shacharit",
  compact: true,
  bare: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-SH.
#include "content/rosh-hashanah/shma-blessings.typ"

// ================= 8 · THE AMIDAH =================
// R-0803-456(6) hygiene (was residual N-06): the silent-Amidah pace phrasing that
// R-0803-449(1) bans from print was carried in this blurb as dead text under bare: true.
// It is CUT here, not rewritten, so that un-baring a machzor opener can never resurrect
// a banned string in print. Re-read R-0803-449(1) before restoring any pace wording.
#sectionopener(8, "The Amidah", "עֲמִידָה",
  [The prayer of prayers — on this day, the Amidah of #emph[Yom HaZikaron], the Day of Remembrance.
   We pray it silently: the ancestors and the plea to be remembered for life;
   the holiness of the day, where holy God becomes holy Sovereign; the coronation of _Uv'chein_;
   and — in the reader's repetition — #emph[Un'taneh Tokef], the still center of the morning.],
  // R-0803-204 (2026-08-11): "Kaddish Shalem" appended — the Full Kaddish now seals the
  // morning Amidah directly after Avinu Malkeinu (moved out of the Concluding) — WAVE-SH.
  ("The Silent Amidah","Avot v’Imahot","G’vurot","K’dushat HaShem","Uv’chein","Un’taneh Tokef","K’dushah","K’dushat HaYom","Avodah","Modim","Sim Shalom","Elohai N’tzor","Avinu Malkeinu","Kaddish Shalem"),
  epithet: [standing close, each in our own silence],
  id: "amidah@rh-shacharit",
  compact: true,
  bare: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-SH.
// Un'taneh Tokef now renders inside amidah-silent-rh.typ (GATE-4a — the Kedushah
// of K'dushat HaShem, before K'dushat HaYom); no longer a standalone include here.
// Called as a function (Wave 3, UT-optional) — morning uses the defaults.
#amidah-silent-rh()
// RH-CMP-COV-2-4 (GATE-4, Daniel 2026-07-27): Avinu Malkeinu directly follows the
// Amidah, where the received order puts it — not at the end of the morning. The
// function lives in concluding-rh.typ (Mincha repeats the same sung set, RH-MIN-3);
// the morning call takes the defaults, which are now THIS placement, ark: false.
#avinu-malkeinu-rh()
// R-0803-204 (2026-08-11): Kaddish Shalem MOVED here from the Concluding — the Full
// Kaddish seals the morning's Amidah directly after Avinu Malkeinu, before the Torah is
// taken out (its call in concluding-rh.typ is removed). The id is RENAMED
// concluding.kaddish-shalem@rh-shacharit → amidah.kaddish-shalem@rh-shacharit (section
// move; not in required-units) and the note is RECOMPOSED for the new position — both
// flagged for Daniel — WAVE-SH.
#kaddish-shalem(sec: "The Amidah", id: "amidah.kaddish-shalem@rh-shacharit", note: [Kaddish comes in sizes. The Half-Kaddish marks a seam; this, the Full Kaddish, seals the morning's Amidah — its distinctive sentence, _titkabel_, dares to ask that everything just prayed be received — before the Torah is taken out.])

// ================= 9 · THE TORAH SERVICE =================
#sectionopener(9, "The Torah Service", "סֵדֶר קְרִיאַת הַתּוֹרָה",
  [We sing the ark open, name the ways of mercy three times, and carry the Torah out through the
   room — the Sh'ma to a raised scroll, and a procession close enough to reach. The
   reading is the one place the two days part: Day 1, Isaac is born and Ishmael is heard in the
   wilderness; Day 2, the hardest story of the year — a father, a son, a mountain, and a voice that
   stops the knife. The prophets answer with a mother's weeping and the promise the children come home.],
  // RH-1CD-2: the ark-opening and procession set. This list must match the manifest's
  // Torah-Service `units` and the document order inside torah-service-rh.typ.
  // R-0803-202c (2026-08-11): "B’rich Sh’meih" removed — the unit is cut from
  // torah-service-rh.typ (parallel WAVE-SH edit) — WAVE-SH.
  ("Ein Kamocha","Vay’hi Binso’a",
   "Taking Out the Torah",
   "Sh’ma","L’cha Adonai HaGedulah",
   // R-0803-247 / P2-SHATZ-MZ-519 — kept in sync with the manifest's units list.
   "Called to the Torah","Blessing Before the Torah",
   "Torah Reading · Day 1","Torah Reading · Day 2","Blessing After the Torah",
   "Mi Shebeirach","V’zot HaTorah",
   "Haftarah Blessing","Haftarah · Day 1","Haftarah · Day 2",
   "Blessings After the Haftarah","Y’halelu","Eitz Chayim"),
  epithet: [the ways of mercy, and the story we do not look away from],
  id: "torah@rh-shacharit",
  compact: true,
  bare: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-SH.
#include "content/rosh-hashanah/torah-service-rh.typ"

// ================= 10 · THE SHOFAR SERVICE =================
// RH-1CD-4 (Daniel 2026-07-27): the sounding follows the Torah reading and haftarah,
// per the received order (Rambam, Hilchot Shofar 3:10; the Metsudah node order). The
// section index, the manifest's _units order and the service's `sections` list all
// have to agree with this document order — see editions/shirei-tshuvah.typ.
// R-0803-226 (Daniel's revoked-exemption ruling, 2026-08-12): NO section may open on
// a page whose facing leaf is blank — the title flows straight into Malchuyot on the
// SAME physical page. The forced verso jump Malchuyot's own spread:"scene" flag used
// to fire (inside startprayer, AFTER the title) is moved to HERE, in front of the
// section title, so the title's own weak pagebreak(weak:true) is not the only thing
// standing between it and an odd landing. Malchuyot's own call in shofar.typ uses a
// local no-break clone (startprayer-flow) so it does not ALSO force a second jump —
// see shofar.typ. Same idiom as WAVE-FINAL's stanza-flow(): a local clone, not a
// book.typ edit.
// R-0803-473(3): the pagebreak(to: "even") that stood here is DELETED — same void premise
// as its sibling in shofar.typ. R-0803-473(2) keeps the shofar service whole and in one
// place; only the forced leaf parity goes.
#sectionopener(10, "The Shofar Service", "סֵדֶר תְּקִיעַת שׁוֹפָר",
  // R-0803-198 (2026-08-11): Hineni moved to the Awakening (the leader's own prayer at
  // the morning's threshold) — its item, include and the blurb's closing sentence
  // ("The one who leads walks in first, singing Hineni.") removed here — WAVE-SH.
  [Three times we sound the shofar, and three times we say why. First that we are not what the
   world is for — _Malchuyot_; then that what we remember lays a claim on us — _Zichronot_;
   then that the shofar calls us toward a redeemed world, even when we have trouble believing in
   one — #emph[Shofarot].],
  ("Psalm 47","Malchuyot","Hayom Harat Olam · Malchuyot","Zichronot","Hayom Harat Olam · Zichronot",
   "Shofarot","Hayom Harat Olam · Shofarot"),
  epithet: [our smallness, our obligation, the world still coming],
  id: "shofar@rh-musaf",
  compact: true,
  bare: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-SH.
#include "content/rosh-hashanah/shofar.typ"

// ================= 11 · CONCLUDING =================
#sectionopener(11, "Concluding", "סִיּוּם",
  [We gather what the morning has opened. We answer
   #emph[Amen] to eight askings that each begin #emph[today], sing Ein Keloheinu, bow
   the great bow of Aleinu — the sovereignty-song that was born on this very day — hold our dead in
   the community's arms, and (on the second day) bless a new fruit and the moment of arriving. Adon
   Olam and Yigdal carry us out as gently as the day drew us in.],
  // R-0803-204 (2026-08-11): "Kaddish Shalem" removed — the Full Kaddish moved to the
  // Amidah section, directly after Avinu Malkeinu — WAVE-SH.
  ("Hayom T’am’tzeinu","Ein Keloheinu","Aleinu","Mourner’s Kaddish","Shehecheyanu","Birkat Kohanim","Adon Olam","Yigdal"),
  epithet: [asking, singing, bowing, remembering — and into the year],
  id: "concluding@rh-shacharit",
  compact: true,
  bare: true)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-SH.
#include "content/rosh-hashanah/concluding-rh.typ"

// ================= 12 · MINCHA · DAY 1 =================
// A real afternoon service (RH-MIN-1), built entirely from reused parameterized
// units (Wave 3): Ashrei + Chatzi Kaddish → the HHD Amidah minus Un'taneh Tokef
// (RH-MIN-5, Sim Shalom) → Avinu Malkeinu repeated (RH-MIN-3) → Full Kaddish →
// plain Aleinu → Mourner's Kaddish. "mincha." stem / @rh1-mincha. Tashlich is a
// separate back-of-book section (RH-MIN-2), not part of this flow.
// R-0803-251.5 / P2-CRC-MZ-517 -- see the note in the manifest’s _services.
#sectionopener(12, leafglue(SERVICE-LABELS.mincha), "מִנְחָה לְרֹאשׁ הַשָּׁנָה",
  [The same service both afternoons. On the first day we continue to the water for Tashlich;
   on the second, the day is let go with Havdalah. We gather again — Ashrei, and the silent Amidah of #emph[Yom
   HaZikaron], the Day of Remembrance (its seven blessings, without the morning's Un'taneh Tokef) —
   and #emph[Avinu Malkeinu] again, this time before the open ark. Then the day turns toward the
   second evening.],
  ("Ashrei","Chatzi Kaddish","The Silent Amidah","Avot v’Imahot","G’vurot","K’dushat HaShem","Uv’chein","K’dushah","K’dushat HaYom","Avodah","Modim","Sim Shalom","Elohai N’tzor","Avinu Malkeinu","Kaddish Shalem","Aleinu","Mourner’s Kaddish","Birkat Kohanim"),
  epithet: [the day leans toward evening],
  id: "mincha@rh1-mincha",
  compact: true,
  bare: true,
  // R-0803-501(3) (Daniel, 2026-08-21): the full centered title-leaf
  // treatment Erev Ma'ariv and Shacharit already carry -- one look, five
  // services. `compact`/`bare` stay beneath it inert, as on the Erev leaf.
  titleleaf: true, leafsize: 28pt)  // R-0803-188 (2026-08-11): opener reduced to bare heading — WAVE-MIN.
                                    // R-0803-513(14): 28pt, matching the hand-built Shacharit leaf.
#mincha-rh()

// R-0803-207 (2026-08-11): Ma'ariv Day 2 (formerly sectionopeners 13-16 — Sh'ma &
// Its Blessings, Amidah, Concluding, Kiddush — and their startprayer/candle-blessing/
// maariv-rh/amidah-maariv-rh/concluding-maariv-rh/kiddush-maariv-rh calls) is CUT —
// WAVE-M2H. Daniel, Q-6: "cut day 2 and just incorporate whatever small things are
// needed." Diff-measured 2026-08-11 against Day 1's rendering: Day 2 was a strict
// subset of Day 1 except three genuine differences, which are folded into the Day-1
// render as bracketed second-night material instead (their source stays in the
// night-2 branches of the shared functions — never retyped):
//   · the second-night kindling rubric (candles-rh.typ), after Day 1's blessing —
//     #candle-blessing() call below, and in FULL.typ immediately after it.
//   · Vatodi'einu — Havdalah folded into the Amidah when the second night follows
//     Shabbat (amidah-maariv-rh.typ K'dushat HaYom) — now unconditional there.
//   · the Yaknehaz fire/separation blessing + the new-fruit Shehecheyanu rubric
//     (kiddush-maariv-rh.typ) — now unconditional there.
// The four day-2 sections, their _units/_services rows, _spread/_captions entries and
// the "Ma'ariv · Day 2" service alias are removed from editions/shirei-tshuvah.typ
// (synced in liturgy-map/CAPTIONS.md). Indices renumbered NOTHING: sectionopener idx
// values are used only to key into ed.sections/ed.units by POSITION for the current
// service's own opener grid (service-of() filters by service, not by a contiguous idx
// range), and shirei-tshuvah has no golden feed fixture wiring opener-count to a
// literal section count. BUT idx is NOT just a display label: sectionopener's compact
// grid calls service-of(ed, idx), which indexes ed.units.at(idx) BY POSITION — removing
// the four day-2 array entries shifts every later unit's position, so idx 17/18 threw
// "array index out of bounds" (measured: ed.units now has 15 entries, positions 0-14).
// idx therefore CANNOT keep gaps here — RENUMBERED: sectionopener 17 (Havdalah) -> 13,
// 18 (Tashlich) -> 14, matching their new positions in _units (12 Mincha, 13 Havdalah,
// 14 Tashlich). Reported per the order's instruction.

// ================= 13 · HAVDALAH (Wave 4, RH-HAV-1..4) =================
// The close of the two days. SHORT festival→weekday form (wine + Hamavdil, no
// spices/flame) as the main text; intro comfort verses; BOTH closing songs
// (Hamavdil piyut + Eliyahu HaNavi); a bracketed Shabbat-style fallback and the
// Day-2-into-Friday corner-case rubric. Content in content/rosh-hashanah/havdalah-rh.typ.
#sectionopener(13, leaflabel(SERVICE-LABELS.havdalah), "הַבְדָּלָה",
  [When the two days close, we part the holy from the ordinary and carry the year's opening out
   into the days ahead. On a festival's close we bless over wine and say the blessing of separation —
   then sing the day out, toward pardon and toward Elijah.],
  ("Havdalah",),
  epithet: [holy from ordinary, and out into the year],
  id: "havdalah@rh-havdalah",
  compact: true,
  bare: true,
  // R-0803-501(3) (Daniel, 2026-08-21): the full centered title-leaf
  // treatment Erev Ma'ariv and Shacharit already carry -- one look, five
  // services. `compact`/`bare` stay beneath it inert, as on the Erev leaf.
  titleleaf: true)  // R-0803-208 / R-0803-188 (2026-08-11): Havdalah as its own liturgy, bare heading — WAVE-M2H.
#include "content/rosh-hashanah/havdalah-rh.typ"

// ================= 14 · TASHLICH · DAY 1 (back-of-book, RH-MIN-2) =================
// A standalone back-of-book section: the RH-afternoon ritual at living water.
// Micah 7:18-20 (chanted, ta'amim) + Ps 118:5-9 (reused verbatim from Hallel).
// Its own service ("Tashlich · Day 1") so the rail names it; used at the first
// afternoon, kept at the back as a standalone.
#sectionopener(14, leaflabel(SERVICE-LABELS.tashlich), "תַּשְׁלִיךְ",
  [Standing beside living water, on the afternoon of the first day, we let go of the year's weight.
   We read Micah's promise — that God casts all our sins into the depths of the sea — and Hallel's
   cry from the narrow place, answered by the wide-open. Then the current takes what we are done carrying.],
  ("Tashlich",),
  epithet: [the year's weight, given to moving water],
  id: "tashlich@rh1-tashlich",
  compact: true,
  bare: true,
  // R-0803-501(3) (Daniel, 2026-08-21): the full centered title-leaf
  // treatment Erev Ma'ariv and Shacharit already carry -- one look, five
  // services. `compact`/`bare` stay beneath it inert, as on the Erev leaf.
  titleleaf: true)  // R-0803-188 (2026-08-11): remaining opener reduced to bare heading — WAVE-M2H.
#tashlich-rh()

// ============ 15 · HINENI · FULL TEXT (back-of-book, R-0803-491(3)) ============
// E3 of the gathering sitting: the service prints Hineni's first and last stanza; the
// whole meditation is here, for whoever leads. Same source, `mode: "full"` — not one
// Hebrew byte is duplicated. Single-unit section on the Tashlich/Havdalah pattern, so
// R-0803-471(2) suppresses the duplicate unit header and this opener's lockup titles
// the page. The closing English prints WITHOUT the teaching footnote: that note prints
// once, in the service, where a reader meets the prayer.
#sectionopener(15, "Hineni · Full Text", "הִנְנִי",
  [The whole of the prayer the one who leads says before leading — set here in full,
   because the service keeps only its opening and its seal. It is nobody's obligation but
   the leader's, and nobody's business but theirs; it is printed so it can be prayed.],
  ("Hineni · Full Text",),
  epithet: [the prayer before the praying],
  id: "hineni-full-text@rh-hineni",
  compact: true,
  bare: true)
// newpage: FALSE, deliberately, and for the same reason census item 15 exists: this is a
// single-unit section whose header is suppressed by R-0803-471(2), so a page break here
// would leave the opener alone on its leaf. Measured: with newpage true the opener took
// phys 202 by itself. The text starts under the opener's lockup instead.
#hineni(mode: "full", sec: "Hineni · Full Text", unit: "Hineni · Full Text", id: "backmatter.hineni-full-text@rh-hineni", newpage: false)

// ================= 16 · WHEN ROSH HASHANAH FALLS ON SHABBAT (addendum) =================
// R-0803-512 (Daniel, 2026-08-24, READ-WAVE-2), amended by R-0803-519(4) and R-0803-520(3):
// the FIVE Shabbat-conditional blocks leave the evening service and gather here, V’shamru
// FIRST, in service order. Built on the Hineni-Full-Text pattern (section 15
// above): its own section in the registry, its own claimant in the services layer, its own
// AR-3 ids, rail entries and caption rows. NOT ONE BYTE OF LITURGY MOVED FILE OR LINE --
// each mover is bound where it has always lived and CALLED from here, so the four call
// sites are the whole of the change. Each vacated seat carries a one-line reference with
// the live page number via folio-of(), the device Hineni's excerpt and the candle-blessing
// pointer already prove. Parentheticals stay in flow: shb() word toggles, slash forms and
// the second-night Shehecheyanu label at Kiddush are untouched -- only full blocks moved.
// THE HEADING, THE BLURB, THE EPITHET AND THE FOUR CAPTION ROWS ARE COMPOSED and ride
// Daniel's veto register. The Hebrew is not composed pointing: kesheChal and baShabbat are
// Kitzur Shulchan Arukh 120:6's own pointed bytes, and Rosh Hashanah is this book's own.
#sectionopener(16, "When Rosh Hashanah Falls on Shabbat", "כְּשֶׁחַל רֹאשׁ הַשָּׁנָה בַּשַׁבָּת",
  [Five blocks of the evening liturgy belong only to the years when Rosh Hashanah touches
   Shabbat — three when the first night falls on it, two when the second night follows it. They
   are gathered here so the service reads straight through in the years they are not said, and
   so whoever leads can find all five in one place in the years they are.],
  ("V’shamru","Vayechulu & Me’ein Sheva","Vatodi’einu",
   "Vayechulu at the Kiddush","Yaknehaz"),
  epithet: [the years the two holinesses meet],
  id: "addendum@rh-shabbat",
  compact: true,
  bare: true)
#vshamru-rh()
#meein-sheva-rh()
#vatodieinu-rh()
#kiddush-vayechulu-rh()
#yaknehaz-rh()

#import "content/shared/colophon.typ": colophon
#colophon(
  printing: context ss-edition.get().printing.full,
  // R-0803-194 (2026-08-11): amended so the colophon stays true once the
  // Torah/Haftarah readings can print the full licensed RJPS translation
  // (reading-translations-local.typ) — WAVE-SH.
  // R-0803-254 / W1-1: the sentence is now COMPOSED in shared/colophon.typ. This volume
  // declares only what it knows — the RJPS readings — and the healing carve-out is
  // DERIVED from the verses selector below, so the two cannot drift apart again.
  sources-lead: [Hebrew texts follow the Masoretic text and standard siddurim, with
    emendations this book names where they occur.],
  sources-except: ([the Torah and Haftarah reading translations, from THE JPS TANAKH:
    Gender-Sensitive Edition (JPS, 2023), via Sefaria (CC BY-NC)],),
  title: [#emph[Shirei Tshuvah]],
  made: [was edited by Rabbi Daniel Bogard of Central Reform
    Congregation, St. Louis: liturgy curated and arranged, translations,
    transliterations, teaching notes, and design.],
  series: [One of the #emph[Shirei Tfilah] books, adapted from #emph[Shirei Shabbat].],
  standing-on: [This book stands on Central Reform Congregation’s 2008 High Holy Day machzor
    and on the people who made this congregation’s prayer — Rabbi Susan Talve, who founded CRC
    and taught it how to pray these days, and Bonia Shur, whose music CRC commissioned and
    still sings.],
  // R-0803-242 item 1: the machzor's healing text arrives through the VERSES selector
  // (shared/torah-service-body.typ), so the colophon reads that selector's state.
  // R-0803-278: the machzor names itself, and its making paragraph takes the two
  // approved substitutions — the family sentence at the open, the general noun at the close.
  self-noun: "machzor",
  making-open: [This machzor, and the siddur family it belongs to, are — as far as we can
    tell — the first Jewish prayer books that were coded rather than merely edited.],
  making-close: [build a prayer book of their own from it],
  healing-via: "verses")

// ===================== TRAILING LEAF (R-0803-242 item 2) =====================
// P2-PRINT-MZ-501 (CRIT): the interior block was 245 pages — an ODD count — and a
// perfect-bound block is made of leaves, so it can only have an EVEN number of sides.
// The colophon was the front of leaf 123 and the back of that leaf did not exist in
// the file: every perfect-bound flow imposes in even pages, so a 245pp upload is
// either rejected at prepress or silently padded with BARE STOCK — the one side in
// the book carrying no PARCH flood, which against a full-bleed cream ground reads as
// a manufacturing fault. R-0803-233 rules out a full blank page in Daniel's own
// words, so the leaf is given ink, following the R-0803-239 half-title precedent
// (wordmark-consistent, no repagination). Appended at the very END: nothing above it
// moves, so no page-anchored finding of the gauntlet is invalidated.
//
// SWAPPABLE: everything between the two markers below is the leaf's content and
// nothing else depends on it. The Wave-2 sitting may replace this block outright
// (the CRC longtimer's colophon-thanks ask) without touching parity or pagination.
//
// PARITY NOTE (R-0803-485(4), 2026-08-19): this leaf no longer settles the count. The 245
// named above WAS the interior at R-0803-242's tree; R-0803-485(2),(3) closed the interior
// at 244, so this leaf now lands the volume on an ODD 245 and the deliberate pad at the
// very end of this file is what ships it EVEN at 246 -- inked with THIS block, and
// swappable with it, under R-0803-486(1).
//
// SUPERSEDED 2026-08-20 (R-0803-494(1), the pre-ruled fallback): this leaf settled the
// count again and the pad went OFF. The Mishkan swap and the V3 revert put the interior at
// 201, so this leaf shipped the volume EVEN at 202 by itself, and `parity-pad: false`
// turned the terminal pad off because with it the volume would have been an ODD 203.
// Measured at that ship tree: 202pp, 0 stderr, ZERO pages below the 0.5% body band.
//
// SUPERSEDED A THIRD TIME, AND THE PAD IS OFF AGAIN (R-0803-507(1)(2), 2026-08-21):
// the five severance closures spend three interior pages, 205 -> 208, and 208 is EVEN
// by itself, so `parity-pad: false` and this leaf settles the count alone once more.
// Measured at that closing tree: 208pp with the pad off against an ODD 209 with it on
// -- exactly one leaf apart, neither carrying a page below the 0.5% body band. The
// paragraphs below are kept as the record of the trees they measured.
//
// SUPERSEDED 2026-08-21, AND THE PAD WAS BACK ON (R-0803-501(3) then R-0803-504, both
// 2026-08-21). The service title leaves and the legend rewrite took the interior to 207,
// the pad came on for 208 EVEN, and then the legend compacted back to one page and the UT
// verso un-materialized with it: the interior is 205, ODD again by a different route, and
// the pad ships the volume EVEN at 206. Measured at this order's closing tree: 206pp, 0
// stderr, ZERO pages below the 0.5% body band in either lane. THE FLAG'S STATE LIVES IN
// EXACTLY ONE PLACE -- `parity-pad` in the edition manifest, whose own dated log carries
// the reasoning -- and the paragraph above is kept as the record of the tree it measured,
// not as a description of this one.
// The figures in the paragraph above (245/244/246) are the arithmetic of the tree they
// were measured on and are kept as the record of it, not as a description of this one.
#pagebreak()
// --- leaf content: BEGIN (swappable) ---
#{
  set align(center)
  v(1fr)
  context text(size:9.5pt, tracking:3pt, fill:GOLDD, weight:"bold")[#upper(ss-edition.get().series)]
  v(16pt)
  context text(font:"David Libre", lang:"he", dir:rtl, size:36pt, weight:"bold", fill:GOLD)[#ss-edition.get().title.he]
  v(13pt)
  line(length:24%, stroke:0.9pt+GOLD)
  v(13pt)
  context text(size:13pt, weight:"bold", fill:TWID, tracking:2.4pt)[#ss-edition.get().wordmark]
  v(7pt)
  text(size:10.5pt, style:"italic", fill:MUT)[A machzor for Rosh Hashanah]
  v(1fr)
  text(size:9pt, style:"italic", fill:MUT)[Central Reform Congregation, St. Louis.]
  v(0.5in)
}
// --- leaf content: END (swappable) ---

// ========== PARITY PAD (R-0803-485(4) as amended by R-0803-486(1)) ==========
// THE PAGE DOCTRINE, R-0803-485(1): no blank or nearly-empty page anywhere in a
// volume's INTERIOR; a parity pad, when one is needed, is a deliberate leaf at the
// VERY END of the volume and nowhere else. R-0803-485(2)/(3) closed this volume's
// interior -- the trailing leaf above included -- at an ODD 245, so one leaf is
// added here to ship an EVEN 246. P2b asserts even on the SHIPPED count.
//
// R-0803-486(1): THIS LEAF IS INKED, NOT BLANK. R-485(4) first ruled it a deliberate
// blank, and a blank page cannot pass tools/ink_gate.py, which enforces R-0803-224
// and -233 with a 0.5% sheet-ink band and NO exemption mechanism by design (the blank
// form measured 0.00%, a furniture-only form 0.08%). The gate is right and keeps its
// design, because R-0803-242 item 2 had already solved this in the leaf directly
// above -- "R-0803-233 rules out a full blank page in Daniel's own words, so the leaf
// is given ink" -- so the pad follows that precedent with that leaf's own block.
//
// Mechanism, and why this one (the order left the mechanism to Code):
//   * UNCONDITIONAL, and therefore convergent. A `pagebreak(to:"even")` would pad
//     or not pad depending on where the reflow left the interior -- a pad that
//     appears and vanishes with the layout is not a pad, and would make the shipped
//     count a function of the last edit anyone made. This leaf is always exactly one
//     leaf. If a later wave changes the interior's parity, THIS BLOCK is what gets
//     re-ruled, in one place, deliberately.
//   * The rail and the footer are suppressed with a SCOPED page set-rule, the
//     R-0803-458(1) idiom used by titleleaf() above: without it the leaf printed the
//     series mark, the wordmark and folio 240 (measured), and a folio on a pad hands
//     the pagination gate an unclaimed one. That suppression is why the leaf takes
//     NO folio number even now that it carries text.
//   * `fill:PARCH` is NOT overridden, so the leaf carries the same full-bleed cream
//     ground as every other page. R-0803-242 item 2's concern was BARE STOCK, the one
//     side in the book with no flood.
//   * THE CONTENT IS THE R-0803-242 LEAF'S OWN, REUSED BYTE-IDENTICAL: the edition
//     series mark, the Hebrew title, the gold rule, the wordmark, and the two italic
//     lines. NO NEW WORDS ARE COMPOSED HERE -- every word on this page is already
//     shipping on the page before it, which makes the pair a quiet terminal spread
//     rather than a new statement at the end of the book.
//
// SWAPPABLE (R-0803-486(1)): everything inside the block below, after the page
// set-rule, is this leaf's content and nothing depends on it. Daniel's colophon-thanks
// -- the CRC longtimer's ask the leaf above already names as its own future content --
// replaces it in ONE edit whenever he writes it, and parity does not move: this is one
// leaf whatever it says.
// Verified AT THE 246pp TREE (2026-08-19, kept as that tree's record): 246pp EVEN, page
// 246 at 0.88% sheet / 1.54% body ink -- the body figure is page 245's exactly, being the
// same block -- NO folio printed, and pages 1..245 text-identical to the 245pp interior:
// nothing above the pad moves. THE PAD IS NOW OFF, so none of those figures describes the
// shipped book; they describe what the pad did when it was on.
//
// R-0803-494(1)'s PRE-RULED FALLBACK, taken 2026-08-20: the pad is now gated on the
// edition manifest's `parity-pad`, DEFAULT TRUE -- so any volume that does not set it
// renders exactly as before, and this is the ONE deliberate place the pad is re-ruled
// (R-0803-485(4) as amended by R-0803-486(1)). The gate reads EDITION, a compile-time
// dictionary imported at the top of this file, NOT context state: the pad must not
// appear and vanish with the layout, which is the whole reason it is not a
// `pagebreak(to:"even")`. shirei-tshuvah sets it FALSE, because after the V3 revert the
// interior lands on 201 and the R-0803-242 leaf makes 202 EVEN without a pad.
#if EDITION.at("parity-pad", default: true) {
pagebreak()
{
  set page(background: none, footer: none)
  set align(center)
  v(1fr)
  context text(size:9.5pt, tracking:3pt, fill:GOLDD, weight:"bold")[#upper(ss-edition.get().series)]
  v(16pt)
  context text(font:"David Libre", lang:"he", dir:rtl, size:36pt, weight:"bold", fill:GOLD)[#ss-edition.get().title.he]
  v(13pt)
  line(length:24%, stroke:0.9pt+GOLD)
  v(13pt)
  context text(size:13pt, weight:"bold", fill:TWID, tracking:2.4pt)[#ss-edition.get().wordmark]
  v(7pt)
  text(size:10.5pt, style:"italic", fill:MUT)[A machzor for Rosh Hashanah]
  v(1fr)
  text(size:9pt, style:"italic", fill:MUT)[Central Reform Congregation, St. Louis.]
  v(0.5in)
}
}

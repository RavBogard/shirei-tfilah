# KNOWN-DIVERGENCES — things that look like defects and are not

**Every review seat reads this file. `CHARTER.md` §3 points here.**

A prayerbook family that shares files across three volumes will contain text that *looks*
inconsistent and is correct. This file is the list. It exists because the campaign has repeatedly
spent findings — and once nearly spent a wrong edit in a shipped book — re-discovering things
already settled.

**How to use it.** Before filing any finding of the form *"X reads one way here and another way
there"*, check this file. If the pair is listed, **do not file it**. If you believe a listed entry
is wrong, say so explicitly as a NOTE naming the entry — do not file it as a fresh discovery.

**How to add to it.** Only a ruling in `liturgy-map/DECISIONS-LOG.md` puts an entry here, and every
entry names its ruling. Claude records; Claude does not decide.

---

## D-1 · Shochein Ad's verb order differs between the morning siddur and the machzor

| file | order |
|---|---|
| `shared/psukei-dzimra.typ` | תִּתְהַלָּל · תִּתְבָּרַךְ · תִּתְרוֹמָם · תִּתְקַדָּשׁ |
| `rosh-hashanah/hamelech.typ` | תִּתְרוֹמָם · תִּתְבָּרַךְ · תִּתְקַדָּשׁ · תִּתְהַלָּל |

**Two received rites, not drift.** `Siddur Ashkenaz, Shabbat, Shacharit, Pesukei Dezimra, Shochen
Ad 3` (also Machzor Vitry, Kol Bo 37:7, and the Haggadah's Nishmat) gives the first; `Machzor Rosh
Hashanah Ashkenaz … The King 2`, RH Day 2, and `Machzor Yom Kippur Ashkenaz … The King 2` give the
second. `Abudarham, Shabbat Prayers, Morning Service 12` explains the High-Holy-Day order: the
double acrostic **י**שרים **צ**דיקים **ח**סידים **ק**דושים = *Yitzchak*, and the verbs' third
letters = *Rivka*, which only reads straight in the HaMelech order.
`Sha'arei Torat Eretz Yisrael on Jerusalem Talmud Berakhot 4:5:5:2` gives the split directly:
Ashkenazim say *tit'halal* on Shabbat and Yom Tov, *titromam* on Rosh Hashanah and Yom Kippur;
Sephardim say *titromam* always.

**The English follows each file's own Hebrew and is correct in both.**
**Ruling:** R-0802-7 WITHDRAWN, 2026-08-03. **This is the entry that nearly cost a wrong edit in
the shipped Shacharit** — the error was comparing one file's Hebrew against the *other* file's
English. A divergence claim between two files requires reading **both** files' Hebrew.

## D-2 · b'rachot say "HaShem"; scripture says "the Eternal"

21 instances of *"Blessed are You, HaShem our God"* across three volumes; **zero** of *"Blessed are
You, the Eternal."* Scriptural quotations in the same units read *"the Eternal."* This is a
**register rule**, not drift — the blessing formula and quoted scripture are different registers.
**Ruling:** R-0802-10.

## D-3 · Third-person *sh'mo* is rendered "that name", not "Your Name"

22 loci (`shared/psukei-dzimra.typ` ×14, `shacharit/hallel.typ` ×7,
`shared/torah-service-body.typ` ×1). RH-1B-14's *"Your Name"* governs only where the **Hebrew
addresses God directly**. Where the Hebrew says *sh'mo* or *shem kodsho*, the English says "that
name" — the house degendering device rendering a third-person suffix. Rendering these as "Your
Name" would be a shift into address the Hebrew does not make.
**Rulings:** R-0802-11 (boundary), R-0802-14 (the one genuine second-person error, at
`hamelech.typ`:26, corrected).

## D-4 · The metegs — 530 U+05BD, of which 347 are meteg proper — and the tofu scan's fallback NOTE

A **ratified condition of the book**, not an outstanding defect. The tofu scan reports it by design.
**Do not "fix" it.** **Ruling:** RH-1A-3a, 2026-07-30.

**Census refreshed 2026-08-14 (R-0803-252.4, finding P2-HEBREW-MZ-505; recounted by Code after
W1-2(h)).** The ratified figure of "242 metegs" no longer describes the machzor, and the population
is not what the label says either. Measured over the 38-file `shirei-tshuvah-FULL` include graph,
comment lines excluded:

| | count |
|---|---|
| **U+05BD total** | **530** |
| of which verse-final **silluq** (in a word carrying sof pasuq U+05C3) | 183 |
| **meteg proper** | **347** |

Per file: `torah-service-rh.typ` 191 (the cantillated Torah/Haftarah — MAM-borne and correct),
`shofar.typ` 188, `psukei-reserve.typ` 41, `maariv-shma.typ` 33, `amidah-silent-rh.typ` 23 (all
inside the Amidah K'dushah island), `hineni.typ` 21, `maariv-rh.typ` 9, `tashlich-rh.typ` 6, and
five files with four or fewer.

Two things this refresh settles, both of which the old entry's single number hid:

1. **U+05BD is two different marks.** It is meteg *and* silluq, and 183 of the 530 are silluq on
   verse-final words in the cantillated readings — i.e. cantillation, not pointing. Wave-0's V-1
   report reached the same conclusion from the other direction: a filter that treats every U+05BD
   as a meteg (or that looks for accents only in 0591–05AF and so misses U+05BD entirely) will
   miscount this book. Any future census must say which of the two it is counting.
2. **The growth is post-ratification, and it is concentrated.** Three liturgical islands —
   `shofar.typ`, `hineni.typ`, and the Amidah K'dushah inside `amidah-silent-rh.typ` — carry metegs
   because they were set verbatim from Metsudah, which points them that way; every other liturgical
   unit in the book is meteg-stripped. Both islands arrived after RH-1A-3a was ratified (the shofar
   wave R-0803-219..231, the Hineni resiting R-0803-198), which is the whole reason the number moved.

The one place this condition broke something was the K'dushat HaYom seal, where `shofar.typ` carried
two metegs its four sibling recurrences did not — fixed under R-0803-250 / P2-HEBREW-MZ-502 in
Wave 1, which is also why `shofar.typ` reads 188 here and 190 in the finding. The seal set is now
byte-identical across every recurrence: a skeleton-grouped diff over the include graph reports 16
recurrence groups and **0** non-identical.

## D-5 · WITHDRAWN 2026-08-09 — the evening volume is no longer print-locked

**R-0803-170 withdrew the print lock.** `shabbat-maariv` is an ordinary volume: it may reflow like
the other two, each with its own golden/floor cycle (R-0803-47, now covering all three). Daniel's
words: *"there is no print lock. Nothing is locked until I print, and I'm not going to print until
it is done how I want it and complete."*

**This entry described a divergence the project was ACCEPTING because the evening could not move.
It can move.** So an evening form that lags a correction already made in Shacharit or the machzor
is no longer "a known, ruled state" — it is ordinary outstanding work, and the right response is a
wave, not a cross-reference.

What survives from the old entry, and only this: the evening still has a GOLDEN fixture, so a wave
that moves it must **re-gold deliberately**, exactly as the other two volumes already do. The
golden is a regression baseline, not a promise about printing.

Anything filed under the old D-5 — "corrected in the morning books, left in the evening" — should
be re-read as a live item. `critiques/rh-campaign/RULINGS-QUEUE.md` §G and its RH-TRANSLIT-043
"locked-shared bind" are the two largest caches.
**Rulings:** R-0803-170 (withdrawal) supersedes R-0803-04. MM-7 and R-0802-12 stand on their own
terms and are unaffected.

## D-6 · The Mi Shebeirach is FOUR files behind TWO selectors, and the lanes differ entirely

**Rewritten 2026-08-14 by Code under R-0803-242 item 3 (verify item V-4). The previous entry
said the two copies "differ **only** in the ruled *bimheira* / *bimhera* fork." Measured, that
was wrong on both counts** — the pair it named differs in almost everything, and the
bimheira fork is not between them. Anyone who reasoned from the old entry (the gauntlet's
own skeptic did) concluded the two lanes were near-identical and could not see the leak.

**The file graph.** Two independent generated selectors, both written by
`build/select-mi-shebeirach.sh`, both gitignored:

| selector | included by | licensed target | public target |
|---|---|---|---|
| `shared/mi-shebeirach.typ` | `shirei-shabbat-FULL.typ` **only** (the evening) | `mi-shebeirach-local.typ` | `mi-shebeirach-placeholder.typ` |
| `shared/mi-shebeirach-verses.typ` | `shared/torah-service-body.typ` (Shacharit + the machzor) **and** `mi-shebeirach-local.typ` | `mi-shebeirach-verses-local.typ` | `mi-shebeirach-verses-public.typ` |

So the evening reaches the licensed text through **both** selectors in series, while Shacharit
and the machzor reach it through the second one alone. A licensed wrapper over public verses
still prints the classical formula.

**What actually differs.**

- `mi-shebeirach-placeholder.typ` (2454 B) vs `mi-shebeirach-local.typ` (381 B): **not a text
  pair at all.** The placeholder is self-contained — `startprayer` + `rubric` + the classical
  formula inline (2 `stanza` + 1 `engn-near`). The local file is a three-line wrapper:
  identical `startprayer` and `rubric`, then `#include "mi-shebeirach-verses.typ"`. It carries
  **no liturgical text of its own.**
- `mi-shebeirach-verses-public.typ` (1861 B) vs `mi-shebeirach-verses-local.typ` (1302 B): the
  real pair, and they share **nothing but the helper vocabulary.** Different Hebrew (the
  classical *hu y'varech virape et kol hacholim* / *v'yishlach lahem bimheira* against the
  Friedman/Setel *m'kor habracha* couplet), different English, different teaching note, and a
  different block shape — public is `stanza`·`stanza`·`engn-near`; local is
  `stanza`·`eng`·`stanza`·`engn-near`, interleaved as sung (Daniel, 2026-08-04).
- **The *bimheira* / *bimhera* fork is somewhere else entirely.** `bimheira` appears only in
  the *public* copies; the fork is against the RH traditional-formula sub-unit at
  `rosh-hashanah/torah-service-rh.typ:228`, which sets `m'heira`, and that file's own
  ⚠ CHECK comment says so and asks for the reconciliation in the proofing pass.

**Which file must never be quoted.** The old entry said `mi-shebeirach-local.typ`. That is the
wrong file — it is three lines of house scaffolding. The licensed Friedman/Setel text lives in
**`mi-shebeirach-verses-local.typ`**, and that is the file whose contents must never be copied
into a critique, a commit, a feed, or a public artifact.

**The colophon is no longer allowed to assert a lane (R-0803-242 item 1).**
`shared/colophon.typ` now *derives* its healing paragraph from the same selectors, by reading
them (`healing-lane()`), so it cannot go stale. Call sites pass only `healing-via:` — a
structural fact about which selector governs that volume's healing unit
(`"mi-shebeirach"` = the evening, default; `"verses"` = Shacharit and the machzor) — never a
licensing state. Proven 2026-08-14 by compiling both lanes × all three volumes: public lane
prints the classical formula and "…is not printed here"; licensed lane prints the licensed
setting and "…printed here by license."

**Per-edition page counts are not equal.** In the public lane `shabbat-shacharit` is **148pp**;
in the licensed lane it is **146pp** — the public placeholder unit is longer than the licensed
one. Pre-existing, and it is why `check.sh` reports 148 from a placeholder-forced gate and 146
from a live-tree gate in the same run. Do not file that pair as a defect.

**Rulings:** R-0803-242 (this rewrite; the derived colophon) supersedes the descriptive claim of
RH-1CD W3-c, whose licensing intent stands.

## D-7 · The apostrophe glyph is deliberately not swept corpus-wide

`candles-rh.typ` prints curly apostrophes (byte-identical to the locked Shabbat blessing);
Psalm 27 and Hayom T'am'tzeinu print straight ASCII. RH-1CD-19's normalization was **scoped to the
Amidot on purpose**. The lane is ruled and closed. **Ruling:** RH-1CD-19.

## D-8 · Both G'vurot texts print side by side

*m'chayeih hakol* AND *m'chayeih meitim*, in Hebrew and in English, at every instance including the
Me'ein Sheva recap. A unit printing only one branch is a **defect**; a unit printing both is
**correct**. Do not "harmonize" it to one.
**Rulings:** the both-texts ruling of 2026-07-05; RH-1B2-9's third locus, closed 2026-07-30.

## D-9 · "God of our ancestors" is now the only rendering

Swept corpus-wide 2026-08-03, **including Avot v'Imahot**, where the six are named in the next
clause. The Hebrew keeps *avoteinu **v'imoteinu*** — **the Hebrew names both and the English names
neither, deliberately.** Do not file the Hebrew/English asymmetry as a defect.
**Ruling:** R-0803-03.

## D-10 · The transliteration is `la'Adonai` everywhere

The patach under the lamed is Sefaria-verified at each verse. Swept 2026-08-03.
**Rulings:** R-0803-05, HAV-3.

---

## D-11 · The designed-sparse list — 21 pages under 2% ink, and they are THREE classes, not one

*Created 2026-08-14 under R-0803-252.4 (the authorized record-refresh batch). Measured by Code at
`bimheira`-wave HEAD with `build/tools/ink_gate.py --band 2.0`, i.e. the OLD 2% band, so the list is
directly comparable to the 21 pages R-0803-239 was ruled against. The live gate band is **0.5%** and
every one of these pages clears it; nothing here is a gate failure.*

R-0803-239 ruled the band from two-class evidence — blank leaves at 0.07% against designed pages at
0.89%+ — and the record has carried "21 pages" as one undifferentiated set ever since. Measured page
by page, it is three classes with different owners, which is the point of this refresh.

| Class | Pages | What it is | Who owns it |
|---|---|---|---|
| **A · footnote tail alone** | maariv **60, 65** · machzor **50** · shacharit **33, 94, 100** | The unit's liturgy ended on the previous leaf and only its footnote turned the page. The widest text block on the leaf IS the footnote. | **R-0803-252.3(a)'s footnote-tail/orphan gate** (Wave 3). This class is exactly what that gate exists to catch, and it is the class the spread gate cannot see. |
| **B · furniture alone** | maariv **57** · machzor **39, 43, 135, 149, 157, 201, 233, 237** | No body text at all: the widest text block is the running foot (folio + series + wordmark), with the rail beside it. Deliberate breathing leaves, and they pass the ink gate on rail and footer ink alone. | Design. Nine in the machzor, one in the evening — the class Wave-0's V-2 report flagged as "unnamed wordmark-only versos" (it counted 4; measured, it is **10**). |
| **C · genuinely sparse designed pages** | maariv **1** (title), **5** (how-to prose), **6** (half-title) · machzor **36** (Ma'ariv · Concluding opener), **246** (the trailing wordmark leaf) · shacharit **6** (half-title) | Pages the book means to print thin. maariv 6 / shacharit 6 are the two versos R-0803-239 itself inked; machzor 246 is the leaf added in Wave 0 under R-0803-242 item 2, and at **1.50%** it sits 3× the band. | Design; settled. |

**How to use this entry.** A page appearing here is not a defect. A page appearing in **class A** is a
finding waiting for a gate. A NEW page appearing in class B after a repagination should be checked
against this list before anyone calls it a regression — that is the join this refresh was authorized
to make. Re-measure with the command above after any wave that moves pages, and note that class
membership can change without the count changing: a footnote tail that gains a line becomes an
ordinary page, and an ordinary page that loses one becomes class A.

**Rulings:** R-0803-239 (the band), R-0803-252.4 (this refresh), R-0803-252.3(a) (the gate that will
own class A), R-0803-242 item 2 (machzor 246).

---

## Standing method rules earned by this campaign

1. **A divergence between two files requires reading BOTH files' Hebrew — and so does the
   harmonization DIRECTION.** One file's Hebrew against the other's English is how D-1 nearly became
   a wrong edit. Separately: on 2026-08-03, **three for three**, a seat correctly identified two
   readings of one Hebrew phrase and proposed harmonizing toward the **wrong** one (RH-CONCORD-003
   / R-0803-27a; the #65 Shochein Ad package / R-0802-7; the RH-1B-14 sweep / R-0802-11). Seats are
   reliable about *that* a divergence exists and unreliable about *which side is right*. **Never
   adopt a proposed direction without reading the Hebrew at every locus.**
2. **Before filing "X is inconsistent", test whether it is a rule.** D-2 and D-3 both looked like
   drift and were house practice. Run the census: if the split is clean along a category boundary
   (blessing vs. scripture, second person vs. third), it is probably a rule.
3. **Census with BOTH apostrophe forms, or your number is wrong.** The corpus is ~75% curly
   (`’`) and ~25% straight (`'`) — 5,758 to 1,918. A transliteration grep written with a straight
   apostrophe silently misses three quarters of the corpus. This produced a **wrong ruling**:
   R-0803-05's census read "37 loci, split 20/17"; the real figure with both forms is **54, split
   21/33**, and Code correctly returned the wave rather than executing it. Use `['’]` in every
   transliteration pattern. (The apostrophe scope itself is D-7 above — deliberately not swept.)
4. **A silent visual fallback is invisible to a human reading pages.** Three classes have now been
   found only by machine — tofu boxes, `folio-of()` printing `?`, and internal editorial markers.
   Each got a gate. If you find a fourth, propose a gate rather than only the instances.

## W-1 · CLOSED 2026-08-12 — the waiver was retired by fixing the thing, not by extending it
**Both re-arm conditions were met and the gate is green.** `E/scene` passes 3/3 at `77ff04d`
(the shofar wave: R-0803-219..231 cut each station to anchor paragraph + chatimah + calls, and
the turn-at-the-blast came back without buying it with a blank leaf), and again at `46980fc`
(the opener amendment: R-0803-233/234), where the three turns land Malchuyot p182–184 → Hayom
Harat Olam p185 · Zichronot p186–188 → p189 · Shofarot p190–192 → p193. The second pass is a
*consequence* of the no-blank-opener ruling, not a re-opened waiver.

**Nothing below was the fix.** Per-scene compaction was tried and failed, exactly as the entry
says; what closed it was the content cut and the layout sitting that followed. The waiver text
is kept because it documents what was tried and why the waiver had to exist.

**Original waiver, 2026-08-10:** The typography wave (R-0803-175..182) reflows the machzor; all three shofar scenes break
turn-at-the-blast (gate E/scene: Malchuyot p190 gap 2 · Zichronot p200 gap 2 · Shofarot p207
gap 3). Per-scene compaction within the rules was tried and failed (critiques/phase2/
compaction.md). Waived, NOT fixed, because Daniel's liturgy content pass (R-0803-187) will
re-scramble scene pagination anyway. **Re-arm: the choreography sitting after the content
pass settles — before proof-lock. The printed book does NOT ship with this waiver live.**

## W-2 · CLOSED 2026-08-11 — the evening Aleinu holds one spread
**Closed by R-0803-216**, which consolidated the Aleinu English into a single paragraph at all
five loci it prints in. Landed at `2d165bc` (the wave) and closed at `8942ada` (the verification
commit); `C/spread` now reports Aleinu@p58 holding one spread, and still does at `46980fc`.

**Not the rejected nudge.** The spacing nudge described below was refused because it left the
visual spill; what closed this was a translation-level change — one paragraph instead of three —
so the spill had nothing to spill. Entry kept for the record.

**Original waiver, 2026-08-10:** Same wave, same reasoning (gate C/spread: pp58-60; the spill is
one English line + its footnote). A gate-green spacing nudge exists but leaves the visual spill —
rejected.

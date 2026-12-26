# Ritual Marks — the three volumes

**REGENERATED FROM SOURCE, 2026-08-19, at tree `e5ca1ed`** (R-0803-480(1), executed under
HANDOFF-CODE-COVERAGE-CLOSE §2.2). This file is not a patched version of the ledger that
stood here before it. That one audited the retired `#ritual()` API and had drifted past
repair — about twenty-five stale line anchors, two anchors into a file that no longer
exists, roughly twenty-two live sites with no row at all, three wording drifts the page
had made and the record had never ratified, and six marks recorded as RATIFIED that were
never in the source. It is kept, verbatim, in the **ATTIC** at the foot of this file. Read
it as history. Nothing in it is authority.

> **How this file is derived, so it can be derived again.** The anchors come from walking
> the **`ritual:` parameter channel** on `stanza` / `ts` / `chatimah` / `seal` / `sealn` /
> `sealnt`, plus `open-ritual:` where a caller forwards one, plus the two direct
> `ritmarks()` definitions. **Never by a `ritmarks(` grep:** a literal grep finds seven
> call sites for twenty-six printings, because the marks travel as arguments. Volume
> attribution comes from following `#include`/`#import` — and the code-mode bare
> `include "…"` — from each entry in `build/volumes.json`; `shared/` in a path does not
> mean all volumes and never did. The printings column is **counted in the three compiled
> PDFs of the live licensed lane**, not asserted.

> **RE-DERIVED 2026-08-21 at HANDOFF-CODE-LAYOUT-2's closing tree (§4).** Only K10 moved: R-0803-492(4)'s unification had landed in the source and the ledger had not followed it. Everything else was re-measured and came back IDENTICAL — the keep column still renders **26**, and every other class's ev·mz·mo triple re-derives exactly as recorded, including D5's `0·2·2` (which needs curly-quote folding to count at all) and D10's `0·1·0`. Four anchor line numbers were re-found on the `ritual:` channel and had drifted from earlier waves, not this one: K3 236→349, K4 65→93, K6 334→355, K12 61→64. The ATTIC below is untouched.

**Population of record (R-0803-480 as amended by R-0803-480(3),(4)):**
**DELETE — 14 classes, 37 sites. KEEP — 14 classes, 26 printings.**
Measured at this tree: every delete-class wording renders **0** times in all three
volumes; the keep column renders **26**.

**The 27 was an overcount, not a lost printing (re-derived 2026-08-20, R-0803-497 fixture
pass).** D5 was recorded `0·3·2` and renders `0·2·2`: its three source sites are
`amidah-silent-rh.typ` (machzor), `shacharit/amidah.typ` (morning) and
`shared/shma-blessings-shacharit.typ` (both) — and the machzor NEVER includes the morning's
`shacharit/amidah.typ`, so it can only ever reach two of the three. The third site was
attributed to it anyway. **Nothing was lost and nothing changed in the source:** all three
sites are present and byte-stable across `24d6852`, `48fdd26`, `1890588`, `20d4468` and this
tree, and the machzor's include closure never contained that file at any of them. Measured
twice, by both instruments this file names: `tools/census.py` (which reports the same
`mz 2 · mo 2`, and whose own docstring warns about exactly this attribution error) and a
count in the three compiled PDFs of the live licensed lane. Every other class re-derives
EXACTLY as recorded, and the delete column re-derives at **0 renders in all three volumes**
for all 37 sites.

---

## The doctrine — what a ritual mark is, and is not

No RISE / SIT / SUNG glyphs. **The rabbi announces communal movement live; the book does
not need to.** What the margin carried, and the footnote register now carries, are marks at
the inherited embodied practices that *nobody announces* — the covered eyes, the wrapped
tallit, the gathered tzitzit, the raised cup, the fruit held for a blessing. Voice:
**"some of us…"** — inherited practice freely offered, zero prescription. A mark never
tells anyone to do anything; it tells them what some hands and bodies around them are
doing, and quietly why.

**R-0803-473(5) is the line this file now draws:** ritual marks keep only the practices
nobody announces. That is what emptied the choreography column — the Amidah bows, the
K'dushah, Modim, the closing steps, the ark and the procession. It is not a retreat from
the marks; it is the doctrine applied.

**The repertory doctrine (Daniel, 2026-07-30, adopted as written).** The eleven were the
*evening* book's approved set. SH-22 opened the morning and Torah service; RH-1CD-21 opened
the machzor. **A later volume adds marks by ratification, not by exception** — and nothing
may be refused on "the inventory is closed at eleven" grounds, which is what W4 did in
2026-07-26 while thirty-plus marks were already printing.

**The register, not the margin.** R-0803-458(2) moved the mark out of the gutter and into
the **footnote register**: the words are set as a footnote on the line they govern, once,
at the head of the transliteration. The retired ledger below describes a gutter glyph and a
micro-label. That mechanism is gone. **The three frontmatter legends still describe it** —
`content/shabbat/frontmatter.typ`, `content/shacharit/frontmatter.typ`,
`content/rosh-hashanah/frontmatter.typ` — and rewriting them is Daniel's, standing and
open (COV-22, R-0803-483(4), R-0803-484(10)).

**Bowing mechanics, once, for the legend page** (carried from the 2026-07-05 record, not
re-cited from memory): bend the knees at *Baruch*, bow the body at *atah*, straighten
before the divine Name (MB 113:12; Kitzur SA 18:11). At Modim, head and body together,
"like a reed" (MB 113:12). Tzitzit at night: the paragraph prints unmarked (SA OC 18:1).

**The bow mark, Friday night (R-1117-print-6, R-1226-print-13).** The circle `°` stands before the word of
the bow in the transliteration, the Hebrew and the English. It is typed in the transliteration and the
English; `bow-both-columns: true` in the edition shows it in the Hebrew and draws it in gold. Its places:
Bar'chu (both lines), the opening and close of the first blessing, the opening and close of Modim, Aleinu
at *kor'im*, the repeated closes in Al HaNisim and Remember Us for Life, and since R-1226-print-23 *Oseh shalom*
(Elohai N'tzor, Kaddish Shalem, Mourner's Kaddish; `bow-oseh: true` in the edition) and *Bo'i v'shalom*.
This is the circle only: the worded footnotes D8 and D13 below stay deleted. The other volumes are unchanged.

---

## 1 · THE LIVE INVENTORY — 14 classes, 26 printings

Anchors are `file:line` under `build/typst/`. **Lines are advisory and identities are the
anchor** — the wording is what to grep for. `ev` = *Shirei Shabbat* (evening), `mz` =
*Shirei Tshuvah* (machzor), `mo` = *Shirei Shabbat Shacharit* (morning).

| # | wording, exact | anchor (definition) | printings ev·mz·mo | renders in | disposition |
|---|---|---|---|---|---|
| K1 | *Sh’ma Yisra’el: Traditionally many cover their eyes for this line.* (R-1207-print-3, Daniel 2026-12-07; was *some cover their eyes for this line*) | `shared/maariv-shma.typ:36` | 1·2·1 | ev, mz, mo | KEEP |
| K2 | *some wrap in the tallit — its words said softly* | `shared/tallit.typ:7` | 0·1·1 | mz, mo | KEEP |
| K3 | *some gather the four tzitzit here, to hold through the Sh’ma* | `shared/shma-blessings-shacharit.typ:349` | 0·1·1 | mz, mo | KEEP |
| K4 | *some hold the front two tzitzit through this blessing* | `shared/psukei-reserve.typ:93` | 0·1·2 | mz, mo | KEEP |
| K5 | *some dip apple in honey* | `rosh-hashanah/kiddush-maariv-rh.typ:133` | 0·1·0 | mz | KEEP |
| K6 | *some hold a new fruit — a pomegranate, a first taste of the season* | `rosh-hashanah/concluding-rh.typ:355` | 0·1·0 | mz | KEEP |
| K7 | *some empty their pockets, or scatter crumbs, or simply open their hands* | `rosh-hashanah/tashlich-rh.typ:27` | 0·1·0 | mz | KEEP |
| K8 | *some watch the candlelight through the wine* | `shabbat/kiddush.typ:34` | 1·0·0 | ev | KEEP |
| K9 | *Traditionally the candles are lit first, and then the eyes are covered for the blessing.* (R-1207-print-2, Daniel 2026-12-07; was *some shield their eyes, then bless*) | `shabbat/kabbalat-inline.typ:23` | 1·0·0 | ev | KEEP |
| K10a | *some bow slightly here — va’ani eshtachaveh* | RETIRED — no longer in any source | 0·0·0 | — | **RETIRED by R-0803-492(4)** |
| K10b | *some bow slightly here* | `shared/awakening.typ:30` · `rosh-hashanah/awakening-rh.typ:99` | 0·1·1 | mz, mo | KEEP — **the only K10 wording** |
| K11a | *some of us rise to dance* | `shared/psukei-core.typ:33` | 0·0·1 | mo | KEEP |
| K11b | *some of us dance* | `shared/psukei-core.typ:39` | 0·0·1 | mo | same class |
| K12 | *some let the room fall silent here* | `rosh-hashanah/untaneh-tokef.typ:64` | 0·1·0 | mz | KEEP |
| D5 | *some rise on the toes at each "kadosh"* | `rosh-hashanah/amidah-silent-rh.typ:181` · `shacharit/amidah.typ:49` · `shared/shma-blessings-shacharit.typ:182` | 0·2·2 | mz, mo | KEEP, moved out of the delete class |
| D10 | *some kneel all the way down here* | `rosh-hashanah/shofar.typ:269` | 0·1·0 | mz | KEEP, moved out of the delete class |

**Notes, per class.**

- **K1** — KEEP *(R-0803-480(2) (the handoff's keep class))* — The tradition's canonical private gesture. A DIRECT `ritmarks()` definition, consumed in both columns of the Sh'ma line.
- **K2** — KEEP *(R-0803-480(2))* — Private preparation. **Housekeeping (classification K2):** `shared/tallit.typ` has no unit of its own, so this mark files under the PRECEDING opener, not under a unit of its own name. Anyone reading the ledger by unit will not find it; read it by file.
- **K3** — KEEP *(R-0803-480(2))* — Private practice. Had **no row in the retired ledger**.
- **K4** — KEEP *(R-0803-480(2))* — Private practice. Prints twice in the morning volume by design — the daily core and the back-matter reserve are both real pages.
- **K5** — KEEP *(R-0803-452, reaffirmed R-0803-480(2))* — Deliberately returned to the page by R-0803-452. **Open, Daniel's: the rubric one line up says the BREAD is dipped, and the file's comment says that is the custom this book follows. The mark and the rubric disagree.** Filed, not fixed.
- **K6** — KEEP *(R-0803-480(2))* — Private, optional.
- **K7** — KEEP *(R-0803-452, reaffirmed R-0803-480(2))* — R-0803-452's other deliberate return.
- **K8** — KEEP *(R-0803-480(2))* — Pure interior. The evening back matter only; the M13 *one cup, raised, blesses us all* label stays struck (2026-07-05).
- **K9** — KEEP *(R-0803-480(2))* — The lighter's own practice, kin to K1.
- **K10** — KEEP *(R-0803-480(2))* — Mah Tovu is individual arrival devotion, not room choreography — a bow nobody announces. **THE DIVERGENCE IS CLOSED (R-0803-492(4), Daniel; ledger re-derived 2026-08-21 under HANDOFF-CODE-LAYOUT-2 §4).** The ledger recorded two wordings because the books printed two: the morning carried the Hebrew tail and the machzor had dropped it, and which of the two the books print was text of record and Daniel's alone. He ruled it SHORT, and the source now carries `[some bow slightly here]` at both sites — `shared/awakening.typ:30` and `rosh-hashanah/awakening-rh.typ:99`. Measured in the three compiled PDFs at this tree: the long form renders **0** times anywhere (K10a was 0·0·1 and is now 0·0·0), the short form renders **mz 1 · mo 1** (K10b was 0·1·0 and is now 0·1·1), and the class total is UNCHANGED at two printings — the wording moved, no printing was gained or lost. K10a's row is kept rather than deleted so the retirement is legible; its anchor is gone because the string is gone.
- **K11** — KEEP *(N17/N18 since R-0803-117, ratified R-0803-456(1))* — Standing rulings. Only the morning daily-core printings carry them; the reserve and machzor printings are bare, which is the ruled state — the wording travels as `open-ritual:` from the core's call sites into `stanza()`'s `ritual:` parameter.
- **K12** — KEEP *(R-0803-480(2))* — Interior and atmospheric: the silence is not called, it falls. The closest judgment call in the keep column, and the only mark left in Un'taneh Tokef. A DIRECT `ritmarks()` definition, consumed in both columns of the climax (R-0803-458(2)).
- **D5** — KEEP, moved out of the delete class *(R-0803-480(3))* — **Daniel's ruling, in his words: the bow is announced; the toe-rise is not.** The one piece of K'dushah choreography that survives — it was classified DELETE with the rest of the room-choreography column and moved back by name.
- **D10** — KEEP, moved out of the delete class *(R-0803-480(4))* — **Kept at its current short wording.** An earlier 19-word form was once ratified at full length; deleting the mark entirely would have reversed that, so it stays as it reads now. Defined in `concluding-rh.typ`'s Great-Aleinu arm and rendered from `shofar.typ`, at Malchuyot. Had **no row in the retired ledger**.

**Closure membership is not rendering.** Some rows sit in a volume's include closure and
print nothing there, because the volume imports one NAMED symbol out of the file rather
than including it. Measured, per row:

- **K10** — RE-DERIVED 2026-08-21. The paragraph that stood here explained why the morning's long wording printed **0** times in the machzor: the machzor reaches `shared/awakening.typ` only through `rosh-hashanah/mincha-rh.typ:3`, `#import "../shared/awakening.typ": chatzi-kaddish`, which pulls one symbol and prints no Mah Tovu, so the machzor's Mah Tovu was its own fork in `awakening-rh.typ`. THAT INCLUDE FACT IS UNCHANGED and still worth knowing — but the wording it explained is retired. R-0803-492(4) unified both sites on the short form, so there is nothing divergent left to attribute: the fork still exists, and both branches now say the same words.

**Two classes carry two strings.** K10 and K11 are each one practice with two wordings in
source; both strings are printed above so a grep finds either. K10's divergence is a
finding (see its note); K11's is deliberate — two different call sites, two different
moments in P'sukei D'zimra.

---

## 2 · RETIRED — the 14 delete classes, and what they were

Deleted 2026-08-19 under **R-0803-480**, by wording class, every site of a wording
together, one commit whole — so `check_spread`'s G/return check could not be tripped by a
partial deletion. **Deletion meant removing the `ritual:` argument, never the carrying
line:** not one word of liturgy left the page with them. Each renders **0** times at this
tree, measured.

| # | wording | sites deleted | why it went |
|---|---|---|---|
| D1 | *some bow here, rising at the Name* | 4 | Bar'chu is the call to prayer — the most announced moment in the service. **Daniel named this one by hand:** *"get rid of the footnote about bowing for barechu."* |
| D2 | *some step in, feet together, like angels* | 5 | Amidah entry choreography — the room does it together. |
| D3 | *some bow as the prayer opens* | 5 | Amidah bowing choreography. |
| D4 | *some bow again at its seal* | 5 | Same. |
| D6 | *some bow low here, like a reed* | 5 | Modim choreography. |
| D7 | *some bow once more, in thanks* | 5 | Same. |
| D8 | *some step back, bow, and take leave* | 13 | The closing choreography. Deleting ALL thirteen sites kept every Kaddish printing uniform, which is why the class went whole. Side effect: R-0803-458(2) section 8's open problem — one note's number colliding across five byte-identical Oseh shalom seals — lost its subject. |
| D9 | *some bend and bow at these words* | 4 | Aleinu — the room bows together at *va'anachnu kor'im*. **The `°` character seated in the transliteration is a SEPARATE mechanism (the R-0803-197 device) and was NOT deleted with this row: R-0803-480(9) keeps it.** |
| D11 | *some rise slightly, as at the shore* | 2 | Rising at the shore — announced. |
| D12 | *some rise and stand, as at the shore* | 2 | Same class. Morning folio 134's furniture classification rested on this mark's footnote; re-checked by eye after the deletion. |
| D13 | *some bow to greet Shabbat the bride* | 1 | The whole room turns for the last verse. |
| D14 | the ark & scroll set — *some turn toward the ark, and rise* · *some bow toward the ark here* · *some reach to touch the scroll as it passes* · *some point toward the raised scroll* · *some stay standing until the ark is closed* | 10 | The ark opening and the procession are announced by the service itself. Five marks × two volumes, all in `shared/torah-service-body.typ`. D14a's `rise:` parameter went out with its wording. |
| D15 | *the reader walks in, singing one word* | 1 | The one leader-voice mark in the corpus — a leader's act is announced by definition. |
| D16 | *some rise for this asking* | 1 | Rising as a room. Its deletion also removed the corpus's one arm-dependent mark (morning marked, Mincha bare — the single pre-existing nonuniformity); the `ark:` parameter went out with the wording. |

Sites total **37**, which is the ruled figure: the classification's 43 less D5's 5 and
D10's 1, both of which Daniel moved back into the keep column by name.

### 2.1 · COV-21 — the six marks the old ledger ratified and the source never had

Six marks stood in the retired ledger as RATIFIED with **no paper trail into the source**.
They are **CLOSED as deleted-class under R-0803-480(10)**: every one belongs to the
leader/announced class this wave emptied, so the ruling that would have deleted them is the
ruling that closes them. **Nothing to do in source; no archaeology.**

- *some rise for the blasts* — the three shofar marks
- *the one who leads walks in, alone* — Hineni
- *some bow as the scroll is lifted out* — B'rich Sh'meih
- *some rise as the ark opens* — the ark-true Avinu Malkeinu arm

---

## 3 · Adjacent mechanisms — checked, and NOT ritual marks

- **The `°` character** in the Aleinu transliteration, seated at *kor'im* — the R-0803-197
  device. It is a plain U+00B0 in the string, not a glyph and not a mark, and **R-0803-480(9)
  KEEPS it**. D9's deletion did not touch it. The legends do not yet explain it; that rides
  the legend order (COV-22).
- **The `condnote:` channel** — "Mourners rise, in body or in spirit…", "We name, aloud or
  in our hearts, those in need of healing.", "Say the form that is yours.", the Sh'ma's
  read-aloud-then-quietly note, and the notation notes. These are practice notes, print as
  footnotes under R-0803-471(3), and are not classified here.
- **The Leader / All labels** — a room-parts device, live, 26 source sites in 15 files
  (R-0803-481(6)). **Not a posture cue.** Also unexplained by the legends.

---

## 4 · What is still open, and whose it is

- **The legend text — Daniel's, and urgent.** Three volumes ship a how-to page describing a
  *margin* that retired and marks the books no longer print (COV-22, R-0803-483(4),
  R-0803-484(10)). Scope is all three volumes and three additions: the footnote register as
  the practice-note mechanism, the Leader/All labels as live, and the `°` character.
- **K5's contradiction** — the mark says apple, the rubric one line above says bread.
- ~~**K10's wording** — which of the two Mah Tovu forms the books print.~~ **RULED (R-0803-492(4), Daniel): SHORT, in both volumes.** Landed in source and re-derived in the table above, 2026-08-21.
- **`content/rosh-hashanah/kabbalat-shabbat-rh.typ`** — PARKED for Daniel (R-0803-485(9)):
  compiled by no volume since R-0803-195 cut its include, so nothing in it renders. A
  liturgy question, not bookkeeping.

---
---

# ATTIC — the retired ledger, 2026-07-05 to 2026-07-30

> **NOTHING BELOW THIS LINE IS AUTHORITY.** It is the previous `RITUAL-MARKS.md`, kept
> verbatim and retired in place under R-0803-480(1). Its anchors are stale by design, its
> API (`#ritual()`) is deleted, its gutter-and-micro-label mechanism is superseded by the
> footnote register, and six of its ratified marks were never in the source. **Daniel's
> rulings recorded in it remain his rulings** — where they still bind, they are restated
> above; the reason it is kept whole is that the reasoning behind a ruling outlives the
> anchor it was attached to.

**Date:** 2026-07-05 · **reopened and closed 2026-07-30**
**Status:** **APPROVED — Daniel, 2026-07-05 (gate-1 walkthrough).** Rulings below are canonical; the tables' ☐ columns are superseded by this block.

> ### THE REPERTORY DOCTRINE — Daniel, 2026-07-30, adopted as written
> **The eleven are the *evening* book's approved set. SH-22 opened the morning and Torah
> service; RH-1CD-21 opened the machzor. A later volume adds marks by ratification, not by
> exception.**
>
> Recorded because W4 (2026-07-26) refused a B'rich Sh'meih mark on "the inventory is closed
> at eleven" grounds while thirty-plus marks were already printing. Nothing may be refused on
> that reasoning again. See `DECISIONS-LOG.md` → *The 2026-07-30 sittings*.

## Daniel's rulings (2026-07-05)

| Mark | Ruling |
|---|---|
| M1 candle lighting | **Approved as proposed** — *some shield their eyes, then bless* |
| M2 L'cha Dodi bow | **Approved** — label: *some bow to greet Shabbat the bride* (in-register option) |
| M3 Bar'chu bow | **Approved as proposed** (minhag status acceptable) — *some bow here, rising at the Name* |
| M4 Sh'ma eyes | **Approved as proposed** — *some cover their eyes for this line* |
| M5+M6 Amidah opening | **MERGED into one mark** (option b) — label: *some step in, feet together, like angels*; split explained on the legend page |
| M7–M10 four bows | **All four approved as proposed** |
| M11 Aleinu | **Approved as proposed** — *some bend and bow at these words* |
| M12 Mourner's Kaddish | **Include as proposed** — *some step back, bowing, taking leave* |
| M13 Kiddush | ~~**STRUCK** — the back-matter Kiddush page stays unmarked~~ → **RESTORED 2026-07-30** as the candle-gazing alternate: *some watch the candlelight through the wine*. Evening back matter ONLY. The *one cup, raised, blesses us all* label stays struck. |

Also confirmed: tzitzit exclusion stands (SA OC 18:1 — paragraph prints, unmarked); legend-page note approved (once-only bowing mechanics MB 113:12 + "some of us" framing sentence); no closing-steps mark ever unless the Oseh Shalom line is added to the silent Amidah.

> **2026-07-06 — the closing-steps gate is now OPEN.** Daniel added the Oseh Shalom stanza to the close of Elohai N'tzor (voice memo, 2026-07-06 — see DECISIONS-LOG.md), so the "unless" condition above is met: the anchor for the traditional three-steps-back with bows (SA OC 123:1, see the M5 note below) now exists in amidah-silent.typ. **No mark has been added.** Whether a closing-steps mark joins that page is Daniel's pending ruling.
>
> **CORRECTION — 2026-07-29 (Code), RH-1CD-21/RH-LITURGY-018.** That sentence is no longer true of the
> page. A closing-steps mark **is printing, in all three volumes**, at the Elohai N'tzor unit
> immediately before the Oseh Shalom stanza — `content/shabbat/amidah-silent.typ:120` (the
> **print-locked evening volume**), `content/shacharit/amidah.typ:191`, and both machzor Amidot
> (`amidah-silent-rh.typ:216`, `amidah-maariv-rh.typ:231`). Its label is M12's string verbatim,
> *some step back, bowing, taking leave*, at a second anchor. When it was added is not recorded here;
> the gate above was never closed, so **the record says pending and the book says printed.** Nothing
> is changed on the page by this correction — the page is stated, and the ruling is Daniel's, below.

**Net inventory to place: 11 gold marks** (M1, M2, M3, M4, M5/M6 merged, M7, M8, M9, M10, M11, M12). Gold-on-gold kinship check (M8 on a chatimah line) deferred to the Phase 0.3 print test, per checklist.
**Supersedes:** the posture-cue system of `CHOREOGRAPHY-MAP.md` (R1), per the 2026-07-05 pivot. That file remains the source archive — every Sefaria citation below is carried over from it and was verified there on 2026-07-05; nothing is re-cited from memory. The one new lookup for this file (tzitzit at night, SA OC 18:1) was retrieved via the Sefaria MCP on 2026-07-05.

---

## The pivot, in one paragraph

No RISE / SIT / SUNG glyphs. The rabbi announces communal movement live — the book doesn't need to. What the margin carries instead are **ritual marks**: small, unobtrusive cues at the inherited embodied practices that *nobody announces* — the bows, the covered eyes, the small steps, the raised cup. Form: a tiny gold glyph in the gutter + a 4–8 word micro-label. Voice: **"some of us…"** — inherited practice freely offered, zero prescription. A mark never tells anyone to do anything; it tells them what some hands and bodies around them are doing, and quietly why.

## How to read this inventory

- **Anchor** = the exact line/word in the current `build/typst/content/*.typ` draft where the gold glyph sits.
- **Micro-label** = the proposed 4–8 word gutter text, in the "some of us" register. All labels are proposals; Daniel owns the final wording.
- **Source** = carried over from `CHOREOGRAPHY-MAP.md` unless marked *(new lookup)*. SA OC = Shulchan Aruch Orach Chayim; MB = Mishnah Berurah; AhS = Arukh HaShulchan.
- **Confidence:** `[high]` codified law verified · `[med]` attested custom or widespread practice · `[low]` varies, needs Daniel's call.
- **☐ Daniel** — approval column, Daniel's alone; no agent may fill a ☐.
- Excluded: anything that is pure posture direction (rise/sit — announced live), pure voice direction (sung/spoken texture — a setlist fact), and any ritual with no Friday-evening anchor (listed at the end with reasons).

**Bowing mechanics, once, for the legend page (not repeated per mark):** bend the knees at *Baruch*, bow the body at *atah*, straighten before the divine Name (MB 113:12; Kitzur SA 18:11 — carried, verified). At Modim, head and body together, "like a reed" (MB 113:12).

---

## 1 · Kabbalat Shabbat

### M1 — Candle lighting: light first, shield, then bless

| Anchor | Practice | Micro-label | Source | Conf. | ☐ Daniel |
|---|---|---|---|---|---|
| The blessing "Barúch atá Adonai… l'hadlik ner shel Shabbat" (candle unit) | The lights are kindled *first*, then eyes or hands shield the flame, and only then comes the blessing — so the blessing still precedes its benefit even though the act came first. | *some shield their eyes, then bless* (6) | Rema, SA OC 263:5 — carried, verified | [high] | ☐ |

The inversion is the whole teaching: this is the one blessing in the service said *after* its act, and the shielded eyes are the hinge. A natural candidate for a companion commentary footnote.

### M2 — L'cha Dodi, final verse: greeting the bride

| Anchor | Practice | Micro-label | Source | Conf. | ☐ Daniel |
|---|---|---|---|---|---|
| "Bó'i v'shalóm…" (lcha-dodi.typ:39), glyph landing at the three-fold "bó'i chalá, bó'i chalá… Shabbat malk'tá" | Facing the entrance, some dip or bow at each *bo'i chalah* — greeting Shabbat the bride the way Rabbi Chanina and Rabbi Yannai walked out to greet the queen. | *some bow to greet Shabbat the bride* (7) | Turn to the door/west: AhS OC 242:40; Shabbat 119a:2 — carried, verified [high]. The bow itself: widespread attested custom, **not** codified in SA/AhS — carried honestly [med] | [med] | ☐ |

**Flag:** the rise and the turn are communal movement — the rabbi almost certainly announces them live, so they are *not* what this mark carries. The mark teaches the WHY (the bride, the Safed field-walkers) and the unannounced bow. If Daniel prefers, the label can lean harder on the why: *"the mystics walked out to meet her"* (7) — though that drifts from the "some…" register.

---

## 2 · Sh'ma & Its Blessings

### M3 — Bar'chu: the bow (minhag — flagged as such)

| Anchor | Practice | Micro-label | Source | Conf. | ☐ Daniel |
|---|---|---|---|---|---|
| Congregation's line "Barúch Adonai ham'vorách l'olám va'ed" (maariv-before.typ:5); leader bows at "Barchú" | Some bow at *Baruch* / *Barchu* and straighten before the divine Name — custom, not codified law. | *some bow here, rising at the Name* (7) | Kol Bo §7, cited in Ta'amei HaMinhagim 55:2 — carried, verified. **Minhag, not SA law — flag stands.** | [med] | ☐ |

### M4 — Sh'ma: eyes covered for the first line

| Anchor | Practice | Micro-label | Source | Conf. | ☐ Daniel |
|---|---|---|---|---|---|
| "Sh'ma Yisra'el… echád" (maariv-shma.typ:16), first verse only | A hand over the eyes for the first verse, said aloud — shutting out everything that isn't the oneness being declared. | *some cover their eyes for this line* (7) | SA OC 61:4–5 — carried, verified | [high] | ☐ |

The old map's ⚠⚠ on Sh'ma *posture* (stand vs. seated, SA OC 63:1–2) is retired with the pivot — posture is the rabbi's live call. The covered eyes survive it untouched: nobody announces them, everybody wonders about them.

---

## 3 · Amidah

### M5 — Three small steps in

| Anchor | Practice | Micro-label | Source | Conf. | ☐ Daniel |
|---|---|---|---|---|---|
| "Adonai, s'fatái tiftách" / rubric of "We Open Our Lips" (amidah-silent.typ, unit start) | Some take three small steps forward before beginning — approaching, the way you'd step toward someone you need to speak with. | *some take three small steps in* (6) | Rokeach gloss at SA OC 95:1 — carried, verified (the gloss offers it as optional practice); widespread custom | [med] | ☐ |

**No closing-steps anchor — deliberate.** Daniel omitted Oseh Shalom from the silent Amidah text (see CHOREOGRAPHY-MAP §3, "TEXT GAP" row, and Divergence 4). The traditional three-steps-back with left/right/forward bows (SA OC 123:1 — carried, verified) therefore has **nothing to sit on, and no mark is proposed. Do not invent one.** If Daniel ever adds the Oseh Shalom line, a closing mark becomes a one-row addition here.

### M6 — Feet together

| Anchor | Practice | Micro-label | Source | Conf. | ☐ Daniel |
|---|---|---|---|---|---|
| Same anchor as M5 — "Adonai, s'fatái tiftách" | Some stand with feet together for the whole prayer — one single foot, like the angels of Ezekiel's vision. | *some stand feet together, like the angels* (7) | SA OC 95:1 — carried, verified | [high] | ☐ |

**Layout flag:** M5 and M6 share one anchor line. Two glyphs + two labels in the same gutter slot will crowd a ~0.27″ gutter. Options for Daniel: (a) stack the two marks, (b) merge into one label — e.g. *"some step in, feet together, like angels"* (7) — with the split explained on the legend page, or (c) keep M6 and move M5's label to the legend. Recommend (b).

### M7–M10 — The four bows of the Amidah

The only four bows the tradition assigns — one who adds bows at other blessings is taught not to (SA OC 113:1 — carried, verified). No marks anywhere else in the Amidah.

| # | Anchor | Practice | Micro-label | Source | Conf. | ☐ Daniel |
|---|---|---|---|---|---|---|
| M7 | Avot v'Imahot opening: "Barúch atá Adonai" (amidah-silent.typ:14) | Some bow as the first blessing opens — knees at *Baruch*, body at *atah*, upright before the Name. | *some bow as the blessing opens* (6) | SA OC 113:1; mechanics MB 113:12 — carried, verified | [high] | ☐ |
| M8 | Avot v'Imahot closing: "Barúch atá Adonai, magén Avrahám v'ezrát Sará" | Some bow again at the blessing's close — landing on the chatimah, which the page already sets in gold. | ~~*some bow again at the gold line*~~ → **SUPERSEDED 2026-07-30: the page's *some bow again as the blessing seals* is ratified in all three volumes.** The 2026-07-05 wording predates SH-31 (Shacharit's seals are not gold) and **must not be restored.** | SA OC 113:1 — carried, verified | [high] | ☐ |
| M9 | Modim opening: "Modím anáchnu lach" | Some bow low here, head and body together, "like a reed" — the thank-you bow. | *some bow low here, like a reed* (7) | SA OC 113:1; MB 113:12 — carried, verified. The draft's own commentary (amidah-silent.typ:89) already notes this bow. | [high] | ☐ |
| M10 | Modim closing: "Barúch atá Adonai, hatóv shimchá…" | Some bow once more as the thanksgiving closes. | *some bow once more, in thanks* (6) | SA OC 113:1 — carried, verified | [high] | ☐ |

**Flag from the old map, still live:** in most Reform rooms Avot v'Imahot is sung aloud together and the bows are individual choice, never cued (CHOREOGRAPHY-MAP §3 ⚠). That is *exactly* what the new mark form is for — individual inherited practice, freely offered — so the pivot dissolves this divergence rather than deciding it. Noting it so Daniel sees the reasoning.

---

## 4 · Concluding

### M11 — Aleinu: bending and bowing at the words that say so

| Anchor | Practice | Micro-label | Source | Conf. | ☐ Daniel |
|---|---|---|---|---|---|
| "Va'anáchnu kor'ím umishtachavím umodím" (concluding-body.typ:22, mid-stanza 1) | Some bend and bow exactly at the words — the body enacting the sentence as it's said; the Rema even directs a slight pause just before. | *some bend and bow at these words* (7) | Rema, SA OC 132:2 — carried, verified | [high] | ☐ |

### M12 — Mourner's Kaddish: the steps of taking leave *(added candidate — Daniel's call)*

| Anchor | Practice | Micro-label | Source | Conf. | ☐ Daniel |
|---|---|---|---|---|---|
| "Osé shalóm bimromáv…" in Mourner's Kaddish (concluding-body.typ, line labeled "All rise in spirit with the mourners") | Mourners may take three small steps back, bowing left, right, then forward — a servant taking leave. | *some step back, bowing, taking leave* (6) | SA OC 123:1, applied to Kaddish by universal custom — carried, verified for the Amidah; the extension to Kaddish is custom [med]; rarely seen in Reform rooms [low] | [low] | ☐ |

**Flags:** (1) This mark addresses **mourners specifically**, not "some of us" generically — the register bends. (2) The Kaddish page is the most emotionally loaded spread in the book; Daniel may prefer it unmarked. Included because it is precisely an inherited embodied practice nobody announces, and a mourner standing alone deserves to know it's there. Genuinely Daniel's call.

---

## Back matter

### M13 — Kiddush: the raised cup

| Anchor | Practice | Micro-label | Source | Conf. | ☐ Daniel |
|---|---|---|---|---|---|
| Rubric "We raise the cup of wine and bless" / "Barúch atá… boréi p'rí hagáfen" (kiddush.typ) | One person raises the cup and blesses for everyone — all who listen and answer *amen* have made Kiddush. | *one cup, raised, blesses us all* (6) | Remember Shabbat over wine: Pesachim 106a — carried, cited in draft commentary; listeners fulfill through the one who blesses — carried | [high] | ☒ **STRUCK, and stays struck** (2026-07-05, reaffirmed 2026-07-30) |
| Same anchor — the alternate | The custom of looking at the Shabbat candlelight through the wine during Kiddush. | *some watch the candlelight through the wine* (7) | Rema, SA OC 271:10 — carried, verified | [high] | ☑ **RESTORED 2026-07-30** — evening back matter only |

**Register flag, and how it resolved.** This was called "the one mark that can't honestly say *some of us*" — the cup has a single pair of hands — and on 2026-07-05 Daniel struck **both** labels, so the page stayed unmarked. The 2026-07-30 one-person exception (a mark may describe one person where it tells the room what is about to happen to it) reopened **only** the *one cup* label, and on 2026-07-30 Daniel struck that one again on a **different** ground, found by reading the rendered page: the rubric above it already says *"We raise the cup of wine and bless"* and the rail caption already says *"We lift the cup and say it aloud…"*, so the mark would have been the page's **third** saying of the same thing. Redundancy, not register — and no exception cures it.

The candle-gazing alternate was **restored instead**, and note what that means: it is in register, so **it never needed the exception at all** — it was struck in 2026-07-05 on its own merits and is now un-struck on its own merits. It is also the only thing on that page nobody announces, which is what the mark form exists for. **Confined to the evening back matter by ruling, and self-limiting:** it is false at the Shabbat-day Kiddush (candles long out) and at Havdalah (its own flame, a different practice), which is what stops it sweeping the other four cup printings. Arguable at the Rosh Hashanah nights; **not extended there, and not to the Festival Kiddush** — if either is ever wanted it needs its own ruling.

**Measured before it was asked, not after:** the cup is raised in **five printings across three volumes from four files** (`shabbat/kiddush.typ`:9 · `shacharit/kiddush.typ`:7 · `rosh-hashanah/kiddush-maariv-rh.typ`:28, which prints **twice**, night 1 and night 2 · `rosh-hashanah/havdalah-rh.typ`:36). Every scope was page-neutral — the minimal scope moved 1 evening page, the maximal scope moved 5 pages across the three volumes with **all page counts holding and zero reflow** — so layout did not decide this one; the voice did. As shipped: evening **1 page (p70/folio 64)**, machzor and Shacharit **PIXEL-IDENTICAL**, `Kiddush@p70` still opening verso and holding its one spread.

---

## Excluded candidates

| Candidate | Reason |
|---|---|
| **Amidah closing steps + bows (Oseh Shalom)** | No anchor — Daniel deliberately omitted Oseh Shalom from amidah-silent.typ. The practice (SA OC 123:1) is verified and real; the page for it does not exist. Not invented. See M5 note. |
| **Kedushah toe-rises** | No Kedushah in this service — Friday ma'ariv has a silent Amidah and no repetition; K'dushat HaShem is the silent paragraph, not the responsive Kedushah. |
| **Tzitzit gathered/kissed in the third paragraph (V'ahavta & Tzitzit)** | Verified honestly *(new lookup, Sefaria MCP, 2026-07-05)*: **night is not the time of tzitzit** — "לילה לאו זמן ציצית הוא" (SA OC 18:1); the Rema there adds that after ma'ariv one no longer even blesses on a tallit while it's still light. Tallitot aren't worn at Friday-evening services; the gather-and-kiss custom belongs to Shacharit. The paragraph prints; the practice doesn't transfer. |
| **"Baruch shem k'vod" undertone (Sh'ma and Ana B'koach)** | Voice texture, not embodied ritual — and the draft already carries "(said softly)" as an in-text rubric, which is the right home for it. |
| **Standing for the Omer count (SA OC 489:1)** | Pure posture direction — announced live when the Omer is counted; back-matter page stays unmarked. |
| **All RISE / SIT / SUNG rows from CHOREOGRAPHY-MAP** | Retired wholesale per the 2026-07-05 pivot: communal movement is the rabbi's voice, sung-vs-spoken is a setlist fact. The research and citations remain archived in CHOREOGRAPHY-MAP.md. |
| **Additional bows anywhere else in the Amidah** | SA OC 113:1 itself teaches *not* to add them — the four marks M7–M10 are the complete set by design. |

---

## Count

**13 proposed ritual marks** (M1–M13): 8 `[high]` · 4 `[med]` · 1 `[low]`, across 8 liturgical units + back matter. **7 excluded candidates**, each with reason above.

## Daniel review checklist

- ☐ Approve/strike each mark M1–M13 (☐ column above).
- ☐ M2 — confirm the label carries the *why* + bow only, with rise/turn left to your live announcement; pick between the two label options.
- ☐ M3 — comfortable printing a minhag-not-law mark at Bar'chu? (Flagged in the source column.)
- ☐ M5/M6 — same anchor: stack, merge (recommended: *"some step in, feet together, like angels"*), or drop one to the legend.
- ☐ M5 — confirm the Oseh Shalom omission stands (no closing-steps mark ever, unless the line is added).
- ☐ M12 — the mourner-addressed mark on the Kaddish page: include, or leave that spread unmarked?
- ☑ M13 — **ANSWERED 2026-07-30: the candle-gazing alternate.** *some watch the candlelight through the wine*, evening back matter only; the cup label stays struck. One mark on the Kiddush page, as the question required.
- ☐ Wording pass on all 13 micro-labels — they're proposals in your register, not settled copy.
- ☐ Confirm the tzitzit exclusion (SA OC 18:1) matches your read — the paragraph stays, unmarked.
- ☐ Legend page: approve the once-only bowing-mechanics note (MB 113:12) and the "some of us" framing sentence.
- ☐ Gold-on-gold check: ritual marks are gold, and so is the convergence/chatimah line (M8 lands on one) — confirm the two golds read as kin, not clutter, in the Phase 0.3 print test.

*All sources carried from `CHOREOGRAPHY-MAP.md` (verified there via Sefaria MCP, 2026-07-05) except SA OC 18:1, newly retrieved and read 2026-07-05 for the tzitzit question. Nothing cited from memory alone.*

---

# Beyond the eleven — the marks the two later volumes print

**Reopened 2026-07-29 (Code) under RH-1CD-21** (Daniel, 2026-07-27: *"the ritual-mark inventory
reopens — ratify the eight marks already printing, re-examine the three 'rise' marks against the
pivot doctrine, update RITUAL-MARKS.md; the B'rich Sh'meih mark refused by W4 on closed-repertory
grounds becomes available"*), on RH-LITURGY-018. **Status: RATIFIED — Daniel, 2026-07-30 (sitting held, Cowork).** The ☐ column below is now
filled, quoting his rulings; the rulings themselves are in `DECISIONS-LOG.md` → *The 2026-07-30
sittings*, and the page edits are specified in `HANDOFF-RULINGS-2026-07-30.md` (Executor: Code).
**Where a label was reworded, the table still shows the string as it prints TODAY** — it changes
when that work order lands. Anchors below were re-read at `5444c8c` and four stale line numbers
corrected (`concluding-rh.typ` 27→28, 130→142, 168→180; `untaneh-tokef.typ` 28→30).

**How this was measured.** Every `#ritual(` call in `build/typst/content/**` read at `e82f0b8`, with
each call attributed to its enclosing `#startprayer`/`#submark` and to the volumes that compile it.
Two of the labels are **parameters**, not literals, so they were resolved per caller: Vay'hi
Binso'a's `rise:` (Shacharit passes the default, the machzor overrides it) and Avinu Malkeinu's
`ark` conditional. The count came out **larger than the finding that opened this** — twenty-one labels
beyond the eleven, thirteen of them in shared morning modules that print in **two** volumes, plus two
divergences from the approved eleven (below). The finding's list of eight was a floor, and one of its
quoted strings — *"the ark is opened; all rise"* — is a conflation of two separate marks; the
verbatim strings are in the tables.

## A · The shared morning layer — prints in **Shirei Shabbat · Shacharit *and* Shirei Tshuvah**

SH-22 authorized new morning and Torah-service marks; these are what was built under it. One source,
two books — approving or rewording any row here moves both volumes at once.

| Mark (verbatim) | Anchor | Volumes | Daniel's ruling, 2026-07-30 |
|---|---|---|---|
| *wrapping in the tallit — some say the blessing quietly* | `shared/tallit.typ:7`, the front block | Sha · Tsh | ☑ **RATIFIED** as written |
| *some bow slightly here — va'ani eshtachaveh* | Mah Tovu (`shared/awakening.typ:22`) | Sha · Tsh | ☑ **RATIFIED** as written |
| *some hold the front two tzitzit through this blessing* | Baruch She'amar (`shared/psukei-dzimra.typ:13`) | Sha · Tsh | ☑ **RATIFIED** as written |
| *some rise and stand, as at the shore* | Az Yashir (`shared/psukei-dzimra.typ:493`) | Sha · Tsh | ☑ **RATIFIED** — the pivot protects the *some…* forms |
| *some gather the four tzitzit here, to hold through the Sh'ma* | Ahavah Rabbah (`shared/shma-blessings-shacharit.typ:196`) | Sha · Tsh | ☑ **RATIFIED** as written |
| *some rise on the toes at each "kadosh"* | the Yotzer K'dushah (`shared/shma-blessings-shacharit.typ:159`) **and** the Shacharit Amidah Kedushah (`shacharit/amidah.typ:53`) **and, from R-0803-139 (2026-08-07), the machzor's restored Amidah K'dushah in BOTH its printings** (`rosh-hashanah/amidah-silent-rh.typ`, morning + Mincha) | Sha ×2 · Tsh ×3 | ☑ **RATIFIED** — the evening exclusion was about the missing anchor, not the practice. Q0 (same sitting) lets an approved string travel to a new anchor, which is what R-0803-139 does; the `// provisional — Daniel gate` comment still sitting in `shacharit/amidah.typ` is STALE (Code's lane to clear) |
| *some rise slightly, as at the shore* | Mi Chamocha, morning (`shared/shma-blessings-shacharit.typ:259`) | Sha · Tsh | ☑ **RATIFIED** — the pivot protects the *some…* forms |
| *some turn toward the ark, and rise* | Vay'hi Binso'a — the `rise:` **default** (`shared/torah-service-body.typ:77`) | Sha only | ☑ **RATIFIED** — and the machzor's override is DROPPED so this string now serves both volumes |
| *some bow toward the ark here* | Sh'ma · Procession Call (`…:108`) | Sha · Tsh | ☑ **RATIFIED** as written |
| *some reach to touch the scroll as it passes* | L'cha Adonai HaGedulah (`…:121`) | Sha · Tsh | ☑ **RATIFIED** as written |
| *some point toward the raised scroll* | V'zot HaTorah (`…:184`) — **already recorded for Shacharit under SH-22** | Sha · Tsh | ☑ **RATIFIED** as written |
| *some stay standing until the ark is closed* | Eitz Chayim (`…:282`) | Sha · Tsh | ☑ **RATIFIED** as written |
| *some step back, bowing, taking leave* | Kaddish Shalem (`shared/kaddish-shalem.typ:48`) — M12's string at a third anchor | Sha · Tsh | ☑ **RATIFIED** — approved string travelling to a new anchor |

## B · Shirei Tshuvah only

| Mark (verbatim) | Anchor | Note | Daniel's ruling, 2026-07-30 |
|---|---|---|---|
| *all rise* | Vay'hi Binso'a, the machzor's `rise:` override (`torah-service-rh.typ:59`) | the **rise class** — see Q1. Bare imperative, no "some"; the only mark in the repository that is neither | ☑ **STRUCK** — override dropped; the machzor inherits *some turn toward the ark, and rise*. The only bare imperative in the book leaves it |
| *the ark is opened; many stand* / *many stand* | Avinu Malkeinu (`concluding-rh.typ:28`, on the `ark` conditional) | prints the first form where the ark opens (Mincha), the second where it does not (morning). Two wordings for one practice; **not** the same string as the Vay'hi Binso'a mark | ☑ **REWORDED** — conditional kept, both arms in register: *some rise as the ark opens* / *some rise for this asking* |
| *some rise for the blasts* ×3 | each *Hayom Harat Olam* (`shofar.typ:131, 171, 212`) | the rise class — see Q1 | ☑ **RATIFIED** as written — the pivot protects the *some…* forms |
| *on the High Holy Days, some kneel and bow fully to the ground here — the one time of the year we do* | Aleinu, morning (`concluding-rh.typ:142`) | 19 words — by far the longest mark in the book (the form is "4–8 words"). Deliberately **not** shared: the Ma'ariv and Mincha Aleinus keep M11's *some bend and bow at these words*, because those are the plain standing Aleinu (RH-MAAR-2) | ☑ **RATIFIED AT FULL LENGTH** — 19 words, deliberately |
| *some hold a new fruit — a pomegranate, a first taste of the season* | Shehecheyanu, Day 2 (`concluding-rh.typ:180`) | the practice nobody announces; sits well inside the register | ☑ **RATIFIED** as written |
| *the reader walks in, singing one word* | HaMelech (`hamelech.typ:18`) | describes **the reader**, not "some of us" — the M13 register problem in a new place | ☑ **RATIFIED AS WRITTEN** — recorded exception: a mark may describe one person where it tells the room what is about to happen to it and prescribes nothing (reversed on review, 2026-07-30) |
| *the one who leads walks in, alone* | Hineni (`hineni.typ:19`) | same class as HaMelech's | ☑ **RATIFIED AS WRITTEN** — same recorded exception (reversed on review, 2026-07-30) |
| *some let the room fall silent here* | Un'taneh Tokef (`untaneh-tokef.typ:30`) | morning only — Mincha's Amidah passes `show-ut: false`, so the unit and its mark do not print there | ☑ **RATIFIED** as written |

## C · Two divergences from the approved eleven

1. **M8's label was reworded on the page — RULED 2026-07-30 (reversed on review the same day):
   the PRINTED wording STANDS, in all three volumes.** *Some bow again as the blessing seals* is
   ratified; the 2026-07-05 string *at the gold line* is **superseded and must not be restored.**
   The decisive fact: that approval **predates SH-31**, which made the Shacharit Amidah seals
   non-gold — so whoever reworded the mark was **right**, and only failed to write it down. It is
   written down now. **Zero pages change; the print-locked evening volume is not touched.**
   Original finding follows.
   Approved 2026-07-05 as *some bow again at the gold line*;
   every volume prints *some bow again as the blessing seals* (`shabbat/amidah-silent.typ:26`,
   `shacharit/amidah.typ:26`, both machzor Amidot). The change is defensible on its face — the
   Shacharit seals are **not** gold (SH-31), so "the gold line" would have been false there — but it
   was never recorded. The printed string is now the one in front of Daniel; the approved one is
   above, unedited.
2. **A closing-steps mark exists**, at Elohai N'tzor in all three volumes — see the CORRECTION at the
   top of this file. The 2026-07-06 gate was opened and never closed. **RULED 2026-07-30:
   RATIFIED at that anchor. The gate is now CLOSED.** No edit — the record catches up to the book.
   Daniel added Oseh Shalom in 2026-07-06 precisely so the three-steps-back (SA OC 123:1) would have
   something to sit on; the mark followed, and it stands.

## D · The questions this reopening owes Daniel — **ALL ANSWERED 2026-07-30**

> **Held with Daniel present, on `planning/SITTING-RITUAL-MARKS-Q1.md`. Answers in brief:**
> **Q1 = reword, don't strike** (the pivot stands unamended; the three *some…* rise marks are what
> it protects; the two announcements come into register — Vay'hi Binso'a's override **dropped**,
> Avinu Malkeinu's conditional **kept with both arms reworded**). **Q2 = solved by Q1** — dropping
> the override leaves one wording for the Torah service, and the ark conditional survives only
> because the ark genuinely differs. **Q3 = adopt the doctrine as written** (see the block at the
> head of this file). **Q4 = REVERSED on review the same day — the one-person marks STAND AS WRITTEN**, under a
> recorded exception (the form bars *prescription*; these describe what is about to happen to the
> room). **M13 is therefore genuinely reopenable — flagged, not reopened.** → **REOPENED AND RULED
> the same day** (see §M13 above): the exception turned out to reopen only the *one cup* label,
> which was struck again for redundancy; the **candle-gazing alternate was restored** instead, in
> the evening back matter only. So the flag was right that M13 was reopenable and wrong about
> which half of it the exception reached.
> **Q5 = ratify N14 at its full 19 words.** Plus: **B'rich Sh'meih gets a mark** — *some bow as the
> scroll is lifted out* (machzor only), reversing W4's refusal.
>
> Full reasoning: `DECISIONS-LOG.md` → *The 2026-07-30 sittings*. Page edits:
> `HANDOFF-RULINGS-2026-07-30.md` (Executor: Code). The question text below is kept as the record
> of what was weighed.

**Q1 — the rise/stand class against the pivot.** The pivot paragraph is unambiguous: *"No RISE / SIT
/ SUNG glyphs. The rabbi announces communal movement live."* Five printing marks announce communal
movement: **all rise** (Torah service), **the ark is opened; many stand** / **many stand** (Avinu
Malkeinu), **some rise for the blasts** ×3 (shofar), and in the shared layer **some rise and stand,
as at the shore** (Az Yashir) and **some rise slightly, as at the shore** (morning Mi Chamocha).
They divide cleanly by register: the *some…* four are inherited-practice statements the pivot
protects; **all rise** and **many stand** are announcements, which is the class the pivot removed.
Three readings, all consistent with something already ruled: (a) strike the two announcements and
keep the *some* forms; (b) reword the two into the register (*some rise as the ark opens*), unifying
the two ark wordings into one; (c) ratify all five as a High Holy Day exception, on the ground that
the Days of Awe genuinely do move the whole room. Recommended: **(b)** — it keeps the practice on the
page and the doctrine intact, and it fixes the two-wordings problem in the same stroke. Daniel's.

**Q2 — the two ark wordings.** *the ark is opened; many stand* and *all rise* describe the same
moment in two voices, in two different services. Whatever Q1 decides, one wording should serve both.

**Q3 — the "closed repertory of eleven" itself.** W4 (2026-07-26) refused a B'rich Sh'meih mark on
the ground that the inventory is closed at eleven, while thirty-plus marks were already printing.
RH-1CD-21 makes the B'rich Sh'meih mark available again. The record needs the doctrine restated in
one line — the eleven are the **evening** book's approved set, and SH-22 / RH-1CD-21 open the later
volumes — or a future wave will refuse something else for the same wrong reason.

**Q4 — the register exceptions.** Three marks describe one person, not "some of us": *the reader
walks in, singing one word*, *the one who leads walks in, alone*, and (already flagged at M13) the
raised cup. They may be the right call — a mark that tells the room what is about to happen to it —
but the form's own rule says otherwise, and M13 was struck partly on that ground.

**Q5 — length.** The HHD prostration mark runs 19 words against a stated 4–8. It earns them; it is
also the one place the margin form visibly bends.

## E · Count, corrected

**Twelve approved marks** (M1–M13, M5/M6 merged, M13 restored 2026-07-30 as the candle-gazing
alternate) — all twelve print in the evening volume. *Was eleven until 2026-07-30, when the Kiddush
page stopped being the one back-matter page carrying no mark.*
**Twenty-one further labels print** across Shacharit and Shirei Tshuvah (13 shared · 8
machzor-only) — of which one, *some point toward the raised scroll*, was already recorded under
SH-22, leaving **twenty in no record at all**. The whole layer is **62 `#ritual(` call sites**
(recounted 2026-07-30, after the sittings landed): **25** in `content/rosh-hashanah/`, **17** in
`content/shared/` (each printing in two volumes), **10** in `content/shacharit/`, **10** in the
print-locked `content/shabbat/`. *This session added two — B'rich Sh'meih's mark and M13's — so the
earlier figure of 59 (23 / 17 / 10 / 9) was **one light** even before them; the number above is
counted, not carried forward.* **Two divergences** from the approved
eleven (§C). ~~None of the twenty-one is gated; five raise the pivot question (Q1); **no page change is
proposed by this pass.**~~ **Superseded 2026-07-30 (as amended the same
day): all twenty-one are now gated — the pivot question is answered, N1–N16 and the
already-approved-string block are ratified as written, **the two processional marks stand as
written** under a recorded exception, *all rise* is struck (the machzor's override dropped), Avinu
Malkeinu's two arms are reworded, and one mark is added (B'rich Sh'meih). **M8 stands as printed.**
Final cost: **machzor 5 pages · Shacharit 1 · the print-locked evening volume PIXEL-IDENTICAL.**
See `DECISIONS-LOG.md` → *AMENDMENT — three of the 2026-07-30 rulings REVERSED on review*.**

## Wave B additions — ratified by Daniel, 2026-08-04 (R-0803-117; repertory doctrine: added by ratification)

| Mark | Ruling |
|---|---|
| N17 Ashrei (Shacharit core, unit head) | **Approved** — *some of us rise to dance* (the dance kavanah of R-0803-22 §5, permission-grammar; rendered and shown before ruling) |
| N18 Psalm 150 (Shacharit core, unit head) | **Approved** — *some of us dance* (same sitting) |

Both live in `shared/psukei-core.typ` call sites via the default-neutral `open-ritual:`
parameter on `ashrei()` / `psalm-150()` — the machzor's default-parameter prints carry no mark
and are render-proven pixel-identical (Wave B, `cc37393`).

## The final sitting — ratified and created by Daniel, 2026-08-17 (R-0803-452)

Two of these were already printing with a source comment that read `needs RITUAL-MARKS.md
ratification`. Those comments are deleted in the same commit as these rows: a mark ratified in
the source with nothing here to say so is exactly the gap the comments were holding open.

| mark | file:line | wording | status |
|---|---|---|---|
| morning bow (shared) | `content/shared/awakening.typ:22` | *some bow slightly here — va'ani eshtachaveh* | **RATIFIED R-0803-452** |
| morning bow (machzor) | `content/rosh-hashanah/awakening-rh.typ:56` | *some bow slightly here* | **RATIFIED R-0803-452** |

Two more are **new governed marks**, not ratifications — this document had no entry for either.
Both return a piece of embodied practice that an earlier wave had cut as prose: R-0803-452 ruled
that the loss should come back as a mark rather than as a sentence, which is what the mark
register is for.

| mark | file:line | wording | status |
|---|---|---|---|
| tashlich casting | `content/rosh-hashanah/tashlich-rh.typ:27` | *some empty their pockets, or scatter crumbs, or simply open their hands* | **NEW, R-0803-452** |
| apple in honey | `content/rosh-hashanah/kiddush-maariv-rh.typ:135` | *some dip apple in honey* | **NEW, R-0803-452** |

All four line numbers were true at the commit that landed them; they move with the file. The
wording is the governed text — the anchor is a convenience.

## The dance marks' second reading — R-0803-456(1), 2026-08-18

Both of these were already governed: they entered this document as **N17/N18** in the Wave B
additions above, ratified 2026-08-04 (R-0803-117). What they never carried was an anchor, and
what their call sites carried instead was a comment reading *Daniel ratifies via
RITUAL-MARKS.md* — a gate held open against a ratification that had already happened. R-0803-456(1)
reads them a second time and those two comments are deleted in the same commit as these rows.

| mark | file:line | wording | status |
|---|---|---|---|
| ashrei dance (shared)    | content/shared/psukei-core.typ:33 | some of us rise to dance | RATIFIED R-0803-456(1) |
| psalm 150 dance (shared) | content/shared/psukei-core.typ:39 | some of us dance         | RATIFIED R-0803-456(1) |

Line numbers true at the commit that landed them; they move with the file. The wording is the
governed text — the anchor is a convenience.

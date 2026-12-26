# Style Guide — the Shirei Tfilah books

> **Scope:** this is the voice bible for **every volume** in the family — *Shirei
> Shabbat* (Friday night), *Shirei Shabbat · Shabbat Morning*, and *Shirei Tshuvah*
> (the Rosh Hashanah machzor). One voice across all of them is the point: a line of
> English in the machzor must be indistinguishable from a line of English in the
> evening book. Where a rule is volume-specific it says so.
>
> **How to read this file:** the voice, translation, and transliteration rules below are
> canonical and the reason this file ships. Two sections are historical and no longer
> describe the pipeline: the "Content file format" (a retired markdown/front-matter flow)
> and "Typesetting notes (Phase 0…)". Author units as `.typ` files that begin with
> `#import "../book.typ": *` — see `FORK-YOUR-OWN.md`, not those sections. (The first
> book's earlier working name was "Shir Shabbat"; it is now **Shirei Shabbat**.)

Derived from Daniel's June 2026 draft. Every new section must be indistinguishable in voice
from the existing ones. When in doubt, reread the draft sections, then imitate.

## Page architecture (whole page)

- **Wayfinding rail, outside edge of every page — ACCORDION with fore-edge bleed tab (approved 2026-07-05, `design-lab/margin-lab.typ` / `proofs/2026-07-05-MARGIN-LAB.pdf`; margin-system questions a–g resolved 2026-07-05):** the rail lists all four movements; collapsed sections sit one quiet small-caps line each in fixed-height slots (0.5in). The CURRENT section renders as a solid **indigo (TWID #222a54)** tab with parchment small-caps text, running off the trimmed outer edge, followed by its expanded unit list — the current unit marked with a 2.2pt gold bar + bold indigo text, other units muted. Because the collapsed slots above are fixed-height, the tab's position steps down as the service advances: the closed book shows a progress staircase on the fore-edge, so latecomers can find tonight's section from the outside of the closed book. A one-line italic "what's happening now" caption hangs **below** the accordion behind a short gold rule, and changes per unit. Mirrors on verso/recto — always the *outer* edge. Design assumes 0.125in bleed at the fore edge; confirming the print vendor can accept it is an early implementation task — fallback is tab stops 1–2mm inside the trim (one-line change).
- **Ritual marks (pivot from choreography glyphs, 2026-07-05)**, in the gutter between text block and rail: small gold glyphs + 4–8 word micro-labels marking **inherited embodied practices nobody announces** — steps into the Amidah, bows within it, eyes covered at Sh'ma, tzitzit held, L'cha Dodi turn, etc. Voice: "some of us..." invitations, zero prescription. Labels are **always shown** (the glyph + label *is* the content, not code); no separate legend — the inside-cover legend was CUT (Daniel, 2026-07-05). Repertory: `liturgy-map/RITUAL-MARKS.md` (**APPROVED 2026-07-05** — 11 marks placed: M1–M4, M5/M6 merged, M7–M11, M12; M13 struck). Bowing mechanics live once, as a commentary footnote on the Amidah opening page. Outer margin **stays at 1.25in** (returned from the 1.4in trial): rail 0.98in at the trimmed edge + a ~0.27in glyph gutter beside the text block.
- **Convergence line:** the final verse (or named unit override, per `liturgy-map/CONVERGENCE-MAP.md`) of each non-blessing unit is set in dark gold (#8a6416) in both transliteration and Hebrew columns. For blessings, the chatimah (closing blessing line) is gold — norm: "everyone re-gathers at the gold line, then turns together." **Amidah exception:** only Shalom Rav (Birkat Shalom) is gold; the interior six chatimot stay regular type. How this works is explained in the front matter ("How to use this siddur") and repeated as one line on each section opener. Pages themselves carry only the gold line — no per-page corner cue.
- **Two-color rule:** the entire margin/wayfinding system — rail, tab, glyphs, convergence line — uses only the book's existing palette, indigo (TWID) and gold, against parchment. No third color.
- **Fixed-zone principle:** every content type has one consistent home on every spread — rail at the outer edge, glyphs in the gutter beside it, commentary/notes below or beside the text block, chatimah in-line in gold. A reader should be able to predict where to look for a given kind of information without relearning it page to page.
- **Commentary footnotes, bottom of page:** teachings, historical notes, provocations — in smaller type below a rule, keyed by a light marker (° or letter) from the main text. Distinct from the kavanah (which frames the prayer before it's sung); commentary deepens after. Layout must be stable whether a page has zero notes or four. Footnotes are the settled treatment — the Tufte-style sidenote alternative was mocked up in `design-lab/margin-lab.typ` and rejected after A/B comparison (2026-07-05).

## Page architecture (per liturgical unit)

1. **Title line:** English name (bold) + Hebrew name (bold), e.g. `**L'cha Dodi**  **לְכָה דוֹדִי**`
2. **Kavanah** (italic): 1–3 sentences. Historical/poetic framing, not instruction. Examples from the draft:
   - "*A wedding poem by the mystics of Safed. They would dress in white and walk out to the fields to greet Shabbat like a bride, as the sun set over the mountains.*"
   - "*Singing is resistance work. Joy is resilience. Coming together is resilience. (Psalm 96)*"
   - Tone: intimate, embodied, historically grounded, occasionally political. Never academic. Psalm/source citation in parentheses at the end when relevant.
3. **Two-column table:** transliteration (left), pointed Hebrew (right). Both centered.
4. **Translation** (italic, below): for long texts, broken into labeled verse blocks (`**V1:**`, `**V2:**` or refrain/verse names like `**Bo'i v'shalom:**`).

## Translation voice — the heart of the book

- **Divine name in English is flexible** (SETTLED, superseding the old HaShem-only rule): HaShem, the One, the Holy One, the Eternal, Source of all being, and the like. Never "the Lord," never "King." Epithets are always **capitalized** ("Source of the universe"), and repeats within one prayer agree. Never "Adonai" in the English (that belongs to transliteration only).
- Rescue language: *y'shuah* → "rescue" / "saving help" (warm, concrete; never "salvation"). "Shout to the rock of our rescue."
- Non-hierarchical, embodied, present-tense energy: "we'll dance and delight in you," "Hurry, dear one — the time is here."
- Em-dashes for breath and rhythm. Sentence fragments welcome. Lowercase intimacy over liturgical formality.
- Kavod may stay untranslated when translation would flatten it ("all of it cries: kavod").
- Gender: divine language degendered wherever possible; ancestors include imahot, and the mothers are named first (R-1226-mothers-3).
- Second person for God is intimate but **reverently capitalized — You / Your / Yourself** (SETTLED 2026-07-03), not the majestic "Thou."
- **Shabbat**, never "Sabbath," in the book's own voice; "Sabbath" only inside a quoted published rendering.

## The house lexicon

Some English words carry a church in them. They are not wrong about the Hebrew so much as wrong
about whose book this is. **These words do not appear in this siddur** — not in translations, not in
footnotes, not in rubrics, not in rail captions (R-0803-31, Daniel, 2026-08-03):

**Bible · biblical · scripture · scriptural · worship · Sabbath · Psalter · hymn · eternal life ·
Lord**

Say **Tanakh** or **Torah**, not Bible or scripture. Say **Shabbat**, never Sabbath — including
inside quoted psalm superscriptions, which this book already renders *"for the day of Shabbat."*
Say **Tehillim** or *the psalms*, not the Psalter. Say **song**, or **piyyut** where the form is
what is being taught, not hymn. For *ha'avodah* in the blessings after the Haftarah, say
**the offering** (R-0803-32). For *chayei olam nata b'tocheinu*, say **"planted eternity within
us"** (R-0803-39). *Adonai Tz'va'ot* is never Englished as "Lord of Hosts" or any martial
equivalent. It prints in Hebrew in the Hebrew column and is rendered "Source of all
being" in the English — the Kedushah's gold line is the model, and every other locus
follows it. (R-0803-33, restated R-0803-314.)

**Words that stay, ruled deliberately — do not sweep them.** *priest · altar · sanctuary · redeem ·
idol · pilgrim · kneel · sin · congregation · soul · spirit · heaven · glory*, and *grace* where it
renders **chen**. Each of these carries an actual Hebrew concept — kohen, mizbe'ach, mikdash, ga'al,
avodah zarah, aliyah regel, kara, chet. Removing them would be the opposite mistake.

**The King James register also stays** (R-0803-36) — *hallowed*, *Behold*, *from everlasting to
everlasting*. Biblical cadence inside a translation is not the same defect as church vocabulary in
the book's own voice.

**The test for a borderline word is whether it is used in a Jewish way** (R-0803-37). *Clergy*,
*choir*, *creed* and *grace* are not banned — but *clergy* is the wrong word for **kohanim**, and
a *creed* is not what **emunah** means.

> Gated by `build/tools/lexicon_scan.py`, baselined in `build/tests/lexicon-baseline.json`: the hits
> that predate the ruling are recorded and reported, anything new fails the build. Loci that quote a
> banned word *in order to refuse it* — the three front matters that promise not to say "Lord" —
> live in `build/tests/lexicon-allowlist.json`.

## Hebrew conventions

- Fully pointed (with nikud) throughout; the divine name is set as **יְיָ** (SETTLED, superseding the draft's יְהוָה).
- Source: Sefaria via MCP; record the ref (e.g., `Psalms 96`) in the content file frontmatter.
- Maqaf, sof pasuq, and cantillation: ta'amim on chanted biblical verses only (the Sh'ma line, V'ahavta & tzitzit, the Mi Chamocha verses, V'shamru, the standalone Vayechulu and the Kiddush Vayechulu, Birkat Kohanim); everywhere else, none — the Vayechulu embedded in the silent Amidah stays plain. Keep maqaf as Sefaria gives it.
- Any deliberate deviation from the traditional text (e.g., imahot in the Amidah) is flagged in the content file with a `variant:` note.

## Transliteration conventions (match the draft)

- `ch` for ח and כ rafah · `tz` for צ · `'` (apostrophe) for sheva na (`b'racha`, `n'kab'la`) and to separate vowels (`ha'aretz`, `bo'achem`)
- Sephardi/Israeli pronunciation: `Shabbat` not `Shabbos`, final `-t` not `-s`.
- Divine name transliterated **Adonai** (translation says HaShem — this split is deliberate).
- Capitalize sentence-initial words and proper nouns only.

### v8 style sheet (adopted 2026-07-06, copyeditor pass — canonical)

- **No stress accents** (2026-07-09, supersedes the v8 "mark the stressed syllable" rule): transliteration carries no acute marks anywhere — `Baruch`, `Eloheinu`, `l'olam`, `malchuto`, `Adonai`, `echad`, `mitzrayim`. The rendered-sample gate found a combining acute unreliable in Libertinus Serif and full bold too loud in running text, so Daniel ruled a cleaner page over the newcomer stress cue. (The front-matter "how to use" sentence that explained the accent mark was removed with this change.)
- **Canonical spellings:** `Yisra'el` · `Baruch` (incl. *haKadosh baruch hu* and the Bar'chu response) · `ata` · `asher` · `echad` · `olam` · `gadol` · `elohim` · `Shabbat / haShabbat` (capitalized, double-b, never accented) · `borei p'ri hagafen` · `va'ed`.
- **Final ה after tsere/segol → -eh (final h kept, no accent):** `Oseh shalom`, `aseh`, `m'chayeh`, `ma'aseh`, `r'tzeh`, `yihyeh`, `Ha'oseh`, `oseh fele`, `noteh`, `n'kaveh`, `m'tzaveh`, `yoreh`, `yifteh` — standardizing the old inconsistency where `note`/`n'kave` dropped the h. Aramaic mapik forms keep -eh (`sh'meh`, `malchuteh`). **Proper names are excepted and take their received English spelling** (`Moshe`, never `Mosheh`) — named here because the rule as written would otherwise catch all 13 of them, and did, the first time the class was censused properly (R-0803-173).
- **Bare tsere resolves by suffix rule (RH-1CD-5, Daniel 2026-07-27 — supersedes TASH-2's blanket form):** `־ֵנוּ` → **-einu** (`Eloheinu`, `malkeinu`, `moshi'einu`, `rachameinu`); **"e" everywhere else** (`ken`, `emet`, `sefer`, `keloheinu`). Every already-ruled title keeps its spelling, *Hayom T'am'tzeinu* included. **Named lexical keeps** — spellings that do *not* conform down to the default: **`chein` / `l'chein`** (לְחֵן, "for grace"), and the **`-eit`/`-eim` root — `meitim`, `hameit`** (RH-1CD-18a, 2026-07-29), named *because* the book prints *m'chayeih hakol / m'chayeih meitim* side by side and the most-scrutinized phrase in the volume is not re-spelled to satisfy a default. Where one text prints both systems, the stragglers conform **up** to the keep, never the keep down (Un'taneh Tokef's `-ei` forms — `yikarei`, `tinasei`, `yishakeit`, `porei'ach` — verified already conformant, 2026-07-29).
- **A silent unpointed alef takes no separating apostrophe (RH-1CD-18c, Daniel 2026-07-29):** כַּאדוֹנֵינוּ → `kadoneinu` · כַאדוֹנֵינוּ → `chadoneinu` · לַאדוֹנֵינוּ → `ladoneinu`. The patach sits on the prefix letter and the alef carries no vowel, so there is nothing for an apostrophe to separate — and this is what the same stanza already does at `keloheinu` / `cheloheinu` / `leloheinu`. Reverses `planning/shacharit/panels/PANEL-spec-concluding.md` item 2-6, which had read the apostrophe as carrying the pointing's a-vowel; **logged as a deliberate reversal** (RH-1CD-13: at any Hebrew/transliteration contradiction the Hebrew is the authority). The apostrophe still separates two *sounded* vowels (`ha'aretz`, `bo'achem`).
- **Definite article closed up** (`hashalom`, `hasharet`, `hakol`); apostrophe only to separate vowels (`ha'olam`, `ha'aretz`). No hyphens. **Vav-conjunction closed** (`ushma`, `ulzamer`, `uvo'u`).
- **One apostrophe glyph in transliteration — curly `’` (U+2019)**: transliteration arguments, unit
  and section names, and rail furniture all carry the curly glyph, matching what Typst's smartquotes
  already produce inside content blocks. Swept corpus-wide 2026-08-04 (R-0803-64) and held by
  `apostrophe_census.py` in `check.sh`. **English prose is deliberately not swept** — possessives and
  contractions are a separate editorial question, unruled as of 2026-08-04 — so prose still mixes both
  glyphs. Note the glyph named in the backticks above is the curly one; this line once printed the
  straight U+0027 while asserting the rule, and asserted it in the present tense before any sweep had
  been performed.
- **Hebrew terms in English prose: italic** (`#emph[…]` / `_…_`), never `*…*` (which renders bold). Gloss pattern: *term*, "gloss."
- **Citations: bare parenthetical** — "(Berakhot 17a)", "(Numbers 6:24–26)", en-dash ranges; prose may say "the Talmud teaches… (Berakhot 21b)" but never "(Talmud, Berakhot 12b)".
- **Naming (Wave 4 · D1, 2026-07-08):** the Amidah section opener is titled **Amidah** (עֲמִידָה) everywhere — tab, rail, unit list, eyebrows, and opener all agree; the opener blurb glosses T'filah as the traditional alternate name.

## Content file format

One file per liturgical unit in `content/`, ordered by number:

```markdown
---
unit: lecha-dodi
order: 110
sefaria_ref: "Lecha Dodi"
status: draft | daniel-review | approved | typeset
variant: "5 of 9 verses, per CRC practice"
---
# L'cha Dodi · לְכָה דוֹדִי
## kavanah
...
## hebrew
...
## translit
...
## translation
...
## commentary
- (optional; each bullet becomes a footnote — teachings, history, thoughts. Cite sources.)
```

## Typesetting notes (Phase 0 will refine)

- Hebrew font candidates: SBL Hebrew, Ezra SIL, David Libre, Frank Ruehl CLM — pick for nikud clarity at 11–13pt.
- English: a humanist serif that doesn't fight the Hebrew.
- No page break inside a prayer unit; turns land at unit boundaries.
- Generous margins; the book is held one-handed while standing and singing.

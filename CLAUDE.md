# CLAUDE.md — start here

This repository is **Shirei Tfilah** (שִׁירֵי תְּפִלָּה, "songs of prayer"), the
prayerbook family of Rabbi Daniel Bogard and Central Reform Congregation, St. Louis —
a real congregation's working books, published so other communities can fork them and
make their own. **Three volumes ship from this one codebase:**

| Volume | Slug | Entry point | What it is | Pages |
|---|---|---|---|---|
| **Shirei Shabbat** | `shabbat-maariv` | `build/typst/shirei-shabbat-FULL.typ` | Friday night — Kabbalat Shabbat & Ma'ariv | 75 |
| **Shirei Shabbat · Shabbat Morning** | `shabbat-shacharit` | `build/typst/shirei-shabbat-SHACHARIT.typ` | Shabbat morning — Shacharit & the Torah service | 151 |
| **Shirei Tshuvah** | `shirei-tshuvah` | `build/typst/shirei-tshuvah-FULL.typ` | Rosh Hashanah machzor, both days — evening, morning, Shofar, Mincha, Tashlich, Havdalah | 202 public / 204 licensed |

They are one Typst project sharing one template, one palette, and a `content/shared/`
directory: fully pointed Hebrew, transliteration beside every line, fresh English
translations, teaching footnotes, and a wayfinding margin system (an accordion "rail,"
fore-edge staircase tabs, gold convergence lines, and embodied "ritual marks").
Everything needed to build the PDFs is vendored in the repo — no network required.
**The volumes are not independent**: a liturgical ruling that lands in `content/shared/`
prints in every book that includes it, so verify each ruling in every volume before
calling it done. If a human just told you *"I want to create my own version of a siddur
based on this repository"*, jump to **The customization interview** below: interview
first, edit second — and ask which volume they are starting from.

## Repo map — what is canonical

| Path | What it is |
|---|---|
| `build/typst/shirei-shabbat-FULL.typ`<br>`build/typst/shirei-shabbat-SHACHARIT.typ`<br>`build/typst/shirei-tshuvah-FULL.typ` | **The three books.** One entry point per volume: front matter, section openers, `#include`s of every content file, back matter. Compile the one you mean — and check the other two still compile before you call a shared-file edit done. `sectionopener()` calls: 4 (evening) · 6 (morning) · 17 (machzor — *not* the same as its manifest `opener-count: 7`). |
| `build/typst/book.typ` | **The template.** Palette, geometry, the rail, and every helper (`startprayer`, `stanza`, `eng`/`engn`, `chatimah`, `ritual`, `seasonal`, `submark`…). Volume-agnostic since ARCH W2: it stores no `UNITS`/`ALIASES`/`CAPTIONS` — those come from an edition manifest passed via `#show: book.with(edition: EDITION)`. |
| `build/typst/editions/<volume>.typ` | **The edition manifest** (AR-1). Per-volume data — `UNITS` registry, `ALIASES`, `CAPTIONS`, wordmark, title, opener-count. **One per volume:** `editions/shabbat-maariv.typ` (Friday night), `editions/shabbat-shacharit.typ` (Shabbat morning), `editions/shirei-tshuvah.typ` (the machzor). All three carry `series: "Shirei Tfilah"`. Edit the manifest, not `book.typ`, to change the unit list or captions. |
| `build/typst/content/{shared,shabbat,shacharit,rosh-hashanah}/*.typ` | **The canonical prayer sources** (namespaced in ARCH W1). `shared/` = files more than one volume reuses verbatim (Sh'ma core, Aleinu/Kaddishim in `concluding-body`, `kaddish-shalem`, `seasonal-insertions`, `awakening`, Mi Shebeirach mechanism) — **edit here and you have edited every book that includes it**; `shabbat/` = Friday-night-specific (psalms, L'cha Dodi, Ma'ariv, evening Amidah, Kiddush, frontmatter); `shacharit/` = Shabbat-morning-specific; `rosh-hashanah/` = machzor-specific (Shofar service, Hineni, Tashlich, the RH Amidah). See the annotated map in `FORK-YOUR-OWN.md`. These + `book.typ` + the three manifests + the three entry points are the entire live surface. |
| `build/volumes.json` | **The volume registry** (AR-5). One entry per book; `check.sh` and the GitHub Action fan out over it. Add a book = one JSON entry. |
| `build/typst/content/{shabbat,shacharit,rosh-hashanah}/frontmatter.typ` | Title page, welcome page, "How to use this siddur" spread — **one per volume**. **First thing to personalize**, in whichever book the fork is starting from. |
| `build/typst/content/shared/mi-shebeirach-placeholder.typ` | Public healing-prayer unit (with `mi-shebeirach-verses-public.typ` beside it). The Friedman/Setel setting used at CRC is copyrighted and **not in this repo** — see `FORK-YOUR-OWN.md`. |
| `liturgy-map/` | The **why-record**. `DECISIONS-LOG.md` logs every liturgical ruling ("Claude records; Claude does not decide" — keep that discipline in the fork). `CAPTIONS.md` is the **source of truth for rail captions**: edit it first, then re-wire the `captions` dict in the edition manifest (`build/typst/editions/<volume>.typ`) — never edit the dict alone. Also `RITUAL-MARKS.md`, `CONVERGENCE-MAP.md`, `CHOREOGRAPHY-MAP.md`, `HOWTO-COPY.md`, `STYLE-DECISIONS.md`. |
| `01_STYLE_GUIDE.md` | The **voice bible** — translation voice, transliteration scheme, Hebrew conventions. Every new line of English must be indistinguishable from the existing voice (or from the fork-owner's revised voice, once they define one). |
| `build/fonts/`, `build/tools/` | Vendored OFL fonts and the Typst 0.13.1 binary tarball. Do not edit. |
| Everything else under `build/` | **Retired.** `build/latex/`, `emit*.py`, `units.json`, `main_*_*.typ`, `content_*.typ`, `siddur.typ`, `showcase*/nav*` files, `content/*.md` at the repo root — an earlier md→typ pipeline and design experiments, kept for the record. Reference only; never edit or build from them. |

## How to build

Zero-network, vendored toolchain. The vendored Typst is x86_64-linux-musl, so setup.sh needs Linux x86-64 (WSL counts); on macOS install Typst 0.13.1 yourself and run the compile line directly, or just use the Action:

```bash
bash build/setup.sh    # once per machine/sandbox: unpacks vendored Typst 0.13.1 to /tmp/typst-bin
bash build/check.sh    # the gate: NUL-byte scan + git status + a clean compile of EVERY volume, with page counts

# then compile whichever volume you mean:
/tmp/typst-bin/typst compile --font-path build/fonts build/typst/shirei-shabbat-FULL.typ      out-evening.pdf
/tmp/typst-bin/typst compile --font-path build/fonts build/typst/shirei-shabbat-SHACHARIT.typ out-morning.pdf
/tmp/typst-bin/typst compile --font-path build/fonts build/typst/shirei-tshuvah-FULL.typ      out-machzor.pdf
```

- Run `bash build/check.sh` **after every edit wave, before declaring anything done.** It
  fans out over `build/volumes.json`, so it is the only compile that proves a
  `content/shared/` edit did not break a volume you were not looking at.
- Page spot-checks: `/tmp/typst-bin/typst compile --font-path build/fonts --format png --ppi 100 <entry>.typ "/tmp/out-{p}.png"` then view only the relevant pages.
- **GitHub Action:** every push that touches `build/**` compiles every volume automatically
  (`.github/workflows/build-siddur.yml`, a matrix over `build/volumes.json`) and uploads
  every PDF as an artifact — so a fork
  can be edited entirely on github.com and still produce a book.
- Read `build/README.md` before editing content: it records hard-won gotchas
  (surgical `Edit`s over whole-file rewrites; commit after every verified wave; one
  agent at a time in `typst/content/`; the NUL-byte file-corruption failure mode that
  `check.sh` scans for).

## Completion vocabulary — five states, no adjectives

A volume is in exactly one of these states. Status reports, commit messages, and
handoffs use these words and no invented ones (MEMO-2, 2026-07-24 — "structurally
draft-complete" once described a machzor that still printed "set from the Shacharit
volume" where six prayers belong):

1. **scaffold** — some unit prints a placeholder instead of its text.
2. **draft** — every unit's own text is set; not yet reviewed end to end.
3. **content-complete** — no scaffold language prints anywhere, and every unit prints
   Hebrew. Measured, not asserted: `build/tools/scaffold_scan.py --strict` exits 0.
4. **proof candidate** — content-complete AND the gate is green AND it is worth
   spending paper on. Never use this phrase while the scaffold scan reports anything.
5. **release** — proofed, tagged, published.

The gate measures states 3-4 in its `content gate` section: the scaffold scan (phrases
that print + units that print no Hebrew), a per-volume content floor (unit count and
Hebrew codepoints may grow but never drop — `build/tests/content-floor.json`), and a
required-unit spine by AR-3 id (`build/tests/required-units.json`). After a verified
wave that adds text, raise the floor deliberately:
`CONTENT_FLOOR_UPDATE=1 bash build/check.sh`.

## The customization interview

Before editing **anything**, interview the person forking this book. These questions
are the difference between a find-and-replace and a siddur that is actually theirs.
Ask them conversationally, in batches of 3–4, and record every answer as a ruling in
your fork's `liturgy-map/DECISIONS-LOG.md`.

0. **Which book(s).** Friday night, Shabbat morning, the Rosh Hashanah machzor, or
   several? Everything below is asked per volume they are taking — but rulings 3, 4, 5
   and 9 should be answered ONCE and applied across all of them, or the family
   contradicts itself.
1. **Identity.** Community name, city, rabbi/editor name(s) — and do the books keep the
   names *Shirei Tfilah* (the series), *Shirei Shabbat*, *Shirei Tshuvah*, or take
   their own titles (English + Hebrew)? (Drives the title page in that volume's
   `frontmatter.typ` and the `wordmark`/`title`/`series` in its edition manifest
   `build/typst/editions/<volume>.typ`.)
2. **Movement / denomination.** Reform, Conservative, Reconstructionist, Renewal,
   nondenominational, other? What does that imply for your Hebrew base text? (This
   book's Hebrew follows a Conservative baseline — Lev Shalem-style: full traditional
   text, egalitarian, Sephardi pronunciation.)
3. **God-language in English.** This book's translations avoid "Lord" and "King,"
   degender the divine, and render the Name variously ("HaShem," "the Eternal," "the
   One," intimate "You"). What is *your* practice — Adonai? HaShem? God? Gendered or
   not? "Sovereign" or nothing at all?
4. **Ancestors.** The Amidah here names the matriarchs **and Bilhah and Zilpah**.
   Keep all six mothers, just the four, or the traditional patriarchs-only text?
5. **M'chayeih hakol vs. m'chayeih meitim.** This book prints *both, side by side*
   in G'vurot. Keep the both-text, or choose one?

   > **Rulings 4–5 recur in the Me'ein Sheva recap.** The ancestors line and the
   > m'chayeih phrase appear again in the Magen Avot recap — `content/shabbat/`
   > `amidah-meein-sheva.typ` in the evening book and `content/rosh-hashanah/`
   > `meein-sheva-rh.typ` in the machzor — not only in `amidah-silent.typ`, and the
   > machzor's own Amidah, Hineni and Torah-service files carry them again. As of
   > 2026-08-25 `grep -rl "Bilh" build/typst/content/` returns **ten files across all
   > three volumes**. Before calling either ruling
   > done, `grep` the phrase across ALL of `build/typst/content/` (e.g. `Bilhá`,
   > `meitím`) and change every occurrence — otherwise the books contradict themselves
   > and each other (e.g. four matriarchs in the Amidah, six in Me'ein Sheva).
6. **The service order — walk it.** First ask **which volume(s) they want**: Friday
   night, Shabbat morning, the Rosh Hashanah machzor, or more than one. Then read that
   volume's section lists (in the `units` registry in
   `build/typst/editions/<volume>.typ`) aloud with them, unit by unit: which units to
   keep, cut, or add? Common decision points — *evening:* all six welcoming psalms or
   fewer? All nine verses of L'cha Dodi? Ana B'koach? V'shamru? Me'ein Sheva? Kiddush
   inside the service or at the back? *Morning:* how much P'sukei D'zimra? Full or
   abbreviated Torah service, and which aliyot? *Machzor:* both days or one? Where does
   the Shofar service sit? Tashlich and Havdalah in the book or on a leaflet?
7. **Mi Shebeirach — must be resolved.** The repo ships a placeholder because the
   Friedman/Setel setting is copyrighted. Will they license it, use another setting,
   write their own, or keep the classical-formula placeholder?
8. **Music tradition.** What is sung vs. recited in their room? Whose melodies
   (Carlebach, Friedman, chassidic, choral, their own)? Any call-and-response
   conventions? Does the "everyone re-gathers at the gold line" convergence norm
   match how they actually daven, or should it be re-tuned?
9. **Transliteration.** Keep the house scheme (Sephardi/Israeli, `ch`/`tz`,
   apostrophes for sheva, acute accents for stress — see `01_STYLE_GUIDE.md`) or
   change it? Transliterate everything, or only what's sung?
10. **Seasonal needs.** Which back-matter insertions matter to them (Ten Days of
    Awe, festivals, Omer, Chanukah/Purim Al HaNisim)? Anything local to add — a
    yahrzeit page, an announcements page?
11. **Audience.** Interfaith families? First-timers? Kids? Average Hebrew literacy?
    (Drives footnote density, the welcome page, and how much the how-to spread
    explains.)
12. **Print reality.** Keep 7×10 full-color? Or budget black-and-white? Page-count
    ceiling? Binding? Any need for a large-print edition?
13. **Ritual marks.** Keep the "some of us…" embodied-practice marks in the margin?
    Any local customs to add or drop?
14. **Untouchables.** Which texts does their community know by heart and must not
    change — words, melodies, or page habits to preserve exactly?

## First-draft recipe (minimum viable personalization)

After the interview, produce a compiling first draft in one pass:

1. **Title page** — edit the `frontmatter.typ` of the volume they are starting from
   (`content/shabbat/`, `content/shacharit/`, or `content/rosh-hashanah/`): title,
   community name, city, editor. If renamed, also change the `wordmark` (and `title`,
   and `series` if they are not keeping *Shirei Tfilah*) in that volume's edition
   manifest `build/typst/editions/<volume>.typ` — the page footer reads it from there
   now. Do this once per volume they are taking.
2. **3–5 interview-driven text choices** — the highest-visibility rulings only:
   e.g. the divine-name rendering in two or three flagship units, the
   m'chayeih choice, the ancestors line, one keep/cut decision, and the Mi
   Shebeirach resolution. Surgical edits; leave the rest for the roadmap.
   (For the m'chayeih and ancestors choices, `grep` `build/typst/content/` first —
   both recur in `amidah-meein-sheva.typ`; change every occurrence.)
3. **Rebuild** — `bash build/check.sh` until green; note the page count.
4. **Deliver** the PDF (or point at the Action artifact) **plus the roadmap below**,
   and log every ruling in `liturgy-map/DECISIONS-LOG.md`.

## Roadmap template (propose this, adapted to their answers)

- **Phase 1 — Identity.** Title page, book name, footer wordmark, welcome page
  rewritten in their community's voice. Keep the CC BY-NC-SA attribution line
  (per `LICENSE.md`): there is no separate credits page, so place it in the
  title-page footer in `frontmatter.typ` (or add a short colophon there).
- **Phase 2 — Liturgical choices.** Execute the service-order rulings: cut/add/reorder
  units (keep `UNITS`, the opener item lists, and the includes in sync — see
  `FORK-YOUR-OWN.md`); ancestors, m'chayeih, Mi Shebeirach, seasonal set.
- **Phase 3 — Voice & translation pass.** Define their translation voice (revise
  `01_STYLE_GUIDE.md` first, then apply), sweep every English line for consistency;
  verify all Hebrew against Sefaria as you go.
- **Phase 4 — Music conventions.** Mark what's sung vs. recited, re-tune the gold
  convergence lines to their melodies (`liturgy-map/CONVERGENCE-MAP.md`), adjust
  rubrics and ritual marks to their choreography.
- **Phase 5 — Own the teaching layer.** Rewrite footnotes and rail captions in their
  voice (CAPTIONS.md first, then re-wire the dict), tune the palette and format if
  desired, proof the whole book page by page, print a physical proof.

## Guardrails

- **Hebrew is sacred text: verify, never improvise.** Check any Hebrew you touch
  against Sefaria (or a standard siddur). Keep nikud (vowel points) intact — never
  "fix" pointing by eye; edit Hebrew only as surgical string replacements.
- **Use the house helpers** — `startprayer` / `stanza` / `eng` / `engn` / `chatimah` /
  `rubric` / `ritual` / `seasonal` / `seasonmark` / `submark` — rather than raw layout.
  Signatures and a worked example are in `FORK-YOUR-OWN.md`.
- **`startprayer` titles must resolve** in the manifest's `units` registry (via
  `aliases` if the display title differs). If you rename or add a unit, update `units`
  in `editions/<volume>.typ` *and* the matching `sectionopener()` `items` list in that
  volume's entry point (openers are `sectionopener(…, compact: true)`, some machzor ones
  additionally `bare: true` — there are no longer any inline opener variants; edit their
  `items` args directly. **`bare: true` prints the title lockup ONLY** — no blurb, no
  items grid, no cue, no epithet, per R-0803-188 — so text written into a bare opener's
  blurb reaches the web-reader feed and never reaches the page). A unit that
  lives in `content/shared/` appears in more than one manifest: fix all of them.
- **CAPTIONS.md first**, then the `captions` dict in the edition manifest
  (`editions/<volume>.typ`) — and nowhere else.
- **Stable unit IDs (AR-3):** `startprayer`/`submark` take an optional `id:`
  (`<section>.<unit>@<occasion>-<service>`); omit it and output is byte-identical.
  See `FORK-YOUR-OWN.md` §2.
- **Contrast:** functional text (chatimah lines, cue rules) uses the *dark* gold
  `GOLDD` for readability; don't lighten it or swap in `GOLD` for running text.
- **Process hygiene** (from `build/README.md` — each rule was earned): small surgical
  edits, `bash build/check.sh` after every wave, commit after every verified wave,
  one agent at a time inside `build/typst/content/`. The NUL scan in check.sh exists
  because a Windows↔Linux mount once truncated files with NUL bytes — take a
  non-clean scan seriously.
- **Don't commit the licensed texts** — `content/shared/mi-shebeirach-local.typ`,
  `content/shared/mi-shebeirach-verses-local.typ`, the `mi-shebeirach*.typ` selectors
  written by `setup.sh`/`check.sh`, and the machzor's
  `content/rosh-hashanah/reading-translations-local.typ`. All are gitignored; they are
  licensed to CRC only. Don't edit `build/fonts/` or `build/tools/`.

For the detailed file map, helper reference, palette notes, and troubleshooting:
**`FORK-YOUR-OWN.md`**.

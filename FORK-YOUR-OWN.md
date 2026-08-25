# FORK-YOUR-OWN — the detailed reference

For humans and agents actually making a new community's prayerbooks out of these.
Read `CLAUDE.md` first for the interview, recipe, and guardrails; this file is the
mechanics.

**Three volumes ship from this codebase** — *Shirei Shabbat* (Friday night),
*Shirei Shabbat · Shabbat Morning*, and *Shirei Tshuvah* (the Rosh Hashanah machzor),
together the *Shirei Tfilah* family. They share one template, one palette, one helper
vocabulary, and a `content/shared/` directory. Almost everything below is true of all
three; where a path is volume-specific it is named as such.

## 1 · Annotated file map

The live surface is three things: the service orders, the template, and the content
files. Everything else under `build/` is a retired earlier pipeline (see `CLAUDE.md`).

### The service orders — one entry point per volume

| Volume | Slug | Entry point | `sectionopener()` calls | Pages |
|---|---|---|---|---|
| Friday night | `shabbat-maariv` | `build/typst/shirei-shabbat-FULL.typ` | 4 | 75 |
| Shabbat morning | `shabbat-shacharit` | `build/typst/shirei-shabbat-SHACHARIT.typ` | 6 | 151 |
| Rosh Hashanah machzor | `shirei-tshuvah` | `build/typst/shirei-tshuvah-FULL.typ` | 17 | 202 |

Front matter → sections → back matter. Each section is an opener plus `#include`s of
content files, in service order. **Openers call `sectionopener(..., compact: true)`**
from `book.typ` (the compact variant folds the opener and its first unit onto one
page); some machzor openers add **`bare: true`**, which prints the title lockup *only*
— no blurb, no items grid, no cue, no epithet. When you edit a section's unit list you
must update the opener's `items` list *there* — in the `sectionopener()` call — as well
as the `units` registry in that volume's edition manifest
(`build/typst/editions/<volume>.typ`, §3).

Which volumes get built is declared once in `build/volumes.json` (AR-5); `check.sh` and
the GitHub Action both fan out over it, so adding a fourth book is one JSON entry.

### The content files — `build/typst/content/{shared,shabbat,shacharit,rosh-hashanah}/`

Namespaced in ARCH W1 (AR-4). **`shared/`** holds units more than one volume reuses —
**an edit here changes every book that includes it.** The other three directories are
volume-specific. The `#include` paths in each entry point carry the subdir, and every
content file begins with `#import "../../book.typ": *` (two levels up).

#### `shared/` — used by more than one volume

| File | Units it holds |
|---|---|
| `maariv-shma.typ` | The Sh'ma (with `#submark("V'ahavta & Tzitzit")` mid-unit) |
| `shma-blessings-shacharit.typ` | Bar'chu · Yotzer Or (submarks: El Adon, El Baruch G'dol De'a) · Ahavah Rabbah · Emet v'Yatziv (submark: Mi Chamocha) |
| `awakening.typ` | Modah / Modeh Ani · Mah Tovu · Asher Yatzar · Elohai N'shamah · Birchot HaShachar · Birkot HaTorah · Eilu D'varim · Hareini + morning psalms |
| `torah-service-body.typ` | Vay'hi Binso'a · Sh'ma · L'cha Adonai HaGedulah · the Torah and Haftarah blessings · V'zot HaTorah |
| `concluding-body.typ` | Mi Shebeirach (via the placeholder mechanism, §6) · Aleinu · Mourner's Kaddish · Birkat Kohanim · Adon Olam |
| `concluding-hymns.typ` | Ein Keloheinu · Yigdal |
| `kaddish-shalem.typ` | Kaddish Shalem |
| `seasonal-insertions.typ` | Back matter: Ya'aleh V'yavo · Al HaNisim (Chanukah + Purim) · Ten Days insertions (Zochreinu etc.) · Counting the Omer · Festival Kiddush |
| `psukei-core.typ`, `psukei-reserve.typ`, `amidah-fragments.typ`, `tallit.typ`, `colophon.typ` | Shared building blocks pulled in by the morning volumes |
| `mi-shebeirach-placeholder.typ`, `mi-shebeirach-verses-public.typ` | The public healing-prayer unit (§6) — plus the gitignored selectors `mi-shebeirach.typ` / `mi-shebeirach-verses.typ` and the licensed `*-local.typ` files |

#### `shabbat/` — Friday night only

| File | Units it holds |
|---|---|
| `frontmatter.typ` | Title page · welcome page ("This book is for you") · "How to use this siddur" spread |
| `kabbalat-inline.typ` | Yedid Nefesh · Lighting the Shabbat Candles · Shalom Aleichem |
| `psalms-A.typ` | Psalm 95 · Psalm 96 · Psalm 97 |
| `psalms-B.typ` | Psalm 98 · Psalm 99 · Psalm 29 |
| `ana-bkoach.typ` | Ana B'koach |
| `lcha-dodi.typ` | L'cha Dodi (all nine verses) |
| `psalms-92-93.typ` | Psalm 92 · Psalm 93 |
| `maariv-before.typ` | Bar'chu · Ma'ariv Aravim · Ahavat Olam |
| `maariv-after.typ` | Emet v'Emunah (with `#submark("Mi Chamocha")`) · Hashkivenu · V'shamru · Chatzi Kaddish |
| `amidah-silent.typ` | The silent Amidah, seven blessings: We Open Our Lips (Adonai S'fatai) · Avot v'Imahot · G'vurot · K'dushat HaShem · K'dushat HaYom · Avodah · Modim · Shalom Rav · Elohai N'tzor |
| `amidah-vayechulu.typ` | Vayechulu |
| `amidah-meein-sheva.typ` | Me'ein Sheva **(Magen Avot recap — repeats the ancestors line and the m'chayeih phrase from `amidah-silent.typ`; apply those rulings here too)** |
| `kiddush.typ` | Kiddush for Shabbat evening (back matter) |

It also includes, from `shared/`: `maariv-shma.typ`, `concluding-body.typ`,
`seasonal-insertions.typ`, and the Mi Shebeirach mechanism.

#### `shacharit/` — Shabbat morning only

| File | Units it holds |
|---|---|
| `frontmatter.typ` | Title page · welcome page · "How to use this siddur" spread |
| `shma-blessings.typ` | The morning Sh'ma-blessings assembly (imports `morning-shma-blessings` from `shared/shma-blessings-shacharit.typ`) |
| `amidah.typ` | The Shabbat-morning Amidah: Adonai S'fatai · Avot v'Imahot · G'vurot · K'dushah · K'dushat HaYom (submark: Yism'chu) · R'tzei · Modim (submark: Modim D'Rabbanan) · Birkat Kohanim + closing |
| `torah-service.typ` | The morning-specific end of the Torah service: Av HaRachamim · Birkat HaGomel · El Na R'fa Na · Blessing the New Month · A Prayer for Peace · A Prayer for the State of Israel · Hatikvah · Psalm 29 |
| `concluding.typ` | Aleinu · Mourner's Kaddish · Kaddish Shalem · Adon Olam (pulls Ein Keloheinu and Yigdal from `shared/concluding-hymns.typ`) |
| `hallel.typ` | The full Hallel — blessing, Psalms 113–118, closing blessing (back matter) |
| `kiddush.typ` | Kiddusha Rabbah, the daytime Kiddush (back matter) |
| `full-psukei.typ` | The full P'sukei D'zimra, back matter — assembled from `shared/psukei-reserve.typ` for rooms that want more than the core |
| `seasonal.typ` | Morning seasonal insertions (from `shared/seasonal-insertions.typ`) |

It includes `shared/tallit.typ`, `shared/awakening.typ`, and `shared/psukei-core.typ`
directly, and reaches the rest of `shared/` by import: `shma-blessings-shacharit.typ`,
`torah-service-body.typ`, `concluding-body.typ`, `concluding-hymns.typ`,
`psukei-reserve.typ`, `seasonal-insertions.typ`.

#### `rosh-hashanah/` — the machzor only

| File | Units it holds |
|---|---|
| `frontmatter.typ` | Title page (with the *Shirei Tfilah* series mark) · welcome · how-to spread |
| `candles-rh.typ` | Candle lighting |
| `kabbalat-shabbat-rh.typ` | The Kabbalat Shabbat leaf for when RH falls on Shabbat — **held back, not wired in**; the entry point names it only in a comment (RH-SHAB-2) |
| `maariv-rh.typ` | V'shamru · Bar'chu · Ma'ariv Aravim · Ahavat Olam · Emet v'Emunah (submark: Mi Chamocha) · Hashkivenu · Tik'u vaChodesh · Chatzi Kaddish |
| `amidah-maariv-rh.typ` | The evening RH Amidah: Vatodi'einu · Adonai S'fatai · Avot v'Imahot · G'vurot · K'dushat HaShem (submark: Uv'chein) · K'dushat HaYom · R'tzei · Modim + closing |
| `meein-sheva-rh.typ` | Vayechulu & Me'ein Sheva **(recap — carries the ancestors line and the m'chayeih phrase again)** |
| `kiddush-maariv-rh.typ` | Vayechulu at the Kiddush · Yaknehaz · Kiddush |
| `concluding-maariv-rh.typ`, `concluding-rh.typ` | Avinu Malkeinu · Hayom T'am'tzeinu · Aleinu · Mourner's Kaddish · Shehecheyanu & a New Fruit · Adon Olam |
| `awakening-rh.typ` | The RH morning Awakening — **Hineni first**, then Modah / Modeh Ani · Mah Tovu · Asher Yatzar · Elohai N'shamah · Birchot HaShachar · Birkot HaTorah · Eilu D'varim |
| `hineni.typ` | Hineni, full text (back matter) |
| `hamelech.typ` | HaMelech — the morning's opening cry |
| `amidah-silent-rh.typ` | The RH morning Amidah, with K'dushah and Uv'chein |
| `untaneh-tokef.typ` | Un'taneh Tokef — included by `amidah-silent-rh.typ` behind its `show-ut` flag, not from the entry point |
| `torah-service-rh.typ` | Taking Out the Torah · Called to the Torah · Genesis 21 · The Akedah · Haftarah Day 1 (Hannah) · A Voice in Ramah |
| `reading-translations-public.typ` | Translations of the Torah/Haftarah readings — **the public lane**; `reading-translations-local.typ` and the `reading-translations.typ` selector are gitignored (§6) |
| `shofar.typ` | The Shofar service: Hayom Harat Olam · Zichronot · Shofarot |
| `mincha-rh.typ` | Mincha for Rosh Hashanah |
| `tashlich-rh.typ` | At the Water's Edge |
| `havdalah-rh.typ` | Havdalah |
| `psalm-27-rh.typ`, `psalm-121-rh.typ` | Psalm 27 (Adonai Ori) · Psalm 121 |
| `shma-blessings.typ` | The RH morning Sh'ma-blessings assembly |

**The machzor is wired differently from the two Shabbat volumes.** Because Rosh
Hashanah reuses whole services in different orders (evening, morning, Mincha) and
because RH-falls-on-Shabbat needs alternates, most machzor files export *named
functions* that `shirei-tshuvah-FULL.typ` `#import`s and calls where it wants them —
only ten files are plain `#include`s. If a unit seems to be missing from the entry
point, `grep` for its function name before concluding it isn't in the book. It also
uses `shared/tallit.typ`, `shared/kaddish-shalem.typ`, `shared/psukei-reserve.typ`,
and `shared/colophon.typ`.

Every content file begins with `#import "../../book.typ": *` (two levels up, since the
file lives in `content/shared/`, `content/shabbat/`, `content/shacharit/`, or
`content/rosh-hashanah/`) — a new file needs that line too.

### The template — `build/typst/book.typ`

Read the header comments; they are the design log. The pieces you'll touch:

- **Palette constants:** `INK` (body text), `TWI`/`TWID` (indigo / dark indigo —
  headings, rail tab), `GOLD` (decorative gold — rules, eyebrows, marks), `GOLDD`
  (dark gold — chatimah/convergence text), `PARCH` (page parchment), `MUT`/`FAINT`
  (muted grays). See §4 before changing any of these.
- **Geometry constants:** `MARGIN-OUT` (1.25in outer margin), `RAILW` (0.98in rail),
  `GUT` (the ritual-mark gutter, derived), `COLLAPSED-STEP` (0.5in fixed slot per
  collapsed rail section — this is what makes the fore-edge staircase work), `BLEED`
  / `BLEEDW` (fore-edge bleed tab toggle), `RAIL-DY`. Locked as a system; change
  with care.
- **The edition manifest — `build/typst/editions/<volume>.typ`:** since ARCH W2 the
  volume data lives here, not in `book.typ`. `book.typ` receives it via
  `#show: book.with(edition: EDITION)` and reads it through the `ss-edition` state.
  The manifest holds:
  - **`units` registry:** the sections and their unit lists. Drives the rail's
    expanded list *and* `startprayer`'s automatic unit resolution; must mirror the
    opener `items` lists in that volume's entry point. (`sections` is derived from it;
    `opener-count` says how many are front-of-book movement openers — 4 in the evening
    book, the 5th "Seasonal & Kiddush" being rail-only; 6 in the morning book, with
    "Hallel & Kiddush" as rail-only back matter; **7 in the machzor**, which is *not*
    the number of `sectionopener()` calls in its entry point — the machzor prints 17,
    because the rail scopes by service rather than by this count.)
  - **`aliases`:** maps display-title stems that don't share a prefix with their
    registry unit name (e.g. `"we open our lips" → "The Silent Amidah"`).
  - **`captions`:** one italic "what's happening now" line per unit, shown under the
    rail. Source of truth is `liturgy-map/CAPTIONS.md` (§5).
  - **`wordmark` / `title`:** the footer wordmark and title metadata.
- **The rail (in `book.typ`):** rendered from the page background; it finds the current unit via
  invisible page-anchored `<ss-unit>` metadata marks that `startprayer`, `submark`,
  and `sectionopener` drop *after* their pagebreak (never via lagging state). You
  should not need to touch the rail code itself.

## 2 · The helpers, with a worked example

Signatures (all defined in `book.typ`):

```
startprayer(en, he, sec: "Kabbalat Shabbat", newpage: false, unit: none, id: none)
    Unit header: gold eyebrow (sec), English + Hebrew title, gold rule.
    Resolves `en` against UNITS/ALIASES (or the `unit:` override) and updates
    the rail + caption automatically. Unmatched titles clear the unit marker.
    `id:` (optional, AR-3) records a stable unit id on the page-anchored mark —
    omit it and the mark is byte-identical to before (the current evening book).
stanza(tr, he, label: none)      two-column block: transliteration | pointed Hebrew
                                 (optional small-caps gold label above, e.g. "All")
eng(s)                           italic English translation paragraph
engn(s, n)                       same, with a teaching footnote n anchored at its end
note(s)                          a bare footnote
chatimah(tr, he)                 the convergence line — dark gold (GOLDD), both columns
rubric(s)                        centered italic stage direction
ritual(label)                    gold "standing person" mark in the gutter + 4–8 word
                                 micro-label ("some bow as the blessing opens")
seasonal(cue, tr, he, en)        compact one-line seasonal swap behind a gold hairline
                                 (e.g. mashiv haruach / morid hatal)
seasonmark(s)                    gold pointer to the back-of-book Seasonal Insertions
submark(name, id: none)          advance the rail mid-prayer WITHOUT a header (for units
                                 living inside another prayer); asserts if name doesn't
                                 resolve in UNITS/ALIASES. `id:` as in startprayer.
sectionopener(idx, en, he, blurb, items, cue: none)   full-page section opener
hb(s) / hbt(s)                   Hebrew text in David Libre / Ezra SIL (cantillated)
eyebrow(s) / eyebrowsm(s)        small gold tracked caps
```

**Stable unit IDs (AR-3).** As the repo grows into a family of volumes, units can
carry a stable identifier so cross-volume tooling, indexes, and shared fragments can
name a unit unambiguously. The convention is:

```
<section>.<unit>@<occasion>-<service>
    e.g.  shma.vahavta@shabbat-maariv     amidah.gvurot@shabbat-shacharit
```

Pass it via `id:` on `startprayer`/`submark`. It is **purely additive**: when omitted
(the entire current evening book) the page-anchored `<ss-unit>` mark is unchanged, so
output is byte-identical. New units may adopt IDs at wiring time; specs under
`planning/` already carry them as front-matter metadata. The evening book takes them
lazily or never — there is no requirement to backfill.

**Worked example** — a complete small unit in house style (this is real code; a new
unit for, say, Oseh Shalom as a closing song would look exactly like this):

```typst
// ===================== OSEH SHALOM =====================
#startprayer("Oseh Shalom · Maker of Peace", "עֹשֶׂה שָׁלוֹם", sec: "Concluding", newpage: true)
#rubric([We sing together.])
#ritual([some step back, bowing, taking leave])
#stanza("Osé shalóm bimromáv, hu ya'asé shalóm aléinu,",
  "עוֹשֶׂה שָׁלוֹם בִּמְרוֹמָיו, הוּא יַעֲשֶׂה שָׁלוֹם עָלֵינוּ,")
#chatimah("v'al kol Yisra'él, v'al kol yosh'véi tevél, v'imrú: Amén.",
  "וְעַל כָּל יִשְׂרָאֵל, וְעַל כָּל יוֹשְׁבֵי תֵבֵל, וְאִמְרוּ אָמֵן.")
#engn("May the One who makes peace in the high places make peace for us, for all Israel, and for all who dwell on earth — and say: Amen.",
  [Sung to close the Kaddish and, in many communities, the whole evening — the prayer's last movement is always outward, toward everyone.])
```

To make that unit *exist* you would also: add `"Oseh Shalom"` to the Concluding
section's list in `units` (the edition manifest `editions/<volume>.typ`), add it to
the Concluding opener's item list in `shirei-shabbat-FULL.typ`, add a caption line to
`liturgy-map/CAPTIONS.md` and wire it into the manifest's `captions` dict, and place
the code in `content/shared/concluding-body.typ` (or its own file plus an `#include`).
Then `bash build/check.sh`.

## 3 · Adding, removing, and reordering units — the sync rule

Four places must agree; `check.sh` + a page flip catches drift:

1. **The content itself** — the unit's code in a `content/{shared,shabbat}/*.typ`
   file, and the `#include` order in `shirei-shabbat-FULL.typ` if files move.
2. **`units` in the edition manifest** (`editions/<volume>.typ`) — the rail's unit
   list per section, in service order.
3. **The opener item lists in `shirei-shabbat-FULL.typ`** — the `items` argument of
   each of the four `sectionopener(..., compact: true)` calls. These are display
   copies of the same list.
4. **`captions`** (in the manifest) — a line per unit (missing key = blank caption,
   not an error) — and `aliases` if the display title's stem doesn't prefix-match the
   unit name.

Removing a unit: delete its code, remove it from `units` and the opener list (leave
its caption harmlessly orphaned or delete it). Reordering: reorder all of the above
identically. Renaming: remember `startprayer` matches on the title stem *before*
the `·` — if the new display name no longer prefix-matches, add an `aliases` entry
(in the manifest) or pass `unit: "Registry Name"` to `startprayer`.

## 4 · Changing the palette safely

The palette lives at the top of `book.typ` — seven constants, used everywhere. The
book is deliberately two-color (indigo + gold on parchment). If you re-color:

- **Contrast is load-bearing.** `GOLDD` (`#6f4f0f`) exists because the decorative
  gold (`GOLD`, `#bd8a2e`) is too light to *read* at text sizes on parchment
  (`#fbf7ef`). Chatimah/convergence lines, and the cue rules, are functional text
  set in `GOLDD` — if you swap colors, keep the "dark variant for anything readers
  must read" split and check contrast (aim ≥ 4.5:1 against your page color for
  9–10pt text; `GOLDD` on `PARCH` measures 7.02:1, `GOLD` does not clear the floor).
- **Printing in black and white?** This book is set for color and does not carry the
  constraint (R-0803-294). `GOLDD` and `MUT` are near-identical in greyscale, so a
  B&W fork should give the gold its own darker tone — or drop to one ink and let the
  convergence lines carry their meaning by position rather than by color.
- Keep the rail tab (`TWID`) dark enough that `PARCH`-colored small caps stay
  legible on it, and dark enough to read as the fore-edge staircase on a closed book.
- Change constants only — never inline a hex into content files. (A few content
  files carry two fixed grays for translation text, `#4a4a52` / `#2e2c26`; sweep
  those only if you re-color the whole text system.)

## 5 · Captions: CAPTIONS.md → the edition manifest

`liturgy-map/CAPTIONS.md` is the editorial source of truth — one approved line per
unit, with the voice rules and the dedupe-against-kavanah rule at the top. The
workflow is: **edit/approve the line in CAPTIONS.md first, then copy it into the
`captions` dict in the edition manifest (`build/typst/editions/<volume>.typ`) — and
nowhere else.** The dict key must exactly match the unit's name in `units` (that's how
`startprayer` finds it). Keep both files in step so the next editor can trust either.

## 6 · The Mi Shebeirach placeholder

At CRC the healing prayer is sung to the Debbie Friedman / Drorah Setel setting
(1988) — copyrighted, so **not in this repo**. Mechanics:

- `concluding-body.typ` includes `mi-shebeirach.typ` at the healing-prayer slot.
- `mi-shebeirach.typ` is a **one-line selector, generated by the build**
  (`build/setup.sh` and `build/check.sh` both refresh it; it is gitignored):
  - if `build/typst/content/mi-shebeirach-local.typ` exists (private, gitignored),
    the selector includes it — that's how CRC builds with the licensed setting;
  - otherwise it includes `mi-shebeirach-placeholder.typ` — the committed,
    public-domain-safe classical formula. This is what CI builds.
- **For your fork:** either edit `mi-shebeirach-placeholder.typ` directly with your
  community's (rights-cleared) text, or drop your licensed setting into your own
  `mi-shebeirach-local.typ` and keep it out of your public history too.
- **If your local setting is sung by the whole room**, pass `gold: true` on its
  `#stanza` calls — that is the book's convergence signal, and the front matter
  promises it. Nothing in the repo can do this for you: the gilding lives in your
  gitignored file, so every licensed fork applies that one flag itself
  (R-0803-274).
- Consequence: a bare `typst compile` on a *fresh clone that has never run
  `setup.sh` or `check.sh`* fails with "file not found: mi-shebeirach.typ" — run
  `bash build/setup.sh` first (you need it for the binary anyway).

## 7 · Troubleshooting

- **"unknown font family" / Hebrew renders as boxes or falls back** — you forgot
  `--font-path build/fonts`. The book needs David Libre, Ezra SIL, and Libertinus
  Serif, all vendored there. (Paths in the compile examples are relative to the
  repo root; `check.sh` runs from inside `build/`, hence its `--font-path fonts`.)
- **"file not found: mi-shebeirach.typ"** — run `bash build/setup.sh` (see §6).
- **`check.sh` reports NUL BYTES in a file** — the file was truncated/corrupted at
  the byte level (historically: a Windows↔Linux mount lag during writes). Restore it
  from git (`git checkout -- <file>`), re-apply your edit surgically, re-run.
- **`submark(): '<name>' not found in UNITS/ALIASES`** — the assertion doing its
  job. Fix the name, or add the unit/alias (§3).
- **A unit header prints but the rail doesn't mark it** — its `startprayer` title
  stem didn't resolve; add an `ALIASES` entry or pass `unit:`.
- **Words print literally on the page (e.g. `line`, `v(6pt)`)** — you're in markup
  mode; every function call in content position needs its own `#` (`#v(6pt)`,
  `#line(...)`). A known past bug in the back-matter opener.
- **Footnote weirdness** — footnote numbering restarts per page by design (the
  counter reset lives in the page background), and entries are set unbreakable so a
  note never splits across a page turn. Very long notes therefore push content;
  shorten the note rather than fighting the layout.
- **Compile is clean but pages shifted** — expected after content edits; the rail,
  staircase, and captions all recompute. Spot-check openers and any page you edited
  with the PNG render (see `CLAUDE.md`).
- **Windows** — the shell scripts are bash; use WSL, or just push and let the GitHub
  Action build. **macOS** — the scripts are fine, but `build/setup.sh` unpacks an
  `x86_64-linux-musl` Typst binary that cannot run there: install Typst 0.13.1 yourself
  (`brew install typst`) and run the `typst compile` line directly instead. Beware creating a file literally named `NUL`
  via bad redirects on Windows; it's gitignored but confuses tools.

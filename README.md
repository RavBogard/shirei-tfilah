# Shirei Tfilah · שִׁירֵי תְּפִלָּה

**A real congregation's sung prayerbooks — open for you to make your own.**

*Shirei Tfilah*, "songs of prayer," is the prayerbook family of Central Reform
Congregation in St. Louis: complete, singable, fully typeset volumes built from one
codebase. Fully pointed Hebrew, a singable transliteration beside every line, fresh
English translations, teaching footnotes, and a wayfinding margin system that lets a
latecomer find the service from the fore-edge of the closed book.

It is a single [Typst](https://typst.app) project with the entire toolchain vendored
in the repo — no downloads, no installs. Fork it, and it builds your book.

## The books

| Volume | | What it is | Pages | Here? |
|---|---|---|---|---|
| **Shirei Shabbat** | שִׁירֵי שַׁבָּת | Friday night — Kabbalat Shabbat & Ma'ariv, from Yedid Nefesh through Adon Olam | 75 | **published here** |
| **Shirei Shabbat · Shabbat Morning** | שִׁירֵי שַׁבָּת | Shabbat morning — Birkot HaShachar, P'sukei D'zimra, Shacharit, and the full Torah service | 151 | in proof at CRC |
| **Shirei Tshuvah** | שִׁירֵי תְּשׁוּבָה | A machzor for Rosh Hashanah, both days — evening and morning, the Shofar service, Mincha, Tashlich, Havdalah | 202 | in proof at CRC |

All three are 7×10″ and share one template, one palette, and one wayfinding system —
a congregation that learns to read one of them can read all of them. **Shirei Shabbat
is the volume published in this repository today**; the other two are being proofed for
their first print run at CRC and will follow here. Everything below already works, and
will work for them unchanged: volumes are declared in `build/volumes.json`, and CI
builds every volume listed there on every push.

Latest builds, always current: **[ravbogard.github.io/shirei-shabbat-siddur](https://ravbogard.github.io/shirei-shabbat-siddur/)**

## Make your own siddur (with Claude)

Copy this to Claude (Claude Code, or claude.ai with GitHub access), and it will
interview you and build your first draft:

```
I want to create my own version of a siddur based on this repository:
https://github.com/RavBogard/shirei-shabbat-siddur

Read CLAUDE.md first. Ask me questions, then create the first draft of my
version and a proposed roadmap to fully customizing it.
```

The interview comes first on purpose. What your community calls God in English, whose
ancestors the Amidah names, what is sung and what is recited — those are your decisions,
not the software's.

## Quick start (humans)

**No toolchain at all:** fork this repo → edit files directly on github.com (start with
`build/typst/content/shabbat/frontmatter.typ` — the title page) → every push runs the
build Action → download your PDF from the workflow run's artifacts.

**Locally (Linux x86-64, or Windows via WSL):**

```bash
git clone https://github.com/RavBogard/shirei-shabbat-siddur
cd shirei-shabbat-siddur
bash build/setup.sh    # unpacks the vendored Typst binary — no downloads, no installs
bash build/check.sh    # integrity checks + a clean compile of every volume
/tmp/typst-bin/typst compile --font-path build/fonts build/typst/shirei-shabbat-FULL.typ my-siddur.pdf
```

The vendored binary is `typst-v0.13.1-x86_64-linux-musl`, so `build/setup.sh` only works
on Linux x86-64 (WSL included). **On macOS** — or any other platform — install Typst
0.13.1 yourself (`brew install typst`, or a release from the Typst repo) and run the
`typst compile` line above directly; the fonts and all content are still vendored, so
nothing else needs downloading.

## What you can customize

Everything, in practice: the title page and community identity; which prayers are in
and in what order (the service order is one file of `#include`s); the English
translations and their theology of God-language; the transliteration scheme; the
teaching footnotes and margin captions; the seasonal insertions; the palette and trim
size. The prayer texts live one-unit-per-block in `build/typst/content/`, the design
system lives in `build/typst/book.typ`, each book's own identity and unit registry lives
in `build/typst/editions/`, and the editorial record lives in `liturgy-map/`. The full
map, helper reference, and a worked example are in
**[FORK-YOUR-OWN.md](FORK-YOUR-OWN.md)**; agents start at **[CLAUDE.md](CLAUDE.md)**.

## A note on Mi Shebeirach

Like many communities, CRC sings the beloved Debbie Friedman / Drorah Setel
**Mi Shebeirach** (1988). That setting is under copyright and is **not included
here** — the repo ships a public-domain-safe placeholder for the healing prayer,
and the build swaps in a private local file where one exists. Your community should
license the Friedman/Setel setting from its rights holders or set its own words in
that unit. Details in [FORK-YOUR-OWN.md](FORK-YOUR-OWN.md) and [LICENSE.md](LICENSE.md).

## License & credits

Original translations, commentary, captions, and design:
**[CC BY-NC-SA 4.0](LICENSE.md)** — share and adapt for your community,
non-commercially, with credit, under the same terms. The Hebrew liturgy itself is
public domain; no license is claimed over it. Fonts (David Libre, Ezra SIL,
Libertinus Serif) are vendored under the SIL Open Font License.

*Shirei Tfilah* by **Rabbi Daniel Bogard, Central Reform Congregation, St. Louis** —
written, typeset, and revised in collaboration with Claude. If these books help your
community sing, that's the point. שבת שלום.

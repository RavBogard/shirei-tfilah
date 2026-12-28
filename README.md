# Shirei Tfilah · שִׁירֵי תְּפִלָּה

**A real congregation's sung prayerbooks — open for you to make your own.**

*Shirei Tfilah*, "songs of prayer," is the prayerbook family of Central Reform
Congregation in St. Louis: complete, singable, fully typeset volumes built from one
codebase. Fully pointed Hebrew, a singable transliteration beside every line, fresh
English translations, teaching footnotes, and a wayfinding margin system that lets a
latecomer find the service from the fore-edge of the closed book.

It is a single [Typst](https://typst.app) project with the entire toolchain vendored
in the repo — no downloads, no installs. Fork it, and it builds your books.

## The books

| Volume | | What it is | Pages |
|---|---|---|---|
| **Shirei Shabbat** | שִׁירֵי שַׁבָּת | Friday night — Kabbalat Shabbat & Ma'ariv, from candle lighting through Adon Olam, with festival, Hanukkah and Omer additions | 84 |
| **Shirei Shabbat · Shabbat Morning** | שִׁירֵי שַׁבָּת | Shabbat morning — Birkot HaShachar, P'sukei D'zimra, Shacharit, and the full Torah service | 149 |
| **Shirei Tshuvah** | שִׁירֵי תְּשׁוּבָה | A machzor for Rosh Hashanah, both days — evening and morning, the Shofar service, Mincha, Havdalah | 182 * |

\* 188 in CRC's own printing, which sets the Torah and Haftarah readings against
licensed translations that are not redistributable. Everything this repository builds
uses the public lane — see [LICENSE.md](LICENSE.md) §5.

All three are 7×10″ and share one template, one palette, and one wayfinding system —
a congregation that learns to read one of them can read all of them. Every volume is
declared in `build/volumes.json`; CI builds all of them on every push, and adding a
fourth is one entry in that file.

Latest builds, always current: **[ravbogard.github.io/shirei-tfilah](https://ravbogard.github.io/shirei-tfilah/)**

## Make your own siddur (with Claude)

Copy this to Claude (Claude Code, or claude.ai with GitHub access), and it will
interview you and build your first draft:

```
I want to create my own version of a siddur based on this repository:
https://github.com/RavBogard/shirei-tfilah

Read CLAUDE.md first. Ask me questions, then create the first draft of my
version and a proposed roadmap to fully customizing it.
```

The interview comes first on purpose. Which volume you start from, what your community
calls God in English, whose ancestors the Amidah names, what is sung and what is
recited — those are your decisions, not the software's.

## Quick start (humans)

**No toolchain at all:** fork this repo → edit files directly on github.com (start with
the title page of the volume you care about — `build/typst/content/shabbat/frontmatter.typ`
for Friday night) → every push runs the build Action → download your PDFs from the
workflow run's artifacts.

**Locally (Linux x86-64, or Windows via WSL):**

```bash
git clone https://github.com/RavBogard/shirei-tfilah
cd shirei-tfilah
bash build/setup.sh    # unpacks the vendored Typst binary — no downloads, no installs
bash build/check.sh    # integrity checks + a clean compile of every volume

# then build whichever book you want:
/tmp/typst-bin/typst compile --font-path build/fonts build/typst/shirei-shabbat-FULL.typ      friday-night.pdf
/tmp/typst-bin/typst compile --font-path build/fonts build/typst/shirei-shabbat-SHACHARIT.typ shabbat-morning.pdf
/tmp/typst-bin/typst compile --font-path build/fonts build/typst/shirei-tshuvah-FULL.typ      rosh-hashanah.pdf
```

The vendored binary is `typst-v0.13.1-x86_64-linux-musl`, so `build/setup.sh` only works
on Linux x86-64 (WSL included). **On macOS** — or any other platform — install Typst
0.13.1 yourself (`brew install typst`, or a release from the Typst repo) and run the
`typst compile` lines above directly; the fonts and all content are still vendored, so
nothing else needs downloading.

## What you can customize

Everything, in practice: the title page and community identity; which prayers are in
and in what order (each volume's service order is one file of `#include`s); the English
translations and their theology of God-language; the transliteration scheme; the
teaching footnotes and margin captions; the seasonal insertions; the palette and trim
size. The prayer texts live one-unit-per-block in `build/typst/content/`, the design
system lives in `build/typst/book.typ`, each book's own identity and unit registry lives
in `build/typst/editions/`, and the editorial record lives in `liturgy-map/`. The full
map, helper reference, and a worked example are in
**[FORK-YOUR-OWN.md](FORK-YOUR-OWN.md)**; agents start at **[CLAUDE.md](CLAUDE.md)**.

Because the volumes share a template and a `content/shared/` directory, a ruling you
make once — six matriarchs in the Amidah, say — is a change you make in every book that
prints that line. The guardrails for keeping them in step are in CLAUDE.md.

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
public domain; no license is claimed over it. The Sh'ma translation is adapted from a
JPS translation and carries its own terms (LICENSE.md §6). Fonts (David Libre, Ezra SIL,
Libertinus Serif) are vendored under the SIL Open Font License.

*Shirei Tfilah* by **Rabbi Daniel Bogard, Central Reform Congregation, St. Louis** —
written, typeset, and revised in collaboration with Claude. If these books help your
community sing, that's the point. שבת שלום.

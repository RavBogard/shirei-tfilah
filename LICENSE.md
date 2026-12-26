# License

The **Shirei Tfilah** books — *Shirei Shabbat* (Friday night), *Shirei Shabbat ·
Shabbat Morning*, and *Shirei Tshuvah* (a machzor for Rosh Hashanah) — by
**Rabbi Daniel Bogard, Central Reform Congregation, St. Louis**. The terms below
apply to all of them.

## 1 · The original work — CC BY-NC-SA 4.0

Except where §§2–6 say otherwise, the original creative content of this repository — the **English translations**, the
**teaching footnotes and commentary**, the **rail captions and front-matter prose**
(including everything in `liturgy-map/`), and the **book design** (the Typst template
`build/typst/book.typ`, the accordion-rail wayfinding system, the ritual-mark system,
and the page architecture) — is licensed under the

**Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International License
(CC BY-NC-SA 4.0)**

You are free to:

- **Share** — copy and redistribute the material in any medium or format;
- **Adapt** — remix, transform, and build upon the material — including making your
  own congregation's siddur from it.

Under the following terms:

- **Attribution** — you must give appropriate credit, provide a link to the license,
  and indicate if changes were made. Suggested credit line:
  *"Adapted from the Shirei Tfilah books by Rabbi Daniel Bogard, Central Reform
  Congregation, St. Louis — github.com/RavBogard/shirei-tfilah."*
  (Or name the volume you adapted: *Shirei Shabbat*, *Shirei Shabbat · Shabbat
  Morning*, or *Shirei Tshuvah*.)
- **NonCommercial** — you may not use the material for commercial purposes.
  (Printing copies for your own community's worship, including at-cost print runs,
  is exactly the intended use. Selling the book commercially is not.)
- **ShareAlike** — if you remix or build upon the material, you must distribute your
  contributions under the same license.
- **No additional restrictions** — you may not apply legal terms or technological
  measures that legally restrict others from doing anything the license permits.

Deed: <https://creativecommons.org/licenses/by-nc-sa/4.0/>
Full legal code: <https://creativecommons.org/licenses/by-nc-sa/4.0/legalcode>

## 2 · The Hebrew liturgy — public domain, no license claimed

The Hebrew and Aramaic liturgical texts set in these books — the psalms, blessings,
Sh'ma, Amidah, Kaddish, the Torah and Haftarah readings, Un'taneh Tokef, the Shofar
service, and the rest of the traditional Shabbat and Rosh Hashanah liturgy — are
**public domain**. They belong to the Jewish people and to everyone; **no copyright
or license of any kind is claimed over them here**, and nothing in this repository
restricts your use of them in any way.

## 3 · Fonts — SIL Open Font License

The fonts vendored in `build/fonts/` are redistributed under the
**SIL Open Font License 1.1** (<https://openfontlicense.org>), each under its own
copyright — they are *not* covered by the CC license above:

- **David Libre** (Regular, Medium, Bold) — © The David Libre Project Authors
- **Ezra SIL** (`SILEOT.ttf`) — © SIL International
- **Libertinus Serif** (Regular, Italic, Semibold, SemiboldItalic, Bold, BoldItalic)
  — © The Libertinus Project Authors

The OFL permits bundling, redistribution, and use in documents such as this one.

## 4 · The Mi Shebeirach setting — NOT included

At Central Reform Congregation, the prayer for healing is sung to the beloved
**Debbie Friedman / Drorah Setel "Mi Shebeirach" (1988)**, which is **under copyright
and is not included in this repository**. The committed file
`build/typst/content/shared/mi-shebeirach-placeholder.typ` holds a public-domain-safe
rendering of the classical healing formula in its place. Each community adapting
these books must either **license the Friedman/Setel setting from its rights holders**
or **substitute its own healing prayer** in that unit. See `FORK-YOUR-OWN.md`
("The Mi Shebeirach placeholder") for the mechanics.

## 5 · The machzor's reading translations — NOT included

*Shirei Tshuvah* sets its Torah and Haftarah readings against English translations
that are **licensed to CRC and not redistributable**. Those live in the gitignored
`build/typst/content/rosh-hashanah/reading-translations-local.typ`; the committed
`reading-translations-public.typ` beside it carries the public lane, and a gitignored
`reading-translations.typ` selector chooses between them at build time — the same
mechanism as the Mi Shebeirach placeholder. Because the licensed file is gitignored and
never committed, it is simply absent on a CI runner and `build/select-reading-translations.sh`
falls back to the public file — so **every PDF this repository publishes is built from
the public lane.** A community adapting the machzor supplies its own translations of the
readings, or licenses ones it may use.

## 6 · The Sh'ma translation — CC BY-NC, credited to JPS

The English of the Sh'ma passages is adapted from *The JPS Tanakh: Gender-Sensitive
Edition* (Jewish Publication Society, 2023), via Sefaria, under **CC BY-NC**. It is an
exception to §1: the CC BY-NC-SA grant there does not cover it. If you reuse it, keep the
JPS credit printed in each book's colophon and use it non-commercially, or set your own
translation in its place.

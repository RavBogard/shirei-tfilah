#import "../shared/shma-blessings-shacharit.typ": morning-shma-blessings

// Movement III · Sh'ma & Its Blessings — the text now lives in
// content/shared/shma-blessings-shacharit.typ (MEMO-1 W3, 2026-07-26: a promotion
// wave, MM-1). This file selects only what is this volume's own: the Shabbat Yotzer
// track (Hakol yoducha → El Adon → La'El asher shavat), Shacharit's non-gold seal
// grammar (SH-40/SH-31 — gold only on the Sh'ma Exodus close and Ga'al Yisra'el),
// Emet v'Yatziv as its own rail unit, and this volume's AR-3 ids. Every argument is
// chosen to reproduce the shipped output exactly.
#morning-shma-blessings(
  sec: "Sh’ma & Its Blessings",
  id-stem: "shabbat-shacharit",
  declare-pairs: "shabbat",   // the pairs were read passage by passage against this volume
  yotzer: "shabbat",
  gold-seals: false,
  emet-unit: true,
  vahavta-name: "V’ahavta & Tzitzit",
  vahavta-slug: "vahavta-tzitzit",
  shma-jps: true,
  imahot: true, emet-no-dash: true,
  shma-hide-markers: true, shma-second-par-note: false,
)

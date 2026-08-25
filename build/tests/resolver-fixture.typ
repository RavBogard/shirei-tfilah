// resolver-fixture.typ — the R-0803-402 property test. Compile it; it asserts.
//
// THE PROPERTY: two sections in DIFFERENT services of the same volume may carry the
// SAME display name, and a `sec:` reference from a content file reaches the section of
// ITS OWN service. This file is the stand-in volume that exercises it — synthesized
// because no shipped manifest can yet express the case: the machzor's five services
// avoid the collision by SPELLING it away ("Ma'ariv · Sh'ma & Its Blessings"), which is
// exactly the prefix R-0803-402 removes ("fix the rail problem. Get rid of the words.").
//
// It is a fixture, not a volume: no `book()` show rule, no page geometry, no fonts of
// consequence. unit-lookup and service-of are pure functions of an edition dict, so the
// property can be proven on a four-section edition instead of a 263-page one.
//
// BOTH DIRECTIONS, per the acceptance of HANDOFF-WAVE-A2-TOOLS:
//   · WITH a service in hand (`svc:`), each of the two same-named sections resolves to
//     ITSELF — the ruled property.
//   · WITHOUT one (`svc: none`), the resolver still does exactly what it did before this
//     ruling: it takes the FIRST section of that name in reading order, so the second
//     service's Bar'chu misroutes into the first service's section. That is not a bug
//     left in place; it is the pre-fix algorithm, preserved deliberately so that every
//     single-service volume stays byte-identical — and asserted here so the difference
//     between the two is a measured fact rather than a claim. (The same expectations
//     were run against HEAD's pre-fix book.typ and produced identical output, which is
//     what makes `svc: none` a faithful stand-in for the pre-fix code.)
#import "../typst/book.typ": unit-lookup, service-of, service-map

// Two services, each with a "Sh'ma & Its Blessings" and a "Concluding" — the exact
// collision Cowork's rename table traced as HIGH-1/HIGH-2, with the unit names that
// trace names (Bar'chu, The Sh'ma, Aleinu) repeated across both.
#let ED = (
  units: (
    (name: "Sh'ma & Its Blessings", units: ("Bar'chu", "The Sh'ma")),
    (name: "Concluding",            units: ("Aleinu", "Adon Olam")),
    (name: "Sh'ma & Its Blessings", units: ("Bar'chu", "The Sh'ma")),
    (name: "Concluding",            units: ("Aleinu", "Birkat Kohanim")),
    (name: "Unclaimed",             units: ("Kiddush",)),
  ),
  aliases: ("we open our lips": "The Sh'ma"),
  services: (
    (name: "Ma'ariv",   sections: ("Sh'ma & Its Blessings", "Concluding")),
    (name: "Shacharit", sections: ("Sh'ma & Its Blessings", "Concluding")),
  ),
)

// ---- service-map: positional, so the k-th duplicate goes to the k-th claimant ----
#let SM = service-map(ED)
#assert.eq(SM, (0, 0, 1, 1, none),
  message: "service-map must pair each same-named section with its OWN service by "
    + "position (and leave a section no service claims as none); got " + repr(SM))
// The pre-fix service-of answered by NAME — first service listing the name wins — so it
// returned 0 for section 2 as well, mislabelling the whole second service's rail.
#assert.eq(service-of(ED, 2), 1,
  message: "section 2 belongs to service 1; a name lookup would say 0")

// ---- the ruled property: same display name, each resolving to its own section ----
#let sh = "Sh'ma & Its Blessings"
#assert.eq(unit-lookup(ED, "Bar'chu", sec: sh, svc: 0).sec, 0, message: "Ma'ariv Bar'chu")
#assert.eq(unit-lookup(ED, "Bar'chu", sec: sh, svc: 1).sec, 2, message: "Shacharit Bar'chu")
#assert.eq(unit-lookup(ED, "Aleinu", sec: "Concluding", svc: 0).sec, 1, message: "Ma'ariv Aleinu")
#assert.eq(unit-lookup(ED, "Aleinu", sec: "Concluding", svc: 1).sec, 3, message: "Shacharit Aleinu")
// an alias resolves inside its own service too (the stem is rewritten, then scoped)
#assert.eq(unit-lookup(ED, "We open our lips", sec: sh, svc: 1).sec, 2,
  message: "an ALIASES stem must resolve within the caller's service")

// ---- Pass 0b: a sec: that names nothing still cannot leave the service ----
// The weak case — no section of that name — used to fall straight into the volume-wide
// passes, where the first match in reading order wins and the service is a coin flip.
#assert.eq(unit-lookup(ED, "Bar'chu", sec: "No Such Section", svc: 1).sec, 2,
  message: "with a service in hand, even an unmatched sec: must stay in-service")
#assert.eq(unit-lookup(ED, "Bar'chu", svc: 1).sec, 2,
  message: "no sec: at all must still resolve within the caller's service")
// ...and a unit that exists ONLY outside the caller's service still resolves, because the
// global passes remain as the last resort they always were (Adon Olam is Ma'ariv-only).
#assert.eq(unit-lookup(ED, "Adon Olam", svc: 1).sec, 1,
  message: "a unit absent from this service must still resolve globally")

// ---- the other direction: unscoped is the pre-fix algorithm, unchanged ----
#assert.eq(unit-lookup(ED, "Bar'chu", sec: sh).sec, 0,
  message: "unscoped lookup must keep pre-fix behaviour: first section of that name")
#assert.eq(unit-lookup(ED, "Aleinu", sec: "Concluding").sec, 1,
  message: "unscoped lookup must keep pre-fix behaviour")
// A single-service (no `services` layer) edition gets svc: none from every caller, which
// is why both shipped single-service volumes are byte-identical under this ruling.
#assert.eq(service-map((units: ED.units, aliases: (:))), none,
  message: "no services layer must yield no service map")

#set text(size: 9pt)
resolver-fixture: R-0803-402 property holds. \
service-map = #repr(SM) \
scoped: Bar'chu\@svc0 -> sec #unit-lookup(ED, "Bar'chu", sec: sh, svc: 0).sec ·
Bar'chu\@svc1 -> sec #unit-lookup(ED, "Bar'chu", sec: sh, svc: 1).sec \
unscoped (pre-fix behaviour): Bar'chu -> sec #unit-lookup(ED, "Bar'chu", sec: sh).sec (misroutes to the first service)

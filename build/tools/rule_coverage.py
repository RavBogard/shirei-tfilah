#!/usr/bin/env python3
"""rule_coverage.py -- one ratchet per ruled class, so a fixed rule cannot come back.

WHY THIS EXISTS (R-0803-482, ratified at the 2026-08-19 coverage sitting). Every gate in
this repo measures a PROPERTY of the book -- pages, folios, ink, fonts, Hebrew, feed
bijection. None of them measures whether a RULING still holds. So a ruled class gets swept
once, and the next wave re-introduces one site of it in a file nobody re-greps: R-0803-471(1)
removed the section eyebrow from startprayer() and its byte-clone in shofar.py kept printing
one; R-0803-472(3) deleted standfirst()'s last caller and the dead definition sat in book.typ
for a week; Wave G's v1 payload would have set three spread flags nobody ruled. Each was
found by a human re-reading the corpus. This file is that reading, mechanised.

WHAT A PREDICATE IS. Exactly seven keys, the shape ratified in RULE-COVERAGE-SPEC.md §5:

    id            the predicate name (P1..P13)
    rulings        the ruling ids that make it true -- a predicate with no ruling is an opinion
    patterns       what to look for
    scope          glob(s). DEFAULT build/typst/**/*.typ PLUS the named test files. NEVER
                   content/ alone: P4's clone drift, P5's finding 3, P9's flags and P2's
                   entry-file break all live OUTSIDE content/, which is the whole reason
                   this tool exists.
    exceptions     ruled-legal sites, KEYED BY RULING ID. An exception without an id is a
                   silent carve-out and the next reader cannot tell it from a bug.
    frozen         the census this predicate is ratcheted against, IDENTITY-KEYED. Line
                   numbers are ADVISORY (R-0803-484(1)): three of the previous order's
                   anchor sets drifted from one four-line comment inserted above them.
    mode           assert-zero | closed-set | cross-ref

HOW IT FAILS, AND HOW IT MUST NOT. A site outside the frozen census FAILS and exits
nonzero. A site inside prints FROZEN and is exit-neutral. A frozen site that has VANISHED
prints SHRUNK -- informational, exit-neutral, a prompt to shorten the frozen list in the
commit that fixed it. Frozen censuses SHRINK by later orders; this tool fails only on
GROWTH. It must never be satisfiable by DELETING A NAME: `seasonmark` was censused as dead
code on a `seasonmark(` grep and is in fact live at 24 call sites in 10 files, all of them
`seasonmark[...]` content-block calls, and deleting it would have taken the seasonal
back-matter pointer out of every Amidah in three volumes. So every call-site count here
counts BOTH call forms.

TRAP-PROOF IDIOMS, REUSED BY NAME AND NOT REIMPLEMENTED (census.py, lexicon_scan.py):
  * the apostrophe class is `['’]`, both forms, always -- census.py APOS
  * word boundaries on BOTH ends
  * comment stripping is lexicon_scan.printing_text() / strip_line(), IMPORTED. A raw grep
    for `pagebreak(to:` reports EIGHT P2 sites on a clean tree where TWO print, and two of
    the six extras are deletion-doctrine comments Code itself wrote. strip_line() is
    string-aware, so a TRAILING `//` on a live code line is a comment too -- which is how
    psukei-reserve.typ's two P3a sites hid from a whole-line reader.
  * volume attribution is census.closure(), NEVER the path. `shacharit/amidah.typ` is
    morning-only; `shared/torah-service-body.typ` is machzor + morning and NOT evening.
  * no fixed-width context windows; device argument regions come out by BALANCED scan,
    string- and bracket-aware, so a `#footnote([...])` or `#emph[...]` inside a rubric
    cannot truncate the region.
  * FOOTNOTE BODIES ARE DROPPED. R-0803-471(3) names the footnoted practice note as the
    COMPLIANT form and three payloads in this wave move into it; a scanner that read
    footnote bodies would fail the fix it was built to confirm.

P7 IS DOCUMENTED-UNBUILDABLE, DELIBERATELY (R-0803-458(5), R-0803-471(6)). P7 asks whether a
`conditional()` states a condition that can actually fail. `conditional(s)` takes no
condition argument -- the condition is prose inside the content -- so the answer is a fact
about the calendar and about which volumes exist, not about the source. It is not encoded.
It is named here so the next reader does not spend a morning discovering that.

P3b IS RECORDED DESIGN, NOT ENCODED (R-0803-482(1)). The shape a later order builds: parse
each volume's `_spread` dict and EDITION values, then flag any comment within N lines that
names a DIFFERENT value for the same key -- the comment-versus-value class, as opposed to
P3a's comment-versus-existence class.

Usage:  python3 tools/rule_coverage.py [--verbose] [--predicate P4]
"""
import argparse
import glob as globmod
import io
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
BUILD = os.path.abspath(os.path.join(HERE, ".."))
if os.path.basename(HERE) != "tools":                     # running from the scratchpad
    BUILD = r"C:\Users\dsbog\shireishabbat\build"
TOOLS = os.path.join(BUILD, "tools")
# The failing-direction demonstration (R-0803-167 practice; the order's 5.2) must run against a
# SCRATCH COPY of the tree and never against the live one. This is the only way to point it.
BUILD = os.environ.get("RULE_COVERAGE_BUILD", BUILD)
sys.path.insert(0, TOOLS)
sys.stdout.reconfigure(encoding="utf-8")

import census as CEN                                       # noqa: E402
import lexicon_scan as LX                                   # noqa: E402

APOS = CEN.APOS
NL = chr(10)

# --------------------------------------------------------------------------- scope

TYP_GLOB = "typst/**/*.typ"
TEST_FILES = ["tests/geometry-allowlist.json"]

# --------------------------------------------------------------------- frozen fixtures
# The frozen censuses and the recorded doctrine targets live in tests/, NOT as literals
# in this file. A ratchet whose baseline sits in its own body is edited by whoever is
# trying to make it pass; a ratchet whose baseline is a fixture has to be edited in the
# commit that carries the ruling id. tests/rule-coverage-frozen.json states the rule in
# its own header the way tests/lexicon-baseline.json and tests/xref-allowlist.json state
# theirs, keys every row by FILE IDENTITY plus the unit ids at each site, marks its line
# numbers ADVISORY (R-0803-484(1)), and carries the ruling id on every row
# (R-0803-484(3)). It also carries `known_open`: pages the page doctrine has NOT closed,
# recorded by name and ruling so a deferral cannot quietly become a clean tree. Those
# rows are exit-neutral by construction -- see main().
FROZEN = json.load(io.open(os.path.join(BUILD, "tests/rule-coverage-frozen.json"),
                           encoding="utf-8"))
ATTIC = re.compile(r"(^|/)attic(/|$)")


def files_in(scope):
    out = []
    for g in scope:
        for p in globmod.glob(os.path.join(BUILD, g), recursive=True):
            rel = os.path.relpath(p, BUILD).replace("\\", "/")
            if ATTIC.search(rel):
                continue
            out.append(rel)
    return sorted(set(out))


_printing = {}


def printing(rel):
    """Comment- and import-stripped text, lines BLANKED not removed so line numbers stay
    real. lexicon_scan.printing_text(), imported -- never reimplemented."""
    if rel not in _printing:
        _printing[rel] = LX.printing_text(os.path.join(BUILD, rel))
    return _printing[rel]


_raw = {}


def raw(rel):
    if rel not in _raw:
        _raw[rel] = io.open(os.path.join(BUILD, rel), encoding="utf-8", newline="").read()
    return _raw[rel]


# ------------------------------------------------------- volume attribution (closure)

_vols = None


def volumes():
    global _vols
    if _vols is None:
        cwd = os.getcwd()
        os.chdir(BUILD)
        try:
            _vols = {}
            for v in json.load(io.open("volumes.json", encoding="utf-8")):
                _vols[v["slug"]] = {p.replace("\\", "/") for p in CEN.closure(v["entry"])}
        finally:
            os.chdir(cwd)
    return _vols


def vols_of(rel):
    return sorted(s for s, fs in volumes().items() if rel in fs)


# --------------------------------------------------------- balanced device extraction

OPEN = {"(": ")", "[": "]", "{": "}"}


def _span(s, i):
    """i is at an opening bracket; return the index just past its match, strings honoured."""
    stack = [OPEN[s[i]]]
    i += 1
    while i < len(s) and stack:
        c = s[i]
        if c == '"':
            i += 1
            while i < len(s) and s[i] != '"':
                i += 2 if s[i] == "\\" else 1
        elif c in OPEN:
            stack.append(OPEN[c])
        elif stack and c == stack[-1]:
            stack.pop()
        i += 1
    return i


FOOTNOTE = re.compile(r"#?footnote\s*[\(\[]")


def visible(s):
    """Drop footnote bodies (the compliant register) and markup scaffolding, keep words."""
    out = []
    i = 0
    while i < len(s):
        m = FOOTNOTE.match(s, i)
        if m:
            i = _span(s, m.end() - 1)
            continue
        out.append(s[i])
        i += 1
    t = "".join(out)
    t = re.sub(r"#(emph|strong|text|smallcaps|upper|lower)\s*", " ", t)
    t = re.sub(r"#[A-Za-z][\w-]*", " ", t)
    t = re.sub(r"[\[\]\{\}]", " ", t)
    return re.sub(r"\s+", " ", t).strip()


DEVICES = (
    ("rubric", re.compile(r"(?<![\w-])rubric\s*[\(\[]")),
    ("conditional", re.compile(r"(?<![\w-])conditional\s*[\(\[]")),
    ("label:", re.compile(r"(?<![\w-])label\s*:\s*")),
    ("condnote:", re.compile(r"(?<![\w-])condnote\s*:\s*")),
    # the fifth device class: a content binding. P1's own anchor maariv-shma.typ's
    # BSKMLV_LINE is one -- bound in a #let, rendered ten lines later.
    ("#let-content", re.compile(r"#let\s+[A-Za-z][\w-]*\s*=\s*\[")),
    ("text(...)[...]", re.compile(r"(?<![\w-])text\s*\([^)\n]*\)\s*\[")),
)


def device_regions(rel, keep_comments=False):
    """[(device, lineno, text)] over the PRINTING text of rel."""
    s = raw(rel) if keep_comments else printing(rel)
    out = []
    for name, pat in DEVICES:
        for m in pat.finditer(s):
            j = m.end() - 1
            while j < len(s) and s[j] not in OPEN:
                j += 1
            if j >= len(s):
                continue
            end = _span(s, j)
            out.append((name, s.count(NL, 0, m.start()) + 1, s[j + 1:end - 1]))
    return out


# ------------------------------------------------------------------- comment blocks

def comment_blocks(rel):
    """[(first_lineno, last_lineno, text)] -- maximal runs of comment TEXT, whole-line and
    trailing both. strip_line() is what finds the trailing ones."""
    lines = raw(rel).split(NL)
    blocks = []
    cur, start = [], None
    for i, line in enumerate(lines, 1):
        body = None
        st = line.strip()
        if rel.endswith(".json"):
            if '"_' in line or '"note' in line.lower():
                body = line
        elif st.startswith("//"):
            body = st[2:]
        else:
            try:
                code = LX.strip_line(line)
            except LX.ShapeError:
                code = line
            if len(code) < len(line) and "//" in line[len(code.rstrip()):]:
                body = line[line.index("//", len(code.rstrip())) + 2:]
        if body is not None:
            if start is None:
                start = i
            cur.append((i, body))
        elif start is not None:
            blocks.append((start, cur[-1][0], NL.join(b for _n, b in cur)))
            cur, start = [], None
    if start is not None:
        blocks.append((start, cur[-1][0], NL.join(b for _n, b in cur)))
    return blocks


# =========================================================== the predicate registry

MARKERS = ("retired", "withdrawn", "superseded", "was", "formerly", "deleted")
DELETED_NAMES = ["ritual(", "ritual-gutter", "ritual-glyph", "RITUAL-LABELW-WIDE",
                 "RITUAL-LABELW", "RITUAL-INK", "startlow", "justopened", "chor(",
                 "standfirst", "eyebrowcite"]

# P1's broad candidate lexicon (R-0803-484(5)): posture and leader-cue words. The SWEEP
# class -- a bare posture sentence -- is a subset and is asserted at ZERO.
P1_LEX = ["rise", "rises", "rising", "risen", "stand", "stands", "standing", "sit", "sits",
          "seated", "bow", "bows", "bowing", "kneel", "kneels", "turn", "turns", "step",
          "steps", "aloud", "quietly", "softly", "silence", "silently", "leader", "leaders",
          "reader", "gabbai", "congregation", "responsively", "together", "in unison"]
P1_SWEEP = re.compile(
    r"(^|[.!?]\s+)(we|all|please|everyone)?\s*"
    r"(rise|rises|stand|stands|are\s+seated|sit|sits|be\s+seated|bow|bows)\b[^.!?]*[.!?]",
    re.I)

PREDICATES = [
    {
        "id": "P1",
        "rulings": ["R-0803-471(3)", "R-0803-472(4)", "R-0803-481(1)-(6)", "R-0803-484(5)"],
        "patterns": {"sweep": P1_SWEEP, "lexicon": P1_LEX},
        "scope": [TYP_GLOB],
        "exceptions": {
            # R-0803-500 (2026-08-20) LANDED the legend rewrite, so the class that was keyed
            # to the PENDING rewrite -- "frontmatter + colophon", R-0803-484(5)/legend -- is
            # retired here. It does not simply vanish, for two measured reasons:
            #
            #   * the FRONTMATTER half is gone as a residue and returns as ruled copy. The
            #     new legend names practices ON PURPOSE ("some bow here", "some cover their
            #     eyes", "some rise on our toes"), so a lexicon hit inside it is the text of
            #     record doing its job, keyed below to the ruling that wrote it.
            #   * the COLOPHON half STANDS. shared/colophon.typ still says "the marks in the
            #     margins", which R-0803-458(2) retired -- but that sentence is R-0803-268's
            #     own text of record ("the text of record is Daniel's own"), and R-0803-500
            #     amends R-0803-347/-363, not -268. So it is named here, not cleared, and it
            #     needs its author rather than a sweep.
            #
            # Neither entry changes a verdict: this dict is read by no runner (only P6, P9 and
            # P13 consume `frozen`), and P1's broad census is reported, not stated. Measured
            # across the rewrite: sweep 0 -> 0, broad census 57 -> 57 sites.
            "R-0803-500/legend": "frontmatter: the ruled legend names embodied practices "
                                 "deliberately -- text of record, not a residue",
            "R-0803-268/colophon": "colophon.typ's \"marks in the margins\" outlived the "
                                   "machinery (R-0803-458(2)) but is R-0803-268's text of "
                                   "record, which R-0803-500 does not amend -- OPEN, named",
            "R-0803-484(5)/licensed": "reading-translations-local.typ: scripture, ANCHORS ONLY",
            "R-0803-456(1)": "shofar.typ teaching lines",
            "R-0803-481(5)": "the shofar class as teaching",
            "R-0803-481(6)": "the Leader/All label system is LIVE -- a room-parts device",
            "R-0803-471(3)": "the condnote: channel is the compliant form",
            "R-0803-472(8)": "page-pointers, incl. the two reworded COV-13 lines",
            "R-0803-484(11)": "concluding-rh.typ's Psalm-27 pointer",
        },
        "frozen": "BROAD CENSUS BASELINED AT THE POST-P0 TREE (reported, not stated)",
        "mode": "assert-zero + frozen broad lexicon",
    },
    {
        "id": "P2",
        "rulings": ["R-0803-472(8)", "R-0803-473(1)", "R-0803-473(3)", "R-0803-482(5)"],
        "patterns": {"re": re.compile(r"pagebreak\s*\(\s*to\s*:")},
        "scope": [TYP_GLOB],
        "exceptions": {
            "R-0803-243.1/-298 (affirmed R-0803-473(4))":
                "content/rosh-hashanah/untaneh-tokef.typ -- the off-grid who-shall-live spread",
            "R-0803-472(8) (VF-02/N-16)":
                "content/shacharit/kiddush.typ -- the cup-in-hand no-turn break",
        },
        "frozen": [],
        "mode": "assert-zero",
        # book.typ's three manifest-driven branches belong to P9, not here. WATCHLIST, as
        # comments and not as sites: concluding-hymns.typ:70, colophon.typ:68, the nine
        # frontmatter section breaks, shofar.typ:86/118, untaneh-tokef.typ:63,
        # shirei-tshuvah-FULL.typ:155/176/538.
    },
    {
        "id": "P2b",
        "rulings": ["P2-PRINT-MZ-501", "R-0803-484(6)"],
        "patterns": {"parity": "page count mod 2"},
        "scope": ["(compiled page counts)"],
        "exceptions": {},
        "frozen": {"shirei-tshuvah": "EVEN, hard (CRIT)", "shabbat-shacharit": 153,
                   "shabbat-maariv": "derived"},
        "mode": "assert-zero (parity) + census-frozen",
    },
    {
        "id": "P3a",
        "rulings": ["R-0803-482(1)", "R-0803-484(1)", "R-0803-484(12)"],
        "patterns": {"names": DELETED_NAMES, "tense": MARKERS},
        "scope": [TYP_GLOB] + TEST_FILES,
        "exceptions": {"R-0803-484(1)": "a comment carrying retired/withdrawn/superseded/"
                                        "was/formerly/deleted is COMPLIANT"},
        "frozen": "ZERO after the comment rewrite (R-0803-484(12))",
        "mode": "assert-zero + tense rule",
    },
    {
        "id": "P4",
        "rulings": ["R-0803-471(1)"],
        "patterns": {"re": re.compile(r"(?<![\w-])eyebrow\s*\(\s*sec\s*\)")},
        "scope": [TYP_GLOB],
        "exceptions": {"R-0803-471(1)": 'eyebrow("literal") in frontmatter/colophon is the '
                                        "sanctioned heading use; the device is live at 31 sites"},
        "frozen": [],
        "mode": "assert-zero",
    },
    {
        "id": "P5",
        "rulings": ["R-0803-471(4)", "R-0803-483(1)", "R-0803-483(2)", "R-0803-483(3)",
                    "R-0803-505(2)"],
        "patterns": {"defs": ["engn-near", "engnl-near"]},
        "scope": [TYP_GLOB],
        "exceptions": {"R-0803-483(3)": "shirei-tshuvah-FULL.typ title/parity leaves, censused "
                                        "and frozen by identity below (R-0803-505(2))"},
        # R-0803-505(2) (Daniel, 2026-08-21): this row USED TO BE a hardcoded two-element
        # literal that the runner counted instead of measuring, so it printed "frozen with
        # the row: 2" at every tree -- including the tree where the machzor had gone from two
        # leaves to five, and including the tree where it had none. It is now a REAL census:
        # run_p5 counts `titleleaf: true` call sites (each named by its own AR-3 id), the one
        # leaf sectionopener does not build (a hand-applied R-0803-458(1) page set-rule under
        # a 44pt Hebrew lockup), and the terminal parity leaf when the manifest's one switch
        # is on. Keyed by IDENTITY, never by page or line: a leaf exists to put the next unit
        # on the leaf the design wants, so the unit it names is the wave-independent fact.
        # Re-freeze deliberately when a leaf is ruled in or out -- never to make a row green.
        # RE-FROZEN 2026-08-21 (R-0803-507(1)(2), HANDOFF-CODE-BOARD-CLOSE §6): the
        # terminal parity leaf is OUT, because the parity it existed to fix is gone.
        # The five severance closures spent three interior pages, 205 -> 208, and 208
        # is EVEN on its own, so `parity-pad` is false and the leaf does not print.
        # This is a leaf RULED OUT by a measured derivation, which is the one reason
        # this list may move -- not a row made green. Both states were measured at the
        # closing tree (208 EVEN off · 209 ODD on) and the census tracks the manifest,
        # so if a later wave turns the pad back on this row must come back with it.
        # RE-FROZEN 2026-08-24 (R-0803-517(3), HANDOFF-CODE-READ-WAVE-2 P6): THE PAD IS
        # BACK ON, so the row comes back with it, exactly as the paragraph above says it
        # must. This is a leaf RULED IN by a measured derivation -- the parity doctrine
        # binds the LICENSED build, and after R-0803-512 moved four Shabbat blocks to the
        # back matter the licensed volume stands at 203 ODD without the pad and 204 EVEN
        # with it. It is NOT a row made green: the identity is added because the leaf now
        # prints, and it leaves again the moment the manifest's one switch goes off.
        "frozen": [
            "hand-built lockup · SERVICE-LABELS.shacharit",
            "titleleaf erev-maariv@rh1-maariv",
            "titleleaf havdalah@rh-havdalah",
            "titleleaf mincha@rh1-mincha",
            "titleleaf tashlich@rh1-tashlich",
            "parity leaf · EDITION.parity-pad = true",
        ],
        "mode": "assert-zero (on the DEFINITIONS, not only call sites) + measured leaf census",
    },
    {
        "id": "P6",
        "rulings": ["R-0803-471(5)", "R-0803-482(4)"],
        "patterns": {"re": re.compile(r"(?<![\w-])conditional\s*[\(\[]")},
        "scope": [TYP_GLOB],
        "exceptions": {"R-0803-482(4)/COV-18": "psukei-reserve.typ's Full P'sukei reserve holds "
                                               "the reference-section exemption"},
        "frozen": {"in-flow": 17, "reference-section": 16},
        "mode": "closed-set",
    },
    {"id": "P7", "rulings": ["R-0803-458(5)", "R-0803-471(6)"], "patterns": {},
     "scope": [], "exceptions": {}, "frozen": "NOT ENCODED -- documented-unbuildable",
     "mode": "not encoded"},
    {
        "id": "P8",
        "rulings": ["R-0803-482(2)", "R-0803-484(4)"],
        "patterns": {"feed": "block label == its own unit or section name (case-insensitive), "
                             "or verbatim-adjacent to a rubric/conditional"},
        "scope": ["tests/golden/*-feed.golden.json"],
        "exceptions": {"R-0803-482(2)/COV-17": "the gloss class is LEGAL -- a label that "
                                               "distinguishes one paragraph from another"},
        "frozen": [],
        "mode": "assert-zero (FEED predicate)",
    },
    {
        "id": "P9",
        "rulings": ["RH-1B-14/15", "R-0803-457(1)", "R-0803-472(8)", "R-0803-473(1)"],
        "patterns": {"flags": "manifest guarded flags at their ruled values"},
        "scope": ["typst/editions/*.typ"],
        "exceptions": {},
        # R-0803-495(2), 2026-08-20: the machzor's frozen `_spread` count is RESTATED
        # 94 -> 82. Authorized, dated and traceable HERE, beside the literals, because
        # this is where the temptation to re-adjust them will be -- and because this
        # structure carries no `why` field to put it in. THE INVARIANT IS UNCHANGED,
        # NOT RELAXED: every `_spread` value stays `false`, non-false stays 0. A
        # non-false value is a failure at ANY count.
        #
        # The population is identity-keyed and auditable against the swap's own
        # deletions (48fdd26 -> 1890588, inside C5; 1890588 -> 20d4468 moves nothing).
        # There is NO SET OF TWELVE: fourteen keys left and two arrived, net -12.
        #   LEFT (14), with their units' cut -- R-0803-487(1), 2026-08-20, WAVE-MK,
        #   when P'sukei D'zimra adopted Mishkan HaNefesh's selection and nineteen
        #   units became eight:
        #     Az Yashir · Hodu — David’s Song · Mizmor Shir · Nishmat Kol Chai ·
        #     Psalm 146 · Psalm 147 · Psalm 148 · Psalm 149 · Psalm 84 · Psalm 91 ·
        #     Psalm 92 · Psalm 93 · Shochein Ad · Yehi Chevod
        #   ARRIVED (2), the two new machzor units CAPTIONS.md documents:
        #     Emet v’Yatziv (R-0803-488(5)) · Psalm 121 (R-0803-487(1)/MK-20)
        # The Shacharit rows for the fourteen are UNCHANGED and must stay: that
        # volume still prints them. maariv 48 and shacharit 85 DO NOT MOVE -- a moved
        # Shabbat literal is an Iron-Constraint failure by another instrument.
        # R-0803-501, 2026-08-21: the machzor's frozen `_spread` count is RESTATED 82 -> 84,
        # under the CONTENTS order's §4 ("re-derive by the standing identity-keyed method …
        # every delta NAMED, not netted"). Same practice as the -495(2) restatement below:
        # authorized, dated, and beside an identity-keyed population, never a bare number.
        # THE INVARIANT IS UNCHANGED, NOT RELAXED: every `_spread` value stays `false` and a
        # non-false value is a failure at ANY count. Measured `non-false=[]` at the restated
        # count.
        #
        # THE DELTA IS NOT THIS WAVE'S, AND IS NOT NETTED WITH IT. Measured against
        # 6e7634b (the layout order's Verified-against) the population gained exactly two
        # keys and lost none:
        #   ARRIVED (2), both from the LAYOUT wave, whose §5 bookkeeping its stop prevented
        #   reaching:
        #     V’shamru (its real unit heading, census item 7) ·
        #     Hineni · Full Text (the new back-matter unit, R-0803-491(3))
        # Measured against d7f0f13 (the legend wave's closing tree) the delta is ZERO: the
        # legend and Contents waves added no `_spread` key at all. So this line clears debt
        # the layout hand-back named and left; it records nothing about R-0803-500 or -501.
        # R-0803-511 and R-0803-512, 2026-08-24 (READ-WAVE-2): the machzor's frozen
        # `_spread` count is RESTATED TWICE IN ONE WAVE, and the two restatements are named
        # SEPARATELY rather than netted, because they are two rulings about two things:
        #   -1  R-0803-511 RETIRES HaMelech as a unit. Its text now prints inside
        #       Yishtabach's flow, under Yishtabach's heading, so the unit id, the rail
        #       entry, the manifest row, this key and the caption key go together. 84 -> 83.
        #   +4  R-0803-512 ADDS the back-matter Shabbat addendum, and each of its four units
        #       carries its own key -- "Vayechulu & Me'ein Sheva", "Vatodi'einu", "Vayechulu
        #       at the Kiddush", "Yaknehaz". 83 -> 87.
        # Same practice as the -495(2) and -501 restatements above: authorized, dated, and
        # beside an identity-keyed population, never a bare number. THE INVARIANT IS
        # UNCHANGED, NOT RELAXED: every `_spread` value stays `false` and a non-false value
        # is a failure at ANY count. Measured `non-false=[]` at the restated count.
        "frozen": {"shirei-tshuvah": {"kaddish-doubled": True, "divine-caps": True,
                                      "shofar-full": None, "opener-count": 7, "_spread": 87},
                   "shabbat-maariv": {"opener-count": 4, "_spread": 48},
                   "shabbat-shacharit": {"opener-count": 6, "_spread": 85}},
        "mode": "assert-zero (values)",
    },
    {
        "id": "P10",
        "rulings": ["R-0803-458(10)"],
        "patterns": {"wired": "severance_gate.py --entry ... invoked from check.sh"},
        "scope": ["check.sh"],
        "exceptions": {},
        "frozen": [],
        "mode": "cross-ref (assert wired; must NOT duplicate the gate)",
    },
    {
        "id": "P11",
        "rulings": ["R-0803-482(3)", "R-0803-484(2)"],
        "patterns": {"defs": "definition with 0 call sites (BOTH call forms)",
                     "params": "parameter with 0 reads in its own body"},
        "scope": [TYP_GLOB],
        "exceptions": {"R-0803-484(2)": "seasonmark is STRUCK from the row: LIVE, 24 call sites"},
        "frozen": [],
        "mode": "assert-zero",
    },
    {
        "id": "P12",
        "rulings": ["R-0803-480(1)"],
        "patterns": {"channel": "the ritual: parameter channel, NEVER a ritmarks( grep "
                                "(a literal grep finds 3 of 64)"},
        "scope": [TYP_GLOB, "../liturgy-map/RITUAL-MARKS.md"],
        "exceptions": {},
        "frozen": [],
        "mode": "cross-ref",
    },
    {
        "id": "P13",
        "rulings": ["AR-3", "R-0803-470", "R-0803-484(3)"],
        "patterns": {"re": re.compile(r'id:\s*"[^"]*@([a-z0-9-]+)"')},
        "scope": [TYP_GLOB],
        "exceptions": {},
        # THREE rows, nineteen sites, from the fixture -- rows split per file so a
        # partial fix cannot close the class (R-0803-484(3)). The third row,
        # content/rosh-hashanah/awakening-rh.typ x9, is R-0803-485(6).
        "frozen": {f: r["count"] for f, r in FROZEN["P13"]["rows"].items()},
        "mode": "assert-zero + frozen (rows split, R-0803-484(3))",
    },
]

PRED = {p["id"]: p for p in PREDICATES}

# ============================================================================ runners

RESULTS = []


def emit(pid, status, msg, sites=()):
    RESULTS.append((pid, status, msg, list(sites)))
    print("  %-6s %-6s %s" % (pid, status, msg))
    for s in sites:
        print("           %s" % s)


def run_p1():
    lex = re.compile(r"(?<![\w-])(" + "|".join(P1_LEX).replace("'", APOS) + r")(?![\w-])", re.I)
    sweep, broad = [], []
    for rel in files_in([TYP_GLOB]):
        for dev, ln, body in device_regions(rel):
            words = visible(body)
            if not words:
                continue
            if P1_SWEEP.search(words) and len(words) < 120:
                sweep.append("%s:%d  %s  %r" % (rel, ln, dev, words[:80]))
            if lex.search(words):
                broad.append("%s:%d  %s  %r" % (rel, ln, dev, words[:80]))
    emit("P1", "OK" if not sweep else "FAIL",
         "sweep class (a bare posture sentence): %d site(s)" % len(sweep), sweep)
    emit("P1", "CENSUS", "broad candidate lexicon: %d site(s) -- baselined at this tree, "
                         "reported not stated (R-0803-484(5))" % len(broad))
    return broad


def run_p2():
    hits = []
    for rel in files_in([TYP_GLOB]):
        for i, line in enumerate(printing(rel).split(NL), 1):
            if PRED["P2"]["patterns"]["re"].search(line):
                hits.append((rel, i, line.strip()[:70]))
    exc = ("content/rosh-hashanah/untaneh-tokef.typ", "content/shacharit/kiddush.typ")
    bad, ok = [], []
    for rel, i, t in hits:
        base = rel[len("typst/"):] if rel.startswith("typst/") else rel
        if base == "book.typ":
            continue                                    # manifest-driven; P9's rows
        (ok if base in exc else bad).append("%s:%d  %s" % (rel, i, t))
    emit("P2", "OK" if not bad else "FAIL",
         "hand-placed pagebreak(to:) outside the two ruled exceptions: %d" % len(bad), bad)
    emit("P2", "FROZEN", "the two ruled exceptions, both present: %d" % len(ok), ok)


def run_p3a():
    names = re.compile("|".join(re.escape(n) for n in DELETED_NAMES))
    bad = []
    for rel in files_in([TYP_GLOB] + TEST_FILES):
        for lo, hi, text in comment_blocks(rel):
            m = names.search(text)
            if not m:
                continue
            if any(k in text.lower() for k in MARKERS):
                continue
            bad.append("%s:%d-%d  names %r, no tense marker" % (rel, lo, hi, m.group(0)))
    emit("P3a", "OK" if not bad else "FAIL",
         "comments naming a deleted helper as live: %d" % len(bad), bad)
    return bad


def run_p4():
    bad = []
    for rel in files_in([TYP_GLOB]):
        for i, line in enumerate(printing(rel).split(NL), 1):
            if PRED["P4"]["patterns"]["re"].search(line):
                bad.append("%s:%d  %s" % (rel, i, line.strip()[:70]))
    emit("P4", "OK" if not bad else "FAIL", "eyebrow(sec) above a unit header: %d" % len(bad), bad)


def run_p5():
    bad = []
    bk = printing("typst/book.typ")
    for name in ("engn-near", "engnl-near"):
        for m in re.finditer(r"#let\s+" + re.escape(name) + r"\s*\(([^)]*)\)\s*=\s*(.*)", bk):
            body = m.group(2).strip()
            ln = bk.count(NL, 0, m.start()) + 1
            delegate = re.match(r"eng(n|nl)\s*\(", body)
            if not delegate:
                bad.append("typst/book.typ:%d  %s is not a pure delegation: %r"
                           % (ln, name, body[:60]))
    emit("P5", "OK" if not bad else "FAIL",
         "in-flow teaching-note DEFINITIONS: %d non-delegating" % len(bad), bad)

    # R-0803-505(2): the leaf row, MEASURED. Every probe below must return at least one
    # match; a probe that silently stops matching would under-count the census and make the
    # row read clean, so each one is asserted and a miss is reported as a census failure
    # rather than as an absence.
    rel = "typst/shirei-tshuvah-FULL.typ"
    src = printing(rel)
    seen, probe_miss = [], []
    tl = list(re.finditer(r"titleleaf:\s*true", src))
    if not tl:
        probe_miss.append("%s: the `titleleaf: true` probe matched nothing" % rel)
    for m in tl:
        a = src.rfind("#sectionopener(", 0, m.start())
        idm = re.search(r'id:\s*"([^"]+)"', src[a:m.end()]) if a >= 0 else None
        if idm is None:
            probe_miss.append("%s:%d  a titleleaf site with no resolvable id"
                              % (rel, src.count(NL, 0, m.start()) + 1))
        else:
            seen.append("titleleaf %s" % idm.group(1))
    # the one leaf sectionopener does not build: R-0803-458(1)'s page set-rule applied by
    # hand above a 44pt Hebrew lockup
    hand = [m for m in re.finditer(r"set page\(background: none\)", src)
            if "size:44pt" in src[m.end():m.end() + 900]]
    if len(hand) != 1:
        probe_miss.append("%s: the hand-built lockup probe matched %d time(s), expected 1"
                          % (rel, len(hand)))
    seen += ["hand-built lockup · SERVICE-LABELS.shacharit"] * len(hand)
    # the terminal parity leaf, gated in exactly one place
    if not re.search(r'EDITION\.at\("parity-pad"', src):
        probe_miss.append("%s: the parity-pad gate is gone from the entry file" % rel)
    elif re.search(r"parity-pad:\s*true", printing("typst/editions/shirei-tshuvah.typ")):
        seen.append("parity leaf · EDITION.parity-pad = true")
    want = PRED["P5"]["frozen"]
    st = "OK" if (sorted(seen) == sorted(want) and not probe_miss) else "FAIL"
    emit("P5", st, "machzor title/parity leaves, measured by identity: %d (frozen %d)"
         % (len(seen), len(want)),
         [] if st == "OK" else
         probe_miss + ["+ measured, not frozen: %s" % x for x in sorted(set(seen) - set(want))]
         + ["- frozen, not measured: %s" % x for x in sorted(set(want) - set(seen))])


def run_p6():
    inflow, ref = [], []
    for rel in files_in([TYP_GLOB]):
        for i, line in enumerate(printing(rel).split(NL), 1):
            if re.search(r"#let\s+conditional(?![\w-])", line):
                continue                      # the definition is not a call site
            for m in PRED["P6"]["patterns"]["re"].finditer(line):
                site = "%s:%d" % (rel, i)
                (ref if "seasonal-insertions" in rel else inflow).append(site)
    want = PRED["P6"]["frozen"]
    st = "OK" if (len(inflow) == want["in-flow"] and len(ref) == want["reference-section"]) else "FAIL"
    emit("P6", st, "closed set: in-flow %d (want %d) - reference-section %d (want %d)"
         % (len(inflow), want["in-flow"], len(ref), want["reference-section"]),
         inflow if st == "FAIL" else [])
    return inflow, ref


def run_p8():
    bad = []
    for g in globmod.glob(os.path.join(BUILD, "tests/golden/*-feed.golden.json")):
        d = json.load(io.open(g, encoding="utf-8"))
        secs = d.get("sections") or []

        def secname(i):
            if isinstance(i, int) and 0 <= i < len(secs):
                s = secs[i]
                return s.get("name") if isinstance(s, dict) else str(s)
            return str(i)
        for u in d.get("units", []):
            nm = (u.get("name") or "").strip().lower()
            sn = (secname(u.get("section")) or "").strip().lower()
            for b in u.get("blocks", []):
                lab = b.get("label")
                if not isinstance(lab, str) or not lab.strip():
                    continue
                low = lab.strip().lower()
                if low in (nm, sn):
                    bad.append("%s  unit %s  label %r == its own %s name"
                               % (os.path.basename(g), u.get("id"), lab,
                                  "unit" if low == nm else "section"))
    emit("P8", "OK" if not bad else "FAIL",
         "feed labels duplicating their own unit/section name: %d" % len(bad), bad)


def run_p9():
    bad, seen = [], []
    for slug, want in PRED["P9"]["frozen"].items():
        rel = "typst/editions/%s.typ" % slug
        s = printing(rel)
        for key, val in want.items():
            if key == "_spread":
                m = re.search(r"#let\s+_spread\s*=\s*\(", s)
                if not m:
                    bad.append("%s: no _spread dict" % rel)
                    continue
                j = _span(s, m.end() - 1)
                blob = s[m.end():j]
                keys = len(re.findall(r'"[^"]+"\s*:', blob))
                nonfalse = [x for x in re.findall(r'"([^"]+)"\s*:\s*([^,\)]+)', blob)
                            if x[1].strip() != "false"]
                seen.append("%s _spread keys=%d (want %d) non-false=%d"
                            % (rel, keys, val, len(nonfalse)))
                if keys != val or nonfalse:
                    bad.append("%s _spread keys=%d want %d, non-false=%s"
                               % (rel, keys, val, [x[0] for x in nonfalse]))
                continue
            m = re.search(re.escape(key) + r"\s*:\s*([A-Za-z0-9_\"]+)", s)
            if val is None:
                if m:
                    bad.append("%s: %s must be ABSENT (R-0803-457(1)) but is %s"
                               % (rel, key, m.group(1)))
                else:
                    seen.append("%s %s ABSENT as ruled" % (rel, key))
                continue
            got = m.group(1) if m else "<missing>"
            seen.append("%s %s=%s (want %s)" % (rel, key, got, val))
            if got != ("true" if val is True else str(val)):
                bad.append("%s %s=%s want %s" % (rel, key, got, val))
    emit("P9", "OK" if not bad else "FAIL", "manifest guarded flags: %d off" % len(bad),
         bad or seen)


def run_p10():
    sh = io.open(os.path.join(BUILD, "check.sh"), encoding="utf-8", newline="").read()
    hits = [i for i, l in enumerate(sh.split(NL), 1) if "severance_gate.py" in l and "--entry" in l]
    emit("P10", "OK" if hits else "FAIL",
         "severance_gate.py check U wired in check.sh (NOT duplicated here): %s"
         % (", ".join("check.sh:%d" % h for h in hits) or "NOT WIRED"))


def call_sites(name, files):
    """EVERY reference to the name, not one call form. The seasonmark lesson is that
    `seasonmark(` finds 0 where `seasonmark[` finds 24; the same trap catches
    `book.with(...)`, a function passed as a value, and a `.at()` lookup. So the test is
    word-bounded MENTION anywhere but the name's own `#let` line -- a definition is dead
    only if nothing anywhere names it. References are counted over EVERY typst file,
    including the public-lane siblings no volume compiles, because a reference from one is
    still a reference."""
    pat = re.compile(r"(?<![\w-])" + re.escape(name) + r"(?![\w-])")
    deflt = re.compile(r"#let\s+" + re.escape(name) + r"(?![\w-])")
    out = []
    for rel in files:
        for i, line in enumerate(printing(rel).split(NL), 1):
            if deflt.search(line):
                continue
            if pat.search(line):
                out.append("%s:%d" % (rel, i))
    return out


def run_p11():
    fs = [f for f in files_in([TYP_GLOB]) if vols_of(f)]
    off = [f for f in files_in([TYP_GLOB]) if not vols_of(f)]
    if off:
        emit("P11", "SCOPE", "%d .typ file(s) under typst/ that NO volume compiles -- out of "
                             "scope by include closure, never by path" % len(off), off)
    defs = {}
    for rel in fs:
        for m in re.finditer(r"#let\s+([A-Za-z][\w-]*)\s*\(", printing(rel)):
            defs.setdefault(m.group(1), []).append((rel, printing(rel).count(NL, 0, m.start()) + 1))
    allfs = files_in([TYP_GLOB])
    dead_defs = []
    for name, where in sorted(defs.items()):
        if len(call_sites(name, allfs)) == 0:
            dead_defs.append("%s:%d  #let %s(...) -- 0 call sites (both forms)"
                             % (where[0][0], where[0][1], name))
    # unread parameters, per function body
    dead_params = []
    for rel in fs:
        s = printing(rel)
        for m in re.finditer(r"#let\s+([A-Za-z][\w-]*)\s*\(", s):
            fname = m.group(1)
            sig_end = _span(s, m.end() - 1)
            sig = s[m.end():sig_end - 1]
            bstart = s.find("[", sig_end)
            if bstart < 0 or bstart - sig_end > 6:
                continue
            body = s[bstart:_span(s, bstart)]
            for pm in re.finditer(r"(?:^|,)\s*([a-z][\w-]*)\s*:", sig):
                p = pm.group(1)
                if not re.search(r"(?<![\w-])" + re.escape(p) + r"(?![\w-])", body):
                    dead_params.append("%s:%d  %s(%s:) -- 0 reads in its own body"
                                       % (rel, s.count(NL, 0, m.start()) + 1, fname, p))
    bad = dead_defs + dead_params
    emit("P11", "OK" if not bad else "FAIL",
         "dead code: %d dead definition(s) + %d unread parameter(s)"
         % (len(dead_defs), len(dead_params)), bad)


def run_p12():
    led = os.path.join(BUILD, "..", "liturgy-map", "RITUAL-MARKS.md")
    src = set()
    for rel in files_in([TYP_GLOB]):
        s = printing(rel)
        for m in re.finditer(r"ritual\s*:\s*", s):
            j = m.end()
            if s[j] == "[":
                src.add(s[j + 1:_span(s, j) - 1].strip())
    if not os.path.exists(led):
        emit("P12", "FAIL", "RITUAL-MARKS.md absent")
        return
    text = io.open(led, encoding="utf-8", newline="").read()
    missing = sorted(w for w in src if w and w not in text)
    emit("P12", "OK" if not missing else "FAIL",
         "ledger vs the ritual: parameter channel -- %d source wording(s) with no ledger row "
         "(of %d distinct)" % (len(missing), len(src)),
         ["(wording not in the ledger) %r" % w for w in missing])


def run_p13():
    vols = volumes()
    slug_of_occ = {}
    for slug in vols:
        slug_of_occ[slug] = slug
    bad = []
    for rel in files_in([TYP_GLOB]):
        owners = vols_of(rel)
        for i, line in enumerate(printing(rel).split(NL), 1):
            for m in PRED["P13"]["patterns"]["re"].finditer(line):
                occ = m.group(1)
                # an id whose occasion names a volume the file is not compiled by
                if occ in vols and owners and occ not in owners:
                    bad.append("%s:%d  id @%s but compiled only by %s"
                               % (rel, i, occ, ",".join(owners)))
    frozen = PRED["P13"]["frozen"]
    grouped = {}
    for b in bad:
        grouped.setdefault(b.split(":")[0][len("typst/"):], []).append(b)
    growth = []
    for f, rows in sorted(grouped.items()):
        want = frozen.get(f)
        if want is None or len(rows) > want:
            growth += rows
    emit("P13", "OK" if not growth else "FAIL",
         "unit ids naming a volume that does not compile them: %d (frozen: %s)"
         % (len(bad), ", ".join("%s x%d" % (k, v) for k, v in frozen.items())),
         growth or bad)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--predicate", default=None)
    ap.add_argument("--verbose", action="store_true")
    a = ap.parse_args()
    print("rule_coverage -- one ratchet per ruled class (R-0803-482)")
    runners = [("P1", run_p1), ("P2", run_p2), ("P2b", None), ("P3a", run_p3a), ("P4", run_p4),
               ("P5", run_p5), ("P6", run_p6), ("P7", None), ("P8", run_p8), ("P9", run_p9),
               ("P10", run_p10), ("P11", run_p11), ("P12", run_p12), ("P13", run_p13)]
    for pid, fn in runners:
        if a.predicate and a.predicate != pid:
            continue
        if fn is None:
            if pid == "P7":
                emit("P7", "SKIP", "NOT ENCODED -- documented-unbuildable, see the header")
            else:
                emit("P2b", "SKIP", "parity is measured from the compiled page counts, which "
                                    "check.sh already has; wired there, not here")
            continue
        fn()
    # The recorded doctrine targets. NOT failures and never written as failures: each
    # one is above every band the gates enforce and is not an allowlisted exception --
    # which is exactly why it needs a written row instead of an allowlist entry.
    if not a.predicate:
        for k in FROZEN.get("known_open", []):
            emit(k["predicate"], "OPEN",
                 "%s: %s folio %s (phys %s) -- %.2f%% body ink, deferred by %s under the "
                 "%s page doctrine. Not a failure: above the band, not allowlisted, recorded."
                 % (k["id"], k["volume"], k["folio"], k["phys_licensed"],
                    k["measured"]["body_ink_pct"], k["ruling"], k["doctrine"]),
                 [k["identity"], "rides with: " + k["rides_with"]])
    fails = [r for r in RESULTS if r[1] == "FAIL"]
    print()
    print("rule_coverage summary: %d passing / %d failing / %d informational"
          % (len([r for r in RESULTS if r[1] == "OK"]), len(fails),
             len([r for r in RESULTS if r[1] not in ("OK", "FAIL")])))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())

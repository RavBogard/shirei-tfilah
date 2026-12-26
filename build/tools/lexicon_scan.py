#!/usr/bin/env python3
"""Lexicon gate — church vocabulary entering the book's own voice.

Why this exists (R-0803-31, Daniel, 2026-08-03; gate ordered by R-0803-34). Some
English words carry a church in them. They are not wrong about the Hebrew so much as
wrong about whose book this is: Bible, scripture, worship, Sabbath, Psalter, hymn,
"eternal life," Lord. The list, and every word deliberately NOT on it, is 01_STYLE_GUIDE.md
§"The house lexicon" — read that section before touching PATTERNS here. The banned list
is a RULING, not a guess, and so is every keep: `priest`, `altar`, `sanctuary`, `redeem`,
`kneel`, `sin`, `soul`, `heaven`, `glory` and `grace` (rendering *chen*) each carry an
actual Hebrew concept, and the King James register inside a translation — *hallowed*,
*Behold*, *from everlasting to everlasting* — stays too (R-0803-36).

This gate exists BEFORE the fixes do. The text corrections were folded into the combined
P'sukei + seasonal wave because Shacharit reflows once; this scan cannot wait behind that,
because its whole job is to stop NEW banned vocabulary entering the corpus while that wave
is still being drafted. So it ships baselined: the hits that exist today are recorded and
merely reported, and anything new fails.

WHAT "PRINTING TEXT" MEANS, AND WHY THAT DEFINITION IS THE WHOLE GATE. A banned word in a
`//` note-to-self is fine — that is a person reasoning about the ban. A banned word in an
`#import` path is not vocabulary at all: `#import "../shared/concluding-hymns.typ"` scored
as a `hymn` hit in the first census taken without this filter (R-0803-31), and all four
references to that file in the corpus are imports or comments. So, per line:

  * a whole-line `//` comment is dropped;
  * a trailing `//` comment is cut — but only when the `//` is OUTSIDE a string literal,
    which is why this walks the line character by character tracking quote state instead
    of splitting on "//". A naive split corrupts every URL and every string that contains
    one;
  * `#import` / `#include` lines are dropped ENTIRELY, path and all;
  * everything left is scanned — string literals and `[…]` content blocks alike, since
    both print.

Lines are blanked rather than removed so that reported line numbers are the real ones.

BLOCK COMMENTS ARE DELIBERATELY NOT STRIPPED, and there is a tripwire instead. Typst has
`/* … */`, but the corpus contains none — while it DOES contain a `//` comment whose text
includes the two characters `/*` (`shirei-tshuvah-FULL.typ:126`, "content/shared/*"). A
pre-pass that stripped from the first `/*` to the next `*/` would have swallowed the rest
of that file and reported it clean. Rather than half-parse Typst, this scan FAILS with a
shape error if a real `/*` ever appears outside a string or comment: better to stop than
to be clean by failure to look (the standing lesson from the pdftext q/Q bug).

WORD BOUNDARIES ON BOTH SIDES, ALWAYS — with explicit suffixes. Cowork's first census used
`\bsin` with no trailing boundary and returned 200 hits, nearly all of them *singing* and
*since*, for a word that is not even banned. But a bare `\bhymn\b` misses *hymnal*, so every
pattern here spells its own suffixes out. `eternal` alone is NOT banned and must not be —
"the Eternal" is one of this book's names for God; only the phrase "eternal life" is.

THE BASELINE IS A CEILING PER (FILE, TERM), NOT A LIST OF LINES. Keying a baseline on line
numbers would fail the build the moment anyone inserted a line above a known hit —
tests/xref-allowlist.json learned this and says so in its own header. So the contract is
content-floor-shaped: the number of hits for a given term in a given file may FALL (reported
as progress) but never RISE. The loci are recorded alongside as a human-readable record and
are informational only; a locus that moves is reported as a NOTE, not a failure.

The hole this leaves, stated plainly: adding one banned word to a file while removing
another of the SAME term from the SAME file keeps the count level and passes. The locus NOTE
is what surfaces it, and a reader has to look. The alternative was a gate that cries wolf on
every unrelated edit, and a gate that cries wolf gets switched off.

Usage:  python3 tools/lexicon_scan.py [--strict] [--list]        (run from build/)
        LEXICON_BASELINE_UPDATE=1 python3 tools/lexicon_scan.py  (rewrite the baseline)

Exit 0 clean or within baseline, 1 on a hit above baseline (or any hit under --strict),
2 on a shape error — an unreadable baseline, a bad allowlist, a real block comment.
"""
import json
import os
import re
import sys

# WHAT THIS GATE DOES NOT COVER, stated because the gap is knowledge rather than a bug
# (R-0901-corpus-cw-4 §4). ROOT is `typst/` and nothing else: no prose document in the repo
# is ever scanned -- not `research/**`, not `planning/**`, not `liturgy-map/**`, not a root
# HANDOFF. That is deliberate and must NOT be "fixed" by widening ROOT. A memo that names a
# banned word in order to flag it, a ledger entry recording the ruling that banned it, and a
# critique quoting a line it wants changed are all correct uses of the word, and a gate that
# failed on them would train people to stop writing about the rule. The gate guards the
# book's own printing voice. Prose is guarded by reading it.
ROOT = os.path.join("typst")
BASELINE = os.path.join("tests", "lexicon-baseline.json")
ALLOWLIST = os.path.join("tests", "lexicon-allowlist.json")

# Retired surfaces, per CLAUDE.md's repo map. Nearly all of them now live under
# build/attic/typst/ and are already outside ROOT; `_decision-brief*.typ` is the only
# one still sitting inside build/typst/. The rest are kept here so that moving a retired
# file back under typst/ cannot quietly put it in scope.
RETIRED = re.compile(
    r"(^|/)(_decision-brief[^/]*\.typ|siddur\.typ|main_[^/]*\.typ|content_[^/]*\.typ"
    r"|showcase[^/]*|nav[^/]*)$"
)

# (term, regex). Case-insensitive; both boundaries required; suffixes spelled out.
# Every entry traces to 01_STYLE_GUIDE.md §"The house lexicon" (R-0803-31).
PATTERNS = [
    ("Bible",        r"\bbibles?\b"),
    ("biblical",     r"\bbiblical(?:ly)?\b"),
    ("scripture",    r"\bscriptures?\b"),
    ("scriptural",   r"\bscriptural(?:ly)?\b"),
    # worshipper / worshiper / worshipped / worshiping — both spellings of every form
    ("worship",      r"\bworship(?:s|ed|ped|pped|ing|ping|pping|er|ers|per|pers"
                     r"|pper|ppers|ful|fully)?\b"),
    ("Sabbath",      r"\bsabbaths?\b"),
    ("Psalter",      r"\bpsalters?\b"),
    ("hymn",         r"\bhymn(?:s|al|als|ed|ody|odies)?\b"),
    # `eternal` on its own is a KEEP -- "the Eternal" is a divine name here.
    ("eternal life", r"\beternal\s+life\b"),
    ("Lord",         r"\blords?\b"),
]
COMPILED = [(name, re.compile(pat, re.I)) for name, pat in PATTERNS]


class ShapeError(Exception):
    """The scan cannot trust what it is reading."""


# ------------------------------------------------------- printing text, per file
def strip_line(line):
    """Drop a trailing `//` comment, honouring string literals. Returns the code part.

    Walks characters because splitting on "//" corrupts any string containing one --
    a URL, or a path. Typst string escapes are backslash escapes, so `\\"` does not
    close a string.
    """
    out = []
    i, n, in_str = 0, len(line), False
    while i < n:
        c = line[i]
        if in_str:
            if c == "\\" and i + 1 < n:
                out.append(line[i:i + 2])
                i += 2
                continue
            if c == '"':
                in_str = False
            out.append(c)
            i += 1
            continue
        if c == '"':
            in_str = True
            out.append(c)
            i += 1
            continue
        if c == "/" and i + 1 < n and line[i + 1] == "/":
            break                                   # rest of the line is a comment
        if c == "/" and i + 1 < n and line[i + 1] == "*":
            # See the module docstring: not parsed, not guessed at. Stop instead.
            raise ShapeError("a real /* block comment appears outside a string; "
                             "this scan does not parse them")
        out.append(c)
        i += 1
    return "".join(out)


def printing_text(path):
    """The file with every non-printing line blanked, line numbering preserved."""
    src = open(path, encoding="utf-8", newline="").read()
    kept = []
    for ln, line in enumerate(src.split("\n"), 1):
        s = line.strip()
        if s.startswith("//"):
            kept.append("")
            continue
        if s.startswith("#import") or s.startswith("#include"):
            kept.append("")                          # path and all -- never vocabulary
            continue
        try:
            kept.append(strip_line(line))
        except ShapeError as e:
            raise ShapeError("%s:%d — %s" % (path.replace(os.sep, "/"), ln, e))
    return "\n".join(kept)


def sources():
    for root, _dirs, files in os.walk(ROOT):
        for fn in sorted(files):
            if not fn.endswith(".typ"):
                continue
            rel = os.path.join(root, fn).replace(os.sep, "/")
            if RETIRED.search(rel):
                continue
            yield rel


def scan():
    """[(file, line, term, snippet)] over every printing line of every live source."""
    hits = []
    for rel in sources():
        text = printing_text(rel)
        for term, rx in COMPILED:
            for m in rx.finditer(text):
                line = text[:m.start()].count("\n") + 1
                raw = text.split("\n")[line - 1].strip()
                a = max(0, m.start() - 60)
                b = min(len(text), m.end() + 60)
                snip = " ".join(text[a:b].split())
                hits.append((rel, line, term, snip if len(raw) > 120 else raw[:160]))
    return sorted(hits)


# ------------------------------------------------------------- allowlist / baseline
def load_json(path, what):
    if not os.path.exists(path):
        return {}
    try:
        d = json.load(open(path, encoding="utf-8"))
    except (ValueError, OSError) as e:
        raise ShapeError("unreadable %s %s: %s" % (what, path, e))
    if not isinstance(d, dict):
        raise ShapeError("%s must be a JSON object" % path)
    return d


def allow_keys(allowlist):
    """Keys are `file:term` (every line in that file) or `file:line:term`.
    Underscore-prefixed keys are documentation, as in the other allowlists.

    A leading `build/` is stripped so the JSON can read repo-relative — which is how a
    person finds the file — while this scan runs from build/ and reports paths without it.
    """
    return {re.sub(r"^build/", "", k) for k in allowlist if not k.startswith("_")}


def is_allowed(keys, rel, line, term):
    return ("%s:%s" % (rel, term)) in keys or ("%s:%d:%s" % (rel, line, term)) in keys


def counts(hits):
    c = {}
    for rel, _line, term, _snip in hits:
        c.setdefault(rel, {})
        c[rel][term] = c[rel].get(term, 0) + 1
    return c


def main():
    strict = "--strict" in sys.argv
    listing = "--list" in sys.argv
    update = os.environ.get("LEXICON_BASELINE_UPDATE") == "1"

    try:
        allowlist = load_json(ALLOWLIST, "allowlist")
        hits = scan()
    except ShapeError as e:
        print("   FAIL lexicon — %s" % e)
        return 2

    keys = allow_keys(allowlist)
    allowed = [h for h in hits if is_allowed(keys, h[0], h[1], h[2])]
    live = [h for h in hits if h not in allowed]

    if listing:
        print("   lexicon — %d hit(s) on printing lines, %d allowlisted"
              % (len(live), len(allowed)))
        for rel, line, term, snip in live:
            print("        %s:%d  %-12s %s" % (rel, line, term, snip))
        return 0

    if update:
        base = {
            "_what": "Church vocabulary (01_STYLE_GUIDE.md §'The house lexicon', "
                     "R-0803-31) still printing in the corpus. GENERATED by "
                     "LEXICON_BASELINE_UPDATE=1 python3 tools/lexicon_scan.py -- never "
                     "hand-edited.",
            "_contract": "`counts` is a CEILING per file per term: it may fall, never "
                         "rise. Keyed on file+term and NOT on line numbers, so an "
                         "unrelated insertion above a known hit cannot fail the build. "
                         "`loci` is a human-readable record only.",
            "_how_to_lower": "Fix the text, then re-run with LEXICON_BASELINE_UPDATE=1 "
                             "in the same wave. The combined P'sukei + seasonal content "
                             "wave is what empties this; --strict passes when it is "
                             "empty, and nothing should turn --strict on before then.",
            "_allowlist": "Text that quotes a banned word in order to REFUSE it lives in "
                          "tests/lexicon-allowlist.json and is not counted here.",
            "counts": counts(live),
            "loci": ["%s:%d:%s" % (r, l, t) for r, l, t, _s in live],
        }
        # AN UPDATE RUN ON A CLONE THAT LACKS A BASELINED FILE MUST NOT DROP ITS CEILING
        # (R-0831-legacy-2 §1). counts(live) can only describe files this tree has; a
        # licensed-local volume's content is absent on CI and on every public clone, so
        # a well-meant re-record there would delete ceilings it could not measure. The
        # rows are carried forward unchanged and the carry is printed, so the update is
        # still a deliberate, visible act.
        carried = []
        if os.path.exists(BASELINE):
            try:
                prev = load_json(BASELINE, "baseline").get("counts", {})
            except ShapeError:
                prev = {}
            for rel, terms in sorted(prev.items()):
                if rel not in base["counts"] and not os.path.exists(rel):
                    base["counts"][rel] = terms
                    carried.append(rel)
        with open(BASELINE, "w", encoding="utf-8", newline="\n") as f:
            json.dump(base, f, ensure_ascii=False, indent=2)
            f.write("\n")
        print("   lexicon — baseline REWRITTEN: %d hit(s) across %d file(s)"
              % (len(live), len(base["counts"])))
        for rel in carried:
            print("        CARRIED %s — baselined but not on this clone; its ceiling was "
                  "kept, not re-measured" % rel)
        for rel, line, term, snip in live:
            print("        %s:%d  %-12s %s" % (rel, line, term, snip))
        return 0

    try:
        base = load_json(BASELINE, "baseline")
    except ShapeError as e:
        print("   FAIL lexicon — %s" % e)
        return 2
    ceiling = base.get("counts", {})
    if not isinstance(ceiling, dict):
        print("   FAIL lexicon — %s: `counts` must be an object" % BASELINE)
        return 2
    known_loci = set(base.get("loci", []))

    now = counts(live)
    over, under = [], []
    for rel in sorted(set(now) | set(ceiling)):
        for term in sorted(set(now.get(rel, {})) | set(ceiling.get(rel, {}))):
            n = now.get(rel, {}).get(term, 0)
            k = int(ceiling.get(rel, {}).get(term, 0))
            if n > k:
                over.append((rel, term, k, n))
            elif n < k:
                under.append((rel, term, k, n))

    if strict:
        if live:
            print("   FAIL lexicon/strict — %d banned word(s) still print (%d allowlisted)"
                  % (len(live), len(allowed)))
            for rel, line, term, snip in live:
                print("        %s:%d  %-12s %s" % (rel, line, term, snip))
            return 1
        print("   OK   lexicon/strict — no banned vocabulary anywhere in the corpus")
        return 0

    if over:
        print("   FAIL lexicon — %d banned word(s) ABOVE baseline; the house lexicon is "
              "01_STYLE_GUIDE.md §'The house lexicon' (R-0803-31)" % len(over))
        for rel, term, k, n in over:
            print("        %s — %s: %d allowed, %d found" % (rel, term, k, n))
            for r2, l2, t2, s2 in live:
                if (r2, t2) == (rel, term):
                    print("            %s:%d  %s" % (r2, l2, s2))
        return 1

    # A BASELINED FILE THAT IS NOT ON THIS CLONE HAS NOT IMPROVED — IT IS ABSENT
    # (R-0831-legacy-2 §1). Legacy Shabbat Morning's content is licensed and gitignored,
    # so on CI and on any public clone its nine baselined counts read 0 and the loop
    # below would print "PROGRESS ... lower the baseline" for text nobody there can see.
    # Someone following that advice would commit a lowered baseline that FAILS the moment
    # it meets a tree that has the files. Absence is reported as absence, and is never
    # offered as progress.
    absent_files = sorted({rel for rel, _t, _k, _n in under if not os.path.exists(rel)})
    under = [row for row in under if row[0] not in absent_files]

    tail = ", %d allowlisted" % len(allowed) if allowed else ""
    print("   OK   lexicon — %d known hit(s), none new%s (baseline %s)"
          % (len(live), tail, BASELINE))
    for rel in absent_files:
        print("        ABSENT %s — baselined but not on this clone; its counts are NOT "
              "progress and must not be lowered here" % rel)
    for rel, term, k, n in under:
        print("        PROGRESS %s — %s: %d down to %d; lower the baseline with "
              "LEXICON_BASELINE_UPDATE=1" % (rel, term, k, n))
    moved = ["%s:%d:%s" % (r, l, t) for r, l, t, _s in live
             if "%s:%d:%s" % (r, l, t) not in known_loci]
    if moved and known_loci:
        print("        NOTE %d locus/loci are not where the baseline recorded them — a "
              "line shift, or a swap the count cannot see. Read them:" % len(moved))
        for k in moved:
            print("            %s" % k)
    return 0


if __name__ == "__main__":
    sys.exit(main())

#!/usr/bin/env python3
"""Corpus census done correctly (R-0803-62).

WHY THIS EXISTS. Six censuses went wrong in a single session, and every one of them
produced a ruling that then needed a correction ruling:

  R-0803-05  counted only the straight apostrophe, in a corpus that is mostly curly.
  R-0803-31  used a `.{70}` context window (which silently drops every match in the
             first 70 characters of a line) and `\\bsin` with no TRAILING boundary,
             which returned 200 hits -- nearly all of them *singing* and *since*.
  R-0803-42  counted the rows of a hand-written table as instances; the rows summed
             to ten under a headline that said seven.
  R-0803-46  searched the ENGLISH side for a Hebrew phrase. An English-side search
             cannot find a rendering that does not contain the searched word.
  R-0803-49  counted a `//` comment as a printing locus, and missed the corpus's one
             straight-apostrophe transliteration with a curly-only pattern.

Not one of those was a hard problem. Every one was mechanical, and every one is
preventable by a tool. So the correct census is now the easy one:

  python3 tools/census.py "l'Adonai"                 # word census, printing text only
  python3 tools/census.py "sin" --loci               # every locus, file:line + context
  python3 tools/census.py --hebrew "צְבָאוֹת" --loci   # census from the HEBREW side
  python3 tools/census.py "hymn" --json

Run from build/. **Exit 0 on every census** -- this is a reporting tool, not a gate. If
it cannot trust what it is reading it says so on stderr and still exits 0, because a
census that fails the build is a census nobody runs. The only non-zero exits are a
usage error (2, from argparse) and the internal row-sum assertion below, which is a
refusal to print a number it did not measure.

WHAT IT REFUSES TO DO
  * It will not report a total it did not measure. The summary sums its own rows and
    asserts the total; a mismatch is a loud INTERNAL error, not a printed number.
  * It will not print per-volume counts that look like they should add up. Shared
    files print in more than one book, so those rows OVERLAP by construction and the
    tool says so instead of quietly inviting the R-0803-42 arithmetic.
  * It will not use a fixed-width context window. Loci print from the start of the
    line, and any truncation happens AFTER the match, never before it.
  * It will not let a curly/straight apostrophe choice decide an answer. Either glyph
    in the pattern matches both, and the split is always reported.
"""
import argparse
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
# The definition of "printing text" is a RULING (R-0803-31's filter), and two tools
# disagreeing about it would be worse than either being wrong. Imported, not copied:
# whole-line `//` dropped, trailing `//` cut only OUTSIDE a string, #import/#include
# dropped path and all, lines blanked rather than removed so line numbers stay real,
# and a ShapeError rather than a guess if a real /* block comment ever appears.
from lexicon_scan import RETIRED, ShapeError, printing_text, strip_line  # noqa: E402

ROOT = "typst"
VOLUMES = "volumes.json"

APOS = "['’]"                      # straight or curly, always both
# A transliteration's apostrophe is word-INTERNAL (l'Adonai, sh'mo), so it cannot be
# treated as a boundary. `\b` would happily match `sin` inside `sin’s`.
WORDCH = "A-Za-z0-9’'"
HEB_RANGES = [(0x0590, 0x05FF), (0xFB1D, 0xFB4F)]
NIKUD = re.compile(r"[֑-ׇֽֿׁׂׅׄ]")


def is_hebrew(s):
    return any(any(a <= ord(c) <= b for a, b in HEB_RANGES) for c in s)


# ------------------------------------------------------------------ the pattern
def build_pattern(term, hebrew=False, substring=False, no_nikud=False):
    """The regex, plus a one-line human description of exactly what it will match."""
    if hebrew:
        body = re.escape(NIKUD.sub("", term) if no_nikud else term)
        if no_nikud:
            desc = ("Hebrew, NIKUD-INSENSITIVE (points stripped from both pattern "
                    "and text), no word boundaries -- maqaf-joined words are one token")
        else:
            desc = "Hebrew, exact including nikud, no word boundaries"
        return re.compile(body), desc
    body = re.escape(term)
    # Every apostrophe in the pattern matches EITHER glyph (R-0803-05, R-0803-49).
    # The `\\?` is not decoration: Python <=3.6's re.escape emitted `\'`, 3.7+ leaves a
    # bare `'`. A pattern that only handled the escaped form silently matched straight
    # apostrophes ONLY -- which is R-0803-05's original failure, reproduced inside the
    # tool built to prevent it. Caught by the self-check: la'Adonai returned 5 instead
    # of 55, because 50 of the 55 are curly.
    body = re.sub(r"\\?['’]", APOS, body)
    if substring:
        return re.compile(body, re.I), "Latin, SUBSTRING -- word boundaries OFF"
    pat = "(?<![%s])%s(?![%s])" % (WORDCH, body, WORDCH)
    return re.compile(pat, re.I), ("Latin, BOTH word boundaries required "
                                   "(apostrophes count as word-internal)")


# ------------------------------------------------------- the include/import closure
def closure(entry):
    """Every .typ file a volume actually pulls in, by following #include/#import.

    `shared/` in a path does NOT mean all volumes -- that assumption has produced a
    wrong scope more than once, and it is wrong right now: content/shared/awakening.typ
    and psukei-reserve.typ are in the two morning books and NOT in the evening one.
    """
    seen, stack = set(), [entry.replace("\\", "/")]
    while stack:
        cur = stack.pop()
        if cur in seen or not os.path.isfile(cur):
            continue
        seen.add(cur)
        base = os.path.dirname(cur)
        try:
            src = open(cur, encoding="utf-8", newline="").read()
        except OSError:
            continue
        for line in src.split("\n"):
            try:
                code = strip_line(line)          # a commented-out include is not one
            except ShapeError:
                code = line
            # A bare `include "..."` in CODE MODE carries no hash -- and one does:
            # content/rosh-hashanah/amidah-silent-rh.typ's `#if show-ut { include
            # "untaneh-tokef.typ" }`. Without the optional `#` Un'taneh Tokef, the
            # machzor's climax, is in NO volume's closure (R-0803-485(10)). The
            # lookbehind keeps the word from matching inside another identifier, and
            # `\s+"` cannot match an ESCAPED quote inside a Typst string, so prose
            # containing include \"x\" is not mistaken for an include.
            for m in re.finditer(r'(?<![\w-])#?(?:include|import)\s+"([^"]+)"', code):
                p = os.path.normpath(os.path.join(base, m.group(1)))
                stack.append(p.replace("\\", "/"))
    return seen


def volume_map():
    """file -> sorted list of volume slugs that print it."""
    vols = json.load(open(VOLUMES, encoding="utf-8"))
    out = {}
    for v in vols:
        for f in closure(v["entry"]):
            out.setdefault(f, set()).add(v["slug"])
    return {k: sorted(v) for k, v in out.items()}, [v["slug"] for v in vols]


# --------------------------------------------------------------------- the scan
def sources():
    for root, _dirs, files in os.walk(ROOT):
        for fn in sorted(files):
            if not fn.endswith(".typ"):
                continue
            rel = os.path.join(root, fn).replace(os.sep, "/")
            if RETIRED.search(rel):          # retired surfaces, same list as the gates
                continue
            yield rel


def scan_text(text, pat, no_nikud):
    """[(line, col, matched, whole_line)] -- OCCURRENCES, not lines."""
    hits = []
    for ln, line in enumerate(text.split("\n"), 1):
        hay = NIKUD.sub("", line) if no_nikud else line
        for m in pat.finditer(hay):
            hits.append((ln, m.start(), m.group(0), line.rstrip()))
    return hits


def census(term, hebrew=False, substring=False, no_nikud=False, include_all=False):
    pat, desc = build_pattern(term, hebrew, substring, no_nikud)
    vmap, slugs = volume_map()
    rows, shape_errors = [], []
    for rel in sources():
        try:
            printing = printing_text(rel)
        except ShapeError as e:
            shape_errors.append(str(e))
            continue
        raw = open(rel, encoding="utf-8", newline="").read()
        p_hits = scan_text(printing, pat, no_nikud)
        a_hits = scan_text(raw, pat, no_nikud)
        if not p_hits and not a_hits:
            continue
        rows.append({
            "file": rel,
            "volumes": vmap.get(rel, []),
            "printing": p_hits,
            "all": a_hits,
            "nonprinting": len(a_hits) - len(p_hits),
        })
    return {"term": term, "pattern": pat.pattern, "describe": desc, "rows": rows,
            "slugs": slugs, "shape_errors": shape_errors,
            "counting": "all" if include_all else "printing"}


# ------------------------------------------------------------------------ output
def glyph_split(rows, key):
    straight = curly = 0
    for r in rows:
        for _ln, _c, matched, _line in r[key]:
            straight += matched.count("'")
            curly += matched.count("’")
    return straight, curly


def render(res, show_loci):
    term, rows = res["term"], res["rows"]
    key = res["counting"]
    other = "all" if key == "printing" else "printing"
    print("== census: %s ==" % term)
    print("   pattern   %s" % res["pattern"])
    print("   matching  %s" % res["describe"])
    print("   counting  %s text%s" % (
        "PRINTING" if key == "printing" else "ALL (comments and import paths included)",
        "" if key == "printing" else "  -- --all is on"))
    for e in res["shape_errors"]:
        sys.stderr.write("   SHAPE  %s\n" % e)

    if not rows:
        print("   0 occurrences in 0 files. Nothing to sum.")
        return

    # ---- per-file rows. OCCURRENCES, not matching lines (R-0803-31): several loci
    #      share a line, and `grep -c` would report the line count as the answer.
    print()
    print("   %-52s %8s %8s %5s  %s" % ("file", "printing", "in-all", "lines", "volumes"))
    tot_p = tot_a = 0
    multi = []
    for r in rows:
        lines = sorted({h[0] for h in r[key]})
        per_line = {}
        for h in r[key]:
            per_line[h[0]] = per_line.get(h[0], 0) + 1
        for ln, n in sorted(per_line.items()):
            if n > 1:
                multi.append((r["file"], ln, n))
        tot_p += len(r["printing"])
        tot_a += len(r["all"])
        print("   %-52s %8d %8d %5d  %s"
              % (r["file"][:52], len(r["printing"]), len(r["all"]), len(lines),
                 ",".join(r["volumes"]) or "(no volume prints this file)"))

    # ---- requirement 9: the tool must not be ABLE to print an inconsistent total.
    shown = tot_p if key == "printing" else tot_a
    recomputed = sum(len(r[key]) for r in rows)
    if shown != recomputed:
        sys.exit("   INTERNAL — rows sum to %d but total says %d. Do not use this "
                 "output." % (recomputed, shown))
    print("   %-52s %8d %8d" % ("TOTAL (sums the rows above)", tot_p, tot_a))
    print()
    print("   %d occurrence(s) of %r across %d file(s), %s text."
          % (shown, term, len(rows), key))

    # ---- both numbers side by side, always: the difference is exactly where two
    #      rulings went wrong (a comment counted as a printing locus, R-0803-49).
    delta = tot_a - tot_p
    if delta:
        print("   %d further occurrence(s) are in COMMENTS or #import/#include paths "
              "and do NOT print." % delta)
        print("   Re-run with --all to count those too; they are never the same "
              "question as what the congregation reads.")
    else:
        print("   Every occurrence is in printing text; none hide in a comment or "
              "an import path.")

    if multi:
        print("   %d line(s) carry MORE THAN ONE occurrence -- a line count would "
              "under-report these:" % len(multi))
        for f, ln, n in multi[:12]:
            print("       %s:%d  x%d" % (f, ln, n))

    s, c = glyph_split(rows, key)
    if s or c:
        print("   apostrophe glyphs inside the matches: %d straight  %d curly"
              % (s, c))
        if s and c:
            print("   MIXED -- a pattern written with only one glyph would have "
                  "answered a different question (R-0803-05, R-0803-49).")

    # ---- per-volume. These OVERLAP and must never be presented as summable.
    print()
    per_vol = {sl: 0 for sl in res["slugs"]}
    unattributed = 0
    for r in rows:
        if not r["volumes"]:
            unattributed += len(r[key])
        for sl in r["volumes"]:
            per_vol[sl] += len(r[key])
    # With --all the counted text includes comments, which do NOT print -- so the row
    # label must not say "prints in". A label that overstates is how a comment became
    # a printing locus in the first place (R-0803-49).
    lab = "prints in" if key == "printing" else "in closure of"
    for sl in res["slugs"]:
        print("   %s %-20s %6d occurrence(s)" % (lab, sl, per_vol[sl]))
    if unattributed:
        print("   in NO volume's include closure  %6d occurrence(s) -- present in the "
              "tree, not in any book" % unattributed)
    print("   NOTE these volume rows OVERLAP and do not sum to %d: a file under "
          "content/shared/ prints in" % shown)
    print("        more than one book, so its occurrences are counted once per book. "
          "Attribution is by")
    print("        following #include/#import from each entry in volumes.json -- NOT "
          "by the path saying 'shared'.")

    if show_loci:
        print()
        print("   -- loci (%s text) --" % key)
        for r in rows:
            for ln, col, matched, line in r[key]:
                # From the start of the line, never a fixed-width window: `.{70}`
                # silently drops every match in a line's first 70 characters
                # (R-0803-31). Any truncation happens AFTER the match.
                cut = max(col + len(matched) + 40, 100)
                text = line if len(line) <= cut else line[:cut] + " …"
                print("   %s:%d  [%s]" % (r["file"], ln, matched))
                print("       %s" % text.strip())


def main(argv=None):
    ap = argparse.ArgumentParser(
        prog="census.py", add_help=True,
        description="Corpus census done correctly (R-0803-62). Exit 0 always.")
    ap.add_argument("term", nargs="?", help="the word or phrase to count")
    ap.add_argument("--hebrew", metavar="TERM",
                    help="census from the HEBREW side (R-0803-46). An English-side "
                         "search cannot find a rendering that lacks the word.")
    ap.add_argument("--no-nikud", action="store_true",
                    help="with --hebrew: compare with the points stripped from both "
                         "sides")
    ap.add_argument("--substring", action="store_true",
                    help="turn word boundaries OFF (loudly -- this is how `sin` "
                         "returned 200 hits)")
    ap.add_argument("--all", action="store_true", dest="include_all",
                    help="count comments and #import paths too, as a separate number")
    ap.add_argument("--loci", action="store_true",
                    help="print every occurrence as file:line with its whole line")
    ap.add_argument("--json", action="store_true", help="machine-readable output")
    a = ap.parse_args(argv)

    term = a.hebrew if a.hebrew else a.term
    if not term:
        ap.error("give a term, or --hebrew TERM")
    if a.hebrew and a.term:
        ap.error("pass the term to --hebrew OR positionally, not both")
    hebrew = bool(a.hebrew) or is_hebrew(term)
    if hebrew and not a.hebrew:
        sys.stderr.write("   NOTE the term contains Hebrew; scanning in --hebrew "
                         "mode.\n")

    res = census(term, hebrew=hebrew, substring=a.substring, no_nikud=a.no_nikud,
                 include_all=a.include_all)

    if a.json:
        key = res["counting"]
        print(json.dumps({
            "term": term, "pattern": res["pattern"], "counting": key,
            "total": sum(len(r[key]) for r in res["rows"]),
            "files": [{"file": r["file"], "volumes": r["volumes"],
                       "printing": len(r["printing"]), "all": len(r["all"]),
                       "loci": [{"line": h[0], "match": h[2]} for h in r[key]]}
                      for r in res["rows"]],
            "shape_errors": res["shape_errors"],
        }, indent=2, ensure_ascii=False))
        return 0

    render(res, a.loci)

    # In Hebrew exact mode, never let a pointing difference be the silent answer.
    if hebrew and not a.no_nikud:
        loose = census(term, hebrew=True, no_nikud=True, include_all=a.include_all)
        k = loose["counting"]
        n_loose = sum(len(r[k]) for r in loose["rows"])
        n_exact = sum(len(r[res["counting"]]) for r in res["rows"])
        if n_loose > n_exact:
            print()
            print("   NOTE nikud-insensitive, the same term matches %d occurrence(s), "
                  "not %d." % (n_loose, n_exact))
            print("        %d locus/loci differ from this pattern only in their "
                  "POINTING. Re-run with" % (n_loose - n_exact))
            print("        --no-nikud before concluding anything about how many there "
                  "are.")
    return 0


if __name__ == "__main__":
    sys.exit(main())

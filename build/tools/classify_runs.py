# -*- coding: utf-8 -*-
"""SHARED-TEXT CLASSIFIER -- half two of the paired licensed instrument adopted standing by
R-0803-494(3), and THE HALF THAT IS THE GATE.

WHY THE PAIRING IS THE INSTRUMENT
---------------------------------
`preflight_substr.py` finds every run of licensed prose in a candidate file. Not every such run
is a leak. Each licensed `-local` file has a PUBLIC counterpart that ships in this repository,
and the two share text on purpose: the classical Mi Shebeirach formula is in both the licensed
setting and the public placeholder. A fragment that is already present in a file the repo
publishes leaks nothing by being quoted.

On the finding that produced this tool, the window scan reported FOUR runs in one tracked file.
Three were the classical formula, present in `mi-shebeirach-placeholder.typ`; exactly ONE was a
real leak. A window mode without this classifier would have reported four leaks and cried wolf on
three. That is why both halves were adopted, and why this half -- not the scanner -- is wired as
the gate.

A run is SHARED TEXT if its entire text is present in ANY public counterpart, because such text
already ships.

THE SECOND TEST: SAME-VERSE COINCIDENCE (R-0803-497(4), 2026-08-20)
-------------------------------------------------------------------
The shared-text test above was, until this ruling, the tool's ONLY test. That is a real gap, and
it was found by the order that tried to wire this tool at the publication boundary: seven runs in
`build/**` -- three distinct licensed literals across seven sites, 24 to 27 characters each --
all classified REAL LEAK, and the order asserting they would classify innocent. They are not
leaks. They are the SAME SCRIPTURAL VERSE, quoted independently in a golden fixture, a manifest
and two content files, coinciding with the licensed translation for one short window because both
render the same words of Torah. Nothing was copied. There was simply no test that could say so.

A run is INNOCENT-SAME-VERSE iff its +/- 80 normalized-character CONTEXT DIVERGES from the
licensed source -- only the short window coincides. The measure is the COINCIDENT SPAN: how far
the agreement actually extends left and right of the run, in the candidate and in the licensed
literal together. If that whole span stays short, two documents said the same few words; if it
runs on, one was copied from the other.

  ANY RUN >= 40 CHARACTERS IS REAL REGARDLESS. Absolute, not a heuristic: the one true leak this
  instrument has ever caught was 55 characters. 40 is a bar, never a budget, and no window-length
  allowance is added to it.

Because the coincident span is measured with the run's own length inside it, the >= 40 bar
governs both tests at once -- a 26-char run whose context extends 20 more characters is 46
characters of contiguous licensed prose, and REAL.

ALLOWLIST. A run ruled coincident by Daniel may be exempted BY HANDLE (sha256[:16] of its
normalized text) in build/tests/licensed-allowlist.json. The allowlist exempts THE CLASSIFIED,
NEVER THE LANE: any new run that fails both tests still fails the gate.

ANCHORS YES, TEXT NEVER. Runs are reported by length, locus, verdict and handle. No licensed
character is printed.

usage: python build/tools/classify_runs.py <file> [<file> ...] [--window N]
       exit 1 only if a REAL LEAK is found; shared, same-verse and allowlisted runs
       are reported and exit 0
"""
import hashlib
import io
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import preflight_substr as ps  # noqa: E402

if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")

B = "build/typst/content/"

# Each licensed file paired with the PUBLIC counterpart that ships in its place.
# reading-translations-local.typ DOES have a public counterpart -- an earlier ad-hoc version of
# this classifier passed None for it and reported "no public counterpart exists". The pair below
# is the measured truth, and the leak it classifies survives the correction.
COUNTERPARTS = {
    B + "shared/mi-shebeirach-local.typ": B + "shared/mi-shebeirach-placeholder.typ",
    B + "shared/mi-shebeirach-verses-local.typ": B + "shared/mi-shebeirach-verses-public.typ",
    B + "rosh-hashanah/reading-translations-local.typ": B + "rosh-hashanah/reading-translations-public.typ",
}


def public_bodies():
    """Every public counterpart's normalized text, keyed by path (absent ones skipped)."""
    out = {}
    for pub in sorted(set(COUNTERPARTS.values())):
        try:
            out[pub] = ps.norm(ps.read(pub))
        except IOError:
            pass
    return out


# R-0803-497(4). Both figures are the ruling's, not tunables: widening CONTEXT weakens
# nothing (a longer look can only find MORE coincidence), but lowering ABSOLUTE_REAL
# would turn the bar into a budget, which the ruling forbids in terms.
CONTEXT = 80
ABSOLUTE_REAL = 40
ALLOWLIST = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                         "tests", "licensed-allowlist.json")


def handle(run_text):
    """The derived handle for a run: sha256 of its normalized text, first 16 hex chars.

    Encoding-independent by construction -- the text is normalized and UTF-8 encoded here,
    so a log read as cp1252 and a log read as UTF-8 yield the same handle for the same run.
    A near-miss on exactly that point is why redaction keys on this and not on a text match.
    """
    return hashlib.sha256(run_text.encode("utf-8")).hexdigest()[:16]


def load_allowlist():
    if not os.path.exists(ALLOWLIST):
        return {}
    with io.open(ALLOWLIST, encoding="utf-8") as fh:
        data = json.load(fh)
    return {k: v for k, v in data.items() if not k.startswith("_")}


def licensed_literals(licensed=None):
    """Every licensed literal as (path, line, normalized text) -- the context source."""
    out = []
    for path in (licensed or ps.LICENSED):
        try:
            for line, text in ps.literals(path):
                out.append((path, line, text))
        except IOError:
            continue          # a licensed file absent from this lane is normal
    return out


def _extends(cand, ca, cb, lic, la, lb):
    """How far the agreement runs left and right of the run, capped at CONTEXT each way."""
    left = 0
    while (left < CONTEXT and ca - left - 1 >= 0 and la - left - 1 >= 0
           and cand[ca - left - 1] == lic[la - left - 1]):
        left += 1
    right = 0
    while (right < CONTEXT and cb + right < len(cand) and lb + right < len(lic)
           and cand[cb + right] == lic[lb + right]):
        right += 1
    return left, right


def same_verse(run_text, cand_body, a, b, lits):
    """R-0803-497(4). Returns (is_same_verse, coincident_span, detail).

    The span is the WORST CASE over every occurrence of the run in every licensed literal:
    a run may appear in more than one literal, and the one that agrees furthest is the one
    that decides. `detail` is (path, line, left_ext, right_ext) for that worst case.
    """
    span = len(run_text)
    detail = None
    for path, line, text in lits:
        i = text.find(run_text)
        while i >= 0:
            l, r = _extends(cand_body, a, b, text, i, i + len(run_text))
            if l + len(run_text) + r > span:
                span = l + len(run_text) + r
                detail = (path, line, l, r)
            i = text.find(run_text, i + 1)
    # the >= 40 bar is absolute and is stated separately from the span test, so that a
    # future reader cannot mistake it for a consequence of the arithmetic
    if len(run_text) >= ABSOLUTE_REAL:
        return False, span, detail
    return span < ABSOLUTE_REAL, span, detail


def classify(run_text, source, publics):
    """SHARED TEXT (with the file that carries it) or REAL LEAK."""
    paired = COUNTERPARTS.get(source)
    # the paired counterpart first -- the precise answer
    if paired and paired in publics and run_text in publics[paired]:
        return True, paired
    # then any public counterpart: text that ships anywhere public leaks nothing
    for pub, body in publics.items():
        if run_text in body:
            return True, pub
    return False, paired


def main(argv):
    args = ps.arglist(argv)
    window = ps.WINDOW
    if "--window" in argv:
        window = int(argv[argv.index("--window") + 1])
    if not args:
        print(__doc__)
        return 2

    windows, n_lits, n_files = ps.corpus(window)
    publics = public_bodies()
    lits = licensed_literals()
    allow = load_allowlist()
    header = ("corpus %d literals >= %d chars from %d file(s), %d distinct %d-char "
              "windows, %d public counterpart(s); same-verse context +/-%d, "
              "absolute-real bar %d chars; %d allowlisted handle(s)"
              % (n_lits, window, n_files, len(windows), window, len(publics),
                 CONTEXT, ABSOLUTE_REAL, len(allow)))
    if "--gate" not in argv:
        print("licensed corpus: %d literals >= %d chars, from %d files; window %d"
              % (n_lits, window, n_files, window))
        print("distinct %d-char windows: %d   public counterparts loaded: %d"
              % (window, len(windows), len(publics)))
        print("same-verse test: context +/-%d, absolute-real bar %d chars "
              "(R-0803-497(4)); allowlisted handles: %d"
              % (CONTEXT, ABSOLUTE_REAL, len(allow)))
        print()

    leaks = 0
    shared = 0
    sameverse = 0
    allowed = 0
    ruled = 0
    skipped = 0
    quiet = "--quiet" in argv  # whole-corpus sweeps print only what is NOT clean
    # --gate: house-style `   OK  /   FAIL /   NOTE` reporting for check.sh. Two reasons
    # it exists rather than check.sh grepping this output. (1) The plain VERDICT line says
    # "FAILED", and check.sh's own log is counted with `grep -cE "(^|[[:space:]])FAIL"` --
    # so a report-only lane that can never fail the build would still have added a phantom
    # FAIL to the tally. (2) A 65-run enforcing lane is 130 lines of SHARED TEXT noise;
    # what a reader needs is every run that is NOT plainly shared, and a count for the rest.
    gate = "--gate" in argv
    label = "licensed"
    if "--label" in argv:
        label = argv[argv.index("--label") + 1]
        # ps.arglist() takes every non-`--` token as a candidate path, so the label's
        # VALUE was being scanned as a file: unreadable, and it silently inflated the
        # "unreadable-and-skipped" count by one in every arm (12 of 185, not 11 of 184).
        # A miscount in the one number that says how much the gate did NOT look at.
        if label in args:
            args.remove(label)
    report_only = "--report-only" in argv
    shown = []
    for cand in args:
        try:
            runs = ps.scan(cand, windows, window)
        except (UnicodeDecodeError, IOError, OSError):
            # a binary or unreadable path in a whole-corpus sweep is not a finding; it is
            # also not a clearance, so it is counted and reported rather than passed over
            skipped += 1
            continue
        if not runs:
            if not quiet and not gate:
                print("  %-58s clean" % cand)
            continue
        body = ps.norm(ps.read(cand))
        if not gate:
            print("  %s -- %d run(s)" % (cand, len(runs)))
        for a, b, (src, line) in runs:
            run_text = body[a:b]
            h = handle(run_text)
            anchor = "      chars %d..%d (%d chars) <- %s:%d  sha256[:16]=%s" \
                     % (a, b, b - a, src, line, h)
            is_shared, where = classify(run_text, src, publics)
            if is_shared:
                shared += 1
                if not gate:
                    print(anchor)
                    print("          SHARED TEXT -- not a leak; present in %s" % where)
                continue

            def emit(verdict, detail_lines):
                """Plain mode prints in place; gate mode collects, shared runs omitted."""
                if gate:
                    shown.append("          %s  %s:%d..%d (%d ch) <- %s:%d  handle=%s"
                                 % (verdict, cand, a, b, b - a, src, line, h))
                    for dl in detail_lines:
                        shown.append("               " + dl)
                else:
                    print(anchor)
                    print("          %s -- %s" % (verdict, detail_lines[0]))
                    for dl in detail_lines[1:]:
                        print("          %s" % dl)

            sv, span, detail = same_verse(run_text, body, a, b, lits)
            ext = ("" if detail is None else
                   "; agreement extends %d left / %d right of the run, vs %s:%d"
                   % (detail[2], detail[3], detail[0], detail[1]))
            if sv:
                sameverse += 1
                lines = ["coincident span %d chars < %d (R-0803-497(4)): the context "
                         "DIVERGES, so the same words of scripture were quoted "
                         "independently%s" % (span, ABSOLUTE_REAL, ext)]
                # A run may be BOTH test-cleared and separately ruled. Say so, rather
                # than letting the ruling go unmentioned: the allowlist is consulted
                # only when the tests would fail, so a ruled run that the tests clear
                # would otherwise look unruled -- and its entry would look stale.
                if h in allow:
                    ruled += 1
                    lines.append("ALSO RULED COINCIDENT and allowlisted by handle; the "
                                 "exemption is not needed at this corpus, and stands")
                emit("INNOCENT-SAME-VERSE", lines)
                continue
            if h in allow:
                allowed += 1
                emit("ALLOWLISTED", ["ruled coincident, exempt by handle; coincident "
                                     "span %d chars%s" % (span, ext), allow[h]])
                continue
            leaks += 1
            emit("REAL LEAK", ["absent from every public counterpart%s; coincident span "
                               "%d chars >= %d%s"
                               % ("" if where is None else " (paired: %s)" % where,
                                  span, ABSOLUTE_REAL, ext)])

    tally = ("%d real leak(s), %d shared-text run(s), %d same-verse run(s) (%d of them "
             "also ruled coincident), %d allowlisted, %d of %d file(s) "
             "unreadable-and-skipped"
             % (leaks, shared, sameverse, ruled, allowed, skipped, len(args)))
    if not gate:
        print()
        print("VERDICT: %s -- %s" % ("FAILED" if leaks else "PASSED", tally))
        return 1 if leaks else 0

    # Gate mode. A report-only lane can never move the exit code, and must never print
    # the token FAIL either: check.sh's own log is tallied with a FAIL/OK grep, so the
    # word alone would have added a phantom failure to every future gate count.
    if report_only:
        # Loci are deliberately NOT printed for a report-only lane: these are Cowork's
        # review records, they are not edited, and a per-run list here would read as a
        # work queue against files this gate has no business changing.
        print("   NOTE %s — report-only lane, cannot fail the gate and is never "
              "edited: %s" % (label, tally))
        print("        %s" % header)
        return 0
    print("   %s %s — %s" % ("FAIL" if leaks else "OK  ", label, tally))
    print("        %s" % header)
    for ln in shown:
        print(ln)
    return 1 if leaks else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

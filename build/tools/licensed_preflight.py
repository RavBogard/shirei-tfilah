# -*- coding: utf-8 -*-
"""LICENSED PRE-FLIGHT, whole-literal mode -- NO LONGER THE BAR (R-0803-494(3)).

READ THIS BEFORE TRUSTING A PASS FROM THIS SCRIPT.

It harvests every quoted string literal of >= MINLEN characters from the licensed files and
reports any candidate that contains one ENTIRE. That answers "did a literal get copied?"
It does NOT answer "did any RUN of licensed prose get quoted?" -- and the second question is
the one that matters for a pasted log, because check.sh's footnote-tail gate quotes a
paragraph's OPENING WORDS, which start partway through a literal.

On 2026-08-20 this script returned a correct `PASSED -- 0 hits` on a tracked file that
carried 55 characters of a licensed translation. That is the R-0803-494(3) finding, and the
reason `preflight_substr.py` + `classify_runs.py` were adopted as the standing pair. This
script is kept and still runs on every commit -- it is not deleted, and its whole-literal
report is a useful second view -- but classify_runs.py is the instrument that can FAIL the
gate. A pass here is not a clearance.

Rule, unchanged: ANCHORS YES, TEXT NEVER. A tracked file (or a log pasted into a return) may
name a licensed file and a line number; it may never carry the licensed words. This script
never prints a licensed string -- it reports the licensed side as file:line only.

usage: python build/tools/licensed_preflight.py <file> [<file> ...]
exit 0 = PASSED, 1 = hits found (do not commit), 2 = a licensed source is missing
"""
import io
import os
import re
import sys

if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

LICENSED = [
    "build/typst/content/shared/mi-shebeirach-local.typ",
    "build/typst/content/shared/mi-shebeirach-verses-local.typ",
    "build/typst/content/rosh-hashanah/reading-translations-local.typ",
]
MINLEN = 24
STR = re.compile(r'"([^"\\]{%d,})"' % MINLEN)
# A machine path is not licensed text. `#include "mi-shebeirach-verses-local.typ"` is 30
# characters of file NAME, and matching it made the pre-flight fail on any document that
# merely cites the file -- which is precisely the "anchors yes" half of the rule. Skip
# them, and skip the import/include lines they live on.
PATHY = re.compile(r'^[\w./-]+\.(typ|json|py|sh|md|pdf)$')
MACHINE_LINE = re.compile(r'^\s*#?(include|import)\b')


def _abs(path):
    return path if os.path.isabs(path) else os.path.join(ROOT, path)


def harvest():
    """(needle, source_file, source_line) for every long literal in the licensed set."""
    out = []
    missing = []
    for p in LICENSED:
        if not os.path.exists(_abs(p)):
            missing.append(p)
            continue
        with io.open(_abs(p), encoding="utf-8", newline="") as f:
            for ln, line in enumerate(f, 1):
                if MACHINE_LINE.match(line):
                    continue
                for m in STR.finditer(line):
                    s = m.group(1).strip()
                    if len(s) >= MINLEN and not PATHY.match(s):
                        out.append((s, p, ln))
    return out, missing


def main():
    cands = sys.argv[1:]
    if not cands:
        print("no candidates given")
        return 2
    needles, missing = harvest()
    if missing:
        # Not a failure: the licensed files are gitignored and absent in the public lane
        # and in CI. Say so loudly rather than reporting a clean pass on an empty corpus.
        print("licensed sources absent from this lane (%d of %d) -- nothing to scan against:"
              % (len(missing), len(LICENSED)))
        for p in missing:
            print("   %s" % p)
        if len(missing) == len(LICENSED):
            print("VERDICT: SKIPPED -- no licensed corpus on this machine")
            return 0
    print("licensed corpus: %d literals >= %d chars, from %d files"
          % (len(needles), MINLEN, len(LICENSED) - len(missing)))
    hits = 0
    for c in cands:
        if not os.path.exists(_abs(c)):
            print("  %-58s SKIP (absent)" % c)
            continue
        try:
            body = io.open(_abs(c), encoding="utf-8", newline="").read()
        except UnicodeDecodeError:
            print("  %-58s SKIP (not utf-8 text)" % c)
            continue
        found = [(src, ln) for (needle, src, ln) in needles if needle in body]
        if found:
            hits += len(found)
            print("  %-58s *** %d HIT(S) ***" % (c, len(found)))
            for src, ln in found[:12]:
                print("        carries the licensed literal at %s:%d" % (src, ln))
        else:
            print("  %-58s clean" % c)
    print("VERDICT: %s" % ("PASSED -- 0 hits (whole-literal mode; NOT the bar -- see "
                           "classify_runs.py)" if hits == 0
                           else "FAILED -- %d hit(s)" % hits))
    return 1 if hits else 0


if __name__ == "__main__":
    sys.exit(main())

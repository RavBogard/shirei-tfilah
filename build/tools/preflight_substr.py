# -*- coding: utf-8 -*-
"""SUBSTRING licensed pre-flight -- half one of the paired instrument adopted standing by
R-0803-494(3).

WHY THIS EXISTS, and why the whole-literal scan is no longer the bar
-------------------------------------------------------------------
The older whole-literal pre-flight harvests string literals of >= 24 chars from the licensed
`-local` files and matches them ENTIRE. That answers "did a literal get copied?" It does NOT
answer "did any RUN of licensed prose get quoted?" -- which is exactly what a pasted gate log
does: `check.sh`'s footnote-tail gate quotes a paragraph's opening words, starting partway
through a literal. So the whole-literal scan returned a correct `PASSED -- 0 hits` on a tracked
file that carried 55 characters of a licensed translation (the R-0803-494(3) finding).

This half slides a WINDOW over every licensed literal and looks for any window in the candidate.
Window 24 chars, matching the older scan's literal threshold, so the two modes are comparable.
Whitespace is normalized on both sides before matching: a log wraps and re-indents, and a
fragment that survives re-wrapping is still the same fragment.

This half ALONE over-reports. Licensed files share text with their own public counterparts (the
classical Mi Shebeirach formula is in both the licensed setting and the public placeholder), so a
window hit is not yet a leak. Half two -- `classify_runs.py` -- is what separates SHARED TEXT
from a REAL LEAK, and it is the one wired as the gate. Running this half alone and treating its
runs as leaks would have cried wolf on three of four runs in the finding that produced it.

ANCHORS YES, TEXT NEVER. Every report is file:line, offsets and lengths. No licensed character
is ever printed, and none is ever written into a fixture.

usage: python build/tools/preflight_substr.py <file> [<file> ...] [--window N]
       exit 1 if any window run is found (unclassified -- see classify_runs.py for the gate)
"""
import io
import os
import re
import sys

if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

# The licensed set. Kept as a literal list, not a glob: a glob would silently stop covering a
# file that gets renamed, and this list is the thing that must not quietly shrink.
LICENSED = [
    "build/typst/content/rosh-hashanah/reading-translations-local.typ",
    "build/typst/content/shared/mi-shebeirach-local.typ",
    "build/typst/content/shared/mi-shebeirach-verses-local.typ",
]

WINDOW = 24
LIT = re.compile(r'"((?:[^"\\\n]|\\.){24,})"')
# a literal that is just a path is structure, not prose -- it would match every include line
PATHY = re.compile(r'^[\w./-]+\.(typ|json|py|sh|md|pdf)$')


def norm(text):
    """Collapse every whitespace run to one space, so re-wrapping cannot hide a fragment."""
    return re.sub(r"\s+", " ", text)


def read(path):
    p = path if os.path.isabs(path) else os.path.join(ROOT, path)
    return io.open(p, encoding="utf-8", newline="").read()


def literals(path):
    """Every prose literal >= 24 chars in a licensed file, as (line, normalized text)."""
    src = read(path)
    out = []
    for m in LIT.finditer(src):
        text = m.group(1)
        if PATHY.match(text.strip()):
            continue
        out.append((src[:m.start()].count("\n") + 1, norm(text)))
    return out


def corpus(window=WINDOW, licensed=None):
    """Map every distinct window of every licensed literal back to one source (path, line).

    Returns (windows, n_literals, n_files_present).
    """
    lits = []
    present = 0
    for path in (licensed or LICENSED):
        try:
            found = literals(path)
        except IOError:
            continue  # a licensed file absent from this lane is normal, not a failure
        present += 1
        for line, text in found:
            lits.append((path, line, text))
    windows = {}
    for path, line, text in lits:
        for i in range(0, max(1, len(text) - window + 1)):
            windows.setdefault(text[i:i + window], (path, line))
    return windows, len(lits), present


def scan(candidate, windows, window=WINDOW):
    """Every maximal run of consecutive licensed windows in one candidate file.

    Returns [(start, end, (src_path, src_line))] in normalized-character offsets.
    """
    body = norm(read(candidate))
    hits = []
    for i in range(0, max(1, len(body) - window + 1)):
        w = body[i:i + window]
        if w in windows:
            hits.append((i, windows[w]))
    runs = []
    for pos, src in hits:
        if runs and pos <= runs[-1][1] + 1 and runs[-1][2] == src:
            runs[-1][1] = pos
        else:
            runs.append([pos, pos, src])
    return [(a, b + window, src) for a, b, src in runs]


def arglist(argv):
    """Candidate paths from argv, and/or from a --from listfile (one path per line).

    The listfile exists because a whole-corpus scan is ~800 paths, and Windows refuses a
    command line that long -- so check.sh passes a file, not an argument vector.
    """
    args = [a for a in argv if not a.startswith("--")]
    if "--from" in argv:
        lf = argv[argv.index("--from") + 1]
        if lf in args:
            args.remove(lf)
        with io.open(lf, encoding="utf-8") as fh:
            args += [ln.strip() for ln in fh if ln.strip()]
    if "--window" in argv:
        w = argv[argv.index("--window") + 1]
        if w in args:
            args.remove(w)
    return args


def main(argv):
    args = arglist(argv)
    window = WINDOW
    if "--window" in argv:
        window = int(argv[argv.index("--window") + 1])
    if not args:
        print(__doc__)
        return 2

    windows, n_lits, n_files = corpus(window)
    print("licensed corpus: %d literals >= %d chars, from %d files; window %d"
          % (n_lits, window, n_files, window))
    print("distinct %d-char windows: %d" % (window, len(windows)))

    total = 0
    for cand in args:
        runs = scan(cand, windows, window)
        if runs:
            print("  %-58s %d RUN(S)" % (cand, len(runs)))
            for a, b, (p, ln) in runs:
                print("        chars %d..%d (%d chars) <- %s:%d" % (a, b, b - a, p, ln))
        else:
            print("  %-58s clean" % cand)
        total += len(runs)

    print("VERDICT: %s -- %d run(s) (UNCLASSIFIED; classify_runs.py is the gate)"
          % ("FAILED" if total else "PASSED", total))
    return 1 if total else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

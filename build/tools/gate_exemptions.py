#!/usr/bin/env python3
"""gate_exemptions.py — declared exemptions for build/check.sh's failure population.

    python3 build/tools/gate_exemptions.py --log <check.sh's own tee'd log>
    python3 build/tools/gate_exemptions.py --self-test

WHY THIS EXISTS (audit Wave 2, item g). `check.sh` exited 1 as its NORMAL state: a
standing population of failure lines that nobody intended to fix this week, and every
lane read the *membership* of that list rather than the exit code. An exit code that is
always 1 carries no information, so CI's red/green carried none either, and a genuinely
new failure arrived into a list that was already red.

The rule this restores: **the exit code reflects the UNEXEMPTED failure population.**
A standing failure is either fixed or written down here with a ruling id and a sentence
saying why it is accepted. An entry with no ruling id is not an exemption and this tool
refuses the whole file for it.

HOW IT MATCHES. By the FULL TEXT of the failure line, whitespace-normalised, not by the
check's name. `FAIL severance[shabbat-maariv] S/translation-severance — 3 pair(s)` is a
different line from the same check reporting 4 pairs, and a different line again from
the same check firing on another volume. That is the point: an exemption is a ruling
about one measured fact, and when the fact changes the ruling has to be looked at again.
A `regex: true` entry is available for a line that legitimately carries a varying number,
and it must still say why the variation is acceptable.

WHAT IT PRINTS. One `exempt` row per matched line, naming the ruling; a NOTE for any
declared exemption that matched nothing in this run (a stale exemption is a lie that
prints green); and a machine-readable `RESIDUAL=<n>` as its last line, which is what
check.sh's exit code is built from.

The tokens FAIL and OK are load-bearing elsewhere: check.sh's own output is tallied with
a `FAIL`/`OK` grep (R-0803-508(1)), so this tool prints neither, except for the one case
where it means it — a malformed exemptions file, which is a real failure of this gate.
"""
import argparse
import json
import os
import re
import sys
import tempfile

# The same convention check.sh's tally uses: the token FAIL at a line start or after
# whitespace. Kept identical on purpose — two different notions of "a failure line"
# is the bug this whole mechanism exists to prevent.
FAIL_RE = re.compile(r"(^|\s)FAIL")

REQUIRED = ("id", "line", "ruling", "why")
RULING_RE = re.compile(r"^R-\d{4}-[A-Za-z0-9-]+$")


def norm(s):
    """Whitespace-normalised line text: leading/trailing space and internal runs
    collapse, because a failure line's indentation is layout, not identity."""
    return " ".join(s.split())


def load(path):
    """Read the exemptions file. Returns (entries, problems)."""
    problems = []
    if not os.path.exists(path):
        return [], problems
    try:
        with open(path, encoding="utf-8") as fh:
            doc = json.load(fh)
    except (OSError, ValueError) as exc:
        return [], ["exemptions file will not parse: %s" % exc]
    entries = doc.get("exemptions")
    if not isinstance(entries, list):
        return [], ["exemptions file has no `exemptions` list"]
    seen = set()
    for i, e in enumerate(entries):
        where = e.get("id") or "entry %d" % i
        if not isinstance(e, dict):
            problems.append("%s is not an object" % where)
            continue
        for k in REQUIRED:
            if not e.get(k) or not str(e[k]).strip():
                problems.append("%s has no `%s` — an entry with no %s is not an exemption"
                                % (where, k, "ruling id" if k == "ruling" else k))
        rid = str(e.get("ruling", ""))
        if rid and not RULING_RE.match(rid):
            problems.append("%s names %r, which is not a ruling id of the form R-MMDD-topic-n"
                            % (where, rid))
        if e.get("id") in seen:
            problems.append("%s is declared twice" % where)
        seen.add(e.get("id"))
        if e.get("regex") and not str(e.get("whyRegex", "")).strip():
            problems.append("%s matches by regex but does not say in `whyRegex` what varies"
                            % where)
    return entries, problems


def classify(log_lines, entries):
    """Split the log's failure lines into (exempted, residual) and record which
    declared exemptions fired."""
    exempted, residual = [], []
    fired = {}
    for raw in log_lines:
        if not FAIL_RE.search(raw):
            continue
        line = norm(raw)
        hit = None
        for e in entries:
            pat = norm(str(e["line"]))
            if e.get("regex"):
                if re.search(pat, line):
                    hit = e
                    break
            elif pat == line:
                hit = e
                break
        if hit is None:
            residual.append(line)
        else:
            exempted.append((hit, line))
            fired[hit["id"]] = fired.get(hit["id"], 0) + 1
    return exempted, residual, fired


def report(log_lines, entries, problems, out=sys.stdout):
    """Print the section check.sh shows, return the residual count."""
    if problems:
        for p in problems:
            out.write("   FAIL gate/exemptions — %s\n" % p)
        out.write("        The exemptions file is refused whole: a half-declared exemption\n")
        out.write("        is worse than none, because it prints green.\n")
        # A refused file exempts nothing: every failure line stands.
        entries = []

    exempted, residual, fired = classify(log_lines, entries)

    if not entries and not problems:
        out.write("   no declared exemptions; every failure line counts\n")
    for e, line in exempted:
        # THE ECHOED LINE HAS ITS `FAIL` TOKEN REMOVED, and that is load-bearing rather
        # than cosmetic. check.sh's own output is tallied downstream with the same
        # `FAIL`/`OK` grep this tool uses (R-0803-508(1)), and this report is part of
        # that output -- so echoing eighteen exempted lines verbatim would add eighteen
        # phantom failures to every count anyone takes of a run. Measured the moment it
        # was written: re-reading a complete gate log that contained this section
        # counted 37 failure lines where the run had 19.
        out.write("   exempt  %s  %s\n" % (e["ruling"], FAIL_RE.sub(" ", line, count=1).strip()))
    for e in entries:
        if not fired.get(e["id"]):
            out.write("   NOTE gate/exemptions — %s (%s) matched nothing in this run.\n"
                      % (e["id"], e["ruling"]))
            out.write("        Either the failure it accepted is gone — delete the entry — or\n")
            out.write("        the line's text changed and the ruling needs looking at again.\n")
    out.write("   %d exempted, %d residual failure line(s)\n" % (len(exempted), len(residual)))
    out.write("RESIDUAL=%d\n" % (len(residual) + (1 if problems else 0)))
    return len(residual) + (1 if problems else 0)


# --------------------------------------------------------------------------- self-test
# The failing case, seen to fire. Each case asserts the residual count this tool
# reports, because that number IS check.sh's exit code.
SELF_TEST = [
    # (name, log lines, exemptions doc, expected residual)
    ("no failures, no exemptions",
     ["   OK something — fine"], {"exemptions": []}, 0),
    ("one failure, no exemptions",
     ["   FAIL lexicon — 1 locus"], {"exemptions": []}, 1),
    ("one failure, exempted by its exact text",
     ["   FAIL lexicon — 1 locus"],
     {"exemptions": [{"id": "lexicon", "line": "FAIL lexicon — 1 locus",
                      "ruling": "R-0920-code-1", "why": "ruled"}]}, 0),
    ("the same check failing differently is NOT exempted",
     ["   FAIL lexicon — 2 loci"],
     {"exemptions": [{"id": "lexicon", "line": "FAIL lexicon — 1 locus",
                      "ruling": "R-0920-code-1", "why": "ruled"}]}, 1),
    ("a NEW failure beside an exempted one still counts",
     ["   FAIL lexicon — 1 locus", "   FAIL tofu/box — 3 boxes"],
     {"exemptions": [{"id": "lexicon", "line": "FAIL lexicon — 1 locus",
                      "ruling": "R-0920-code-1", "why": "ruled"}]}, 1),
    ("indentation is not identity",
     ["FAIL lexicon — 1 locus"],
     {"exemptions": [{"id": "lexicon", "line": "   FAIL   lexicon  —  1 locus",
                      "ruling": "R-0920-code-1", "why": "ruled"}]}, 0),
    ("an entry with no ruling id refuses the whole file",
     ["   FAIL lexicon — 1 locus"],
     {"exemptions": [{"id": "lexicon", "line": "FAIL lexicon — 1 locus", "why": "ruled"}]}, 2),
    ("a ruling id of the wrong shape refuses the whole file",
     ["   FAIL lexicon — 1 locus"],
     {"exemptions": [{"id": "lexicon", "line": "FAIL lexicon — 1 locus",
                      "ruling": "because I said so", "why": "ruled"}]}, 2),
    ("a regex entry with no whyRegex refuses the whole file",
     ["   FAIL severance[x] — 3 pair(s)"],
     {"exemptions": [{"id": "sev", "line": r"FAIL severance\[x\] — \d+ pair\(s\)",
                      "regex": True, "ruling": "R-0920-code-1", "why": "ruled"}]}, 2),
    ("a regex entry that says what varies matches",
     ["   FAIL severance[x] — 3 pair(s)"],
     {"exemptions": [{"id": "sev", "line": r"FAIL severance\[x\] — \d+ pair\(s\)",
                      "regex": True, "whyRegex": "the pair count moves with the corpus",
                      "ruling": "R-0920-code-1", "why": "ruled"}]}, 0),
    ("a line that only contains the word failure is not a failure line",
     ["   exit 0  (0 failure line(s), 9 passing line(s))"], {"exemptions": []}, 0),
]


def self_test():
    import io
    bad = 0
    for name, lines, doc, want in SELF_TEST:
        with tempfile.NamedTemporaryFile("w", suffix=".json", delete=False,
                                         encoding="utf-8") as fh:
            json.dump(doc, fh)
            path = fh.name
        try:
            entries, problems = load(path)
            got = report(lines, entries, problems, out=io.StringIO())
        finally:
            os.unlink(path)
        mark = "ok  " if got == want else "BAD "
        if got != want:
            bad += 1
        print("   %s %-55s residual %d (expected %d)" % (mark, name, got, want))
    print("   %d case(s), %d wrong" % (len(SELF_TEST), bad))
    return 1 if bad else 0


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--log", help="check.sh's own tee'd output")
    ap.add_argument("--exemptions", default=None,
                    help="default: tests/gate-exemptions.json beside build/")
    ap.add_argument("--self-test", action="store_true")
    a = ap.parse_args()

    if a.self_test:
        return self_test()

    if not a.log:
        ap.error("--log is required (or --self-test)")
    path = a.exemptions
    if path is None:
        path = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                            os.pardir, "tests", "gate-exemptions.json")
    with open(a.log, encoding="utf-8", errors="replace") as fh:
        lines = fh.read().splitlines()
    entries, problems = load(path)
    report(lines, entries, problems)
    return 0


if __name__ == "__main__":
    sys.exit(main())

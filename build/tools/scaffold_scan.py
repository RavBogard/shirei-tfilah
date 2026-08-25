#!/usr/bin/env python3
"""scaffold_scan.py — MEMO-2 content gate: find scaffold language that PRINTS.

    python3 build/tools/scaffold_scan.py [--strict] [--root <content dir>]

A "scaffold" here is a unit whose page tells the reader the text is not there yet
("set from the Shacharit volume", "being sourced", "pending"). Those are honest
placeholders while a volume is drafted, but a book that still prints them is not
content-complete, and calling it a "proof candidate" would be false (MEMO-2,
2026-07-24).

Only PRINTED text counts. Source comments are stripped first: the repo is full of
`// verified-pending`, `// PLACEHOLDER — QS3`, and `// ⚠ CHECK` annotations that are
working notes, not page copy — matching them would drown the signal. Comment
stripping is quote-aware, so a `//` inside a Typst string still counts as content.

TWO detectors, because phrases alone under-report. Of the six scaffold units in
rosh-hashanah/shma-blessings.typ only three actually say "set from the Shacharit
volume"; the others just describe the prayer and print nothing. So the second, stronger
detector is structural: a `startprayer` unit whose BODY carries no Hebrew at all is a
scaffold, whatever its wording. Genuinely Hebrew-free units are allowlisted by id below,
each with its reason.

Exit 0 always in the default WARN mode. With --strict, exit 1 on any hit — flip the
gate to strict once the last scaffold is gone.
"""
import argparse
import os
import re
import sys

# Phrases that, printed on a page, mean "this text is not here yet".
PATTERNS = [
    r"from the Shacharit volume",
    r"being sourced",
    r"\bto be set\b",
    r"\bnot yet set\b",
    r"\bpending\b",
    r"\bplaceholder\b",
    r"\bTODO\b",
    r"\bFIXME\b",
]

# RH-1B-22 (Daniel, Wave 1B): a SECOND class, which the list above cannot catch.
# Not "this text is not here yet" but "this text is here and nobody ratified it" —
# plus internal apparatus that leaked into reader-facing prose. Wave 1B found
# internal ruling IDs, "Provisional —" headers and "Daniel's to ratify" flags
# printing at the davener. The tell is that these read as finished prose, which is
# exactly why they survived: a scaffold announces itself, an unratified line does
# not. Kept as its own list so the report can say which kind it found.
UNRATIFIED = [
    r"Provisional\s*[—–-]",
    r"should be confirmed",
    r"Daniel[’']s to ratify",
    r"\((?:SH|MM|MAAR|KID|HAV|TASH|MIN|RH)-[0-9]",
]

# Deliberate, permanent placeholders — not drafting scaffolds.
# mi-shebeirach-placeholder.typ IS the shipped public unit (the Friedman/Setel
# setting is licensed and absent by design), and its selector just includes it.
ALLOW_FILES = {
    "shared/mi-shebeirach-placeholder.typ",
    "shared/mi-shebeirach.typ",
    "mi-shebeirach-placeholder.typ",
    "mi-shebeirach.typ",
}

RX = re.compile("|".join(PATTERNS), re.IGNORECASE)
RX_UNRAT = re.compile("|".join(UNRATIFIED), re.IGNORECASE)
HEBREW = re.compile(r"[֐-׿]")

# Each pattern class must be provable, not merely present. This file already
# records the lesson (W2's gate note, line ~126): a green line that means "I
# scanned nothing" is worse than a red one. --selftest asserts every pattern
# still fires on a line it was written to catch, so a regex broken by a future
# edit surfaces as a failure instead of as silence.
SELFTEST = [
    (RX, "the shofar service is set from the Shacharit volume"),
    (RX, "English to be set at Wave 6"),
    (RX, "#eng(\"placeholder\")"),
    (RX_UNRAT, "Provisional — the wording below is a first pass"),
    (RX_UNRAT, "this rendering should be confirmed before print"),
    (RX_UNRAT, "flagged as Daniel’s to ratify"),
    (RX_UNRAT, "the seal follows the ruled form (SH-20)"),
    (RX_UNRAT, "per (RH-1B-14) the Name is capitalized"),
]
STARTPRAYER = re.compile(r"#(startprayer|submark)\s*\(")
# Lines that carry no printed content — only a conditional's own brackets.
BLOCK_SYNTAX = re.compile(r"^\s*(?:\]\s*(?:else\s*\[)?|#(?:if|else)\b[^\[]*\[)\s*$")

# Units that legitimately print no Hebrew — allowlisted with the reason, so the
# structural detector stays a real signal instead of a wall of known exceptions.
# Keyed by the unit's AR-3 id where it has one, else "file:title".
ALLOW_NO_HEBREW = {
    # (populate as genuine English-only units appear; see --list-no-hebrew)
}


def strip_comments(line):
    """Drop a trailing Typst // comment, ignoring // inside a double-quoted string."""
    in_str = False
    i = 0
    while i < len(line):
        ch = line[i]
        if ch == "\\" and in_str:
            i += 2
            continue
        if ch == '"':
            in_str = not in_str
        elif not in_str and ch == "/" and i + 1 < len(line) and line[i + 1] == "/":
            return line[:i]
        i += 1
    return line


def unit_blocks(path, text):
    """Yield (label, start_line, body_text) for each startprayer/submark unit."""
    lines = text.splitlines()
    starts = [i for i, l in enumerate(lines) if STARTPRAYER.search(strip_comments(l))]
    for k, i in enumerate(starts):
        end = starts[k + 1] if k + 1 < len(starts) else len(lines)
        head = "\n".join(lines[i:min(i + 4, end)])
        idm = re.search(r'id:\s*"([^"]+)"', head)
        titlem = re.search(r'#(?:startprayer|submark)\s*\(\s*"([^"]+)"', head)
        label = idm.group(1) if idm else "%s:%s" % (os.path.basename(path),
                                                   titlem.group(1) if titlem else "?")
        # body = everything after the startprayer call's own line(s)
        call = lines[i]
        depth = call.count("(") - call.count(")")
        j = i + 1
        while depth > 0 and j < end:
            depth += lines[j].count("(") - lines[j].count(")")
            j += 1
        body = "\n".join(strip_comments(l) for l in lines[j:end])
        # A unit head inside one branch of a conditional (MEMO-1 W3: Emet v'Yatziv is
        # its own unit in Shacharit and the head of Mi Chamocha in the machzor) is
        # followed immediately by its sibling branch's head, so this linear reader sees
        # an EMPTY body and would report a Hebrew-free unit that does not exist — and
        # swapping the two branches only moves the false positive to the other head.
        # A branch head is identifiable: its body is nothing but Typst block syntax.
        # A genuinely empty unit body (a real scaffold) has no such syntax, so it is
        # still reported.
        stripped = [l for l in body.splitlines() if l.strip()]
        if stripped and all(BLOCK_SYNTAX.match(l) for l in stripped):
            continue
        yield label, i + 1, body


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--strict", action="store_true", help="exit 1 on any hit")
    ap.add_argument("--root", default="typst/content")
    ap.add_argument("--list-no-hebrew", action="store_true",
                    help="list every Hebrew-free unit (for curating the allowlist)")
    ap.add_argument("--selftest", action="store_true",
                    help="prove every pattern class still fires; exit 1 if any is dead")
    args = ap.parse_args()

    if args.selftest:
        dead = [s for rx, s in SELFTEST if not rx.search(s)]
        if dead:
            print("   FAIL scaffold-scan/selftest — %d pattern(s) no longer fire:" % len(dead))
            for s in dead:
                print("            %r" % s)
            return 1
        print("   OK   scaffold-scan/selftest — all %d patterns fire" % len(SELFTEST))
        return 0

    # A green line that means "I scanned nothing" is worse than a red one: run from a
    # directory where the scan root does not exist and every check below trivially
    # passes. Refuse instead (found 2026-07-25, W2's gate note).
    if not os.path.isdir(args.root):
        print("   FAIL scaffold-scan — scan root %r does not exist (run from build/)" % args.root)
        return 2

    hits = []
    unrat = []
    nohebrew = []
    for dirpath, _dirs, files in os.walk(args.root):
        for fn in sorted(files):
            if not fn.endswith(".typ"):
                continue
            path = os.path.join(dirpath, fn).replace(os.sep, "/")
            rel = path[len(args.root):].lstrip("/")
            if rel in ALLOW_FILES or fn in ALLOW_FILES:
                continue
            text = open(path, encoding="utf-8").read()
            for n, line in enumerate(text.splitlines(), 1):
                body = strip_comments(line)
                m = RX.search(body)
                if m:
                    hits.append((rel, n, m.group(0), body.strip()[:96]))
                mu = RX_UNRAT.search(body)
                if mu:
                    unrat.append((rel, n, mu.group(0), body.strip()[:96]))
            for label, ln, body in unit_blocks(path, text):
                if HEBREW.search(body) or label in ALLOW_NO_HEBREW:
                    continue
                nohebrew.append((rel, ln, label))

    if args.list_no_hebrew:
        for rel, ln, label in nohebrew:
            print("%s:%d  %s" % (rel, ln, label))
        return 0

    any_hit = bool(hits or unrat or nohebrew)
    status = "FAIL" if (any_hit and args.strict) else ("WARN" if any_hit else "OK  ")
    if not any_hit:
        print("   OK   scaffold-scan — no printed scaffold or unratified language, "
              "every unit prints Hebrew")
        return 0

    if nohebrew:
        print("   %s scaffold-scan/structural — %d unit(s) print no Hebrew at all%s"
              % (status, len(nohebrew), "" if args.strict else " (warn-only)"))
        for rel, ln, label in nohebrew:
            print("            %s:%d  %s" % (rel, ln, label))

    if not hits and not unrat:
        return 1 if args.strict else 0

    # Two phrase classes, reported separately: "phrases" means the text is not here
    # yet; "unratified" (RH-1B-22) means it is here and reads finished but carries an
    # internal flag or ruling id. Conflating them would hide which problem you have.
    for kind, rows, blurb in (("phrases", hits, "printed scaffold line(s)"),
                              ("unratified", unrat, "unratified/internal line(s)")):
        if not rows:
            continue
        byfile = {}
        for rel, n, tok, excerpt in rows:
            byfile.setdefault(rel, []).append((n, tok, excerpt))
        print("   %s scaffold-scan/%s — %d %s in %d file(s)%s"
              % (status, kind, len(rows), blurb, len(byfile),
                 "" if args.strict else " (warn-only)"))
        for rel in sorted(byfile):
            print("          %s" % rel)
            for n, tok, excerpt in byfile[rel]:
                print("            %s:%d  [%s]  %s" % (rel, n, tok, excerpt))
    if not args.strict:
        print("          not a failure yet: MEMO-2 keeps this warn-only until the last")
        print("          scaffold is gone, then it flips to --strict. A book that prints")
        print("          any line above is NOT content-complete and NOT a proof candidate.")
        return 0
    return 1


if __name__ == "__main__":
    sys.exit(main())

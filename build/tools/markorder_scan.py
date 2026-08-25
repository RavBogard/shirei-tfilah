#!/usr/bin/env python3
"""markorder_scan.py — the Hebrew MARK-ORDER instrument (R-0803-502(4)). Stdlib only.

WHY THIS EXISTS. This corpus writes Hebrew points in one order and one order only: the
VOWEL first, then the dagesh, then the shin/sin dot. R-0803-502(4) recorded that as the
house convention off a measurement of the whole tree, and recorded why it matters: Sefaria
and most other sources serve the other order, so EVERY IMPORT needs the normalisation the
Hareini stanza got before it landed. Two spellings of the same word look identical on the
page and are different bytes, which is how a "byte-identical across recurrences" claim
quietly stops being true.

WHAT IT MEASURES, and the one label this tool corrects. R-0803-502(4) calls the
point-first order "Unicode-canonical". MEASURED with unicodedata, it is the opposite:
canonical ordering sorts combining marks by increasing combining class, and every Hebrew
vowel has a LOWER class than dagesh (21) or the shin/sin dots (24/25) --

    sheva 10 · hiriq 14 · tsere 15 · segol 16 · patah 17 · qamats 18 · holam 19 ·
    qubuts 20 · qamats qatan 18   |   DAGESH 21 · shin dot 24 · sin dot 25

-- so VOWEL-FIRST, the house order, IS the canonical order, and point-first is what NFC
would reorder. The ruling's operative definition is its parenthetical, not its label:
"dagesh/shin-dot before vowel", and that is exactly what this tool flags. Naming it
correctly also gives the check a stronger footing: the class it flags is the class Unicode
itself considers out of order, so the convention is not merely a house taste.

A CHECK, NEVER A PASS. F-19 stands: nothing here rewrites a byte, and there is no --fix.
The existing tree's occurrences are FROZEN in tests/markorder-baseline.json by identity --
file plus the exact cluster -- so the ruled population passes and anything NEWLY LANDED
fails. That is the ingestion boundary the ruling asked for: it does not ask the corpus to
change, it asks the next import to arrive in the house order.

usage:
  python build/tools/markorder_scan.py                          # census, exit 0
  python build/tools/markorder_scan.py --baseline tests/markorder-baseline.json
  python build/tools/markorder_scan.py --baseline ... --update   # re-freeze, ruled only
  python build/tools/markorder_scan.py --selftest                # prove both directions
"""
import io
import json
import os
import re
import sys
import unicodedata

LETTER = "א-ת"
POINTS = {"ּ": "dagesh", "ׁ": "shin dot", "ׂ": "sin dot"}
VOWELS = set("ְֱֲֳִֵֶַָ"
             "ׇֹֺֻ")
# every Hebrew combining mark, so a cluster is read whole rather than to the first vowel
MARK = re.compile("[֑-ׇֽֿׁׂׅׄ]")
CLUSTER = re.compile("[%s]([֑-ׇֽֿׁׂׅׄ]+)" % LETTER)


def offenders(text):
    """Clusters where a dagesh or shin/sin dot precedes a vowel. Returns [(cluster, point)]."""
    out = []
    for m in CLUSTER.finditer(text):
        marks = m.group(1)
        for i, ch in enumerate(marks):
            if ch in POINTS and any(v in VOWELS for v in marks[i + 1:]):
                out.append((m.group(0), POINTS[ch]))
                break
    return out


def house(text):
    """Clusters where a vowel precedes the dagesh/shin/sin dot -- the house order."""
    n = 0
    for m in CLUSTER.finditer(text):
        marks = m.group(1)
        for i, ch in enumerate(marks):
            if ch in VOWELS and any(p in POINTS for p in marks[i + 1:]):
                n += 1
                break
    return n


def walk(root):
    for dirpath, dirnames, files in os.walk(root):
        dirnames[:] = [d for d in dirnames if d not in ("__pycache__",)]
        for f in sorted(files):
            if f.endswith(".typ"):
                yield os.path.join(dirpath, f).replace("\\", "/")


def selftest():
    """Both directions, on scratch strings -- never on a file, so F-19 cannot be at issue."""
    base = "ב"                       # bet
    qamats, dagesh = "ָ", "ּ"
    ok = base + qamats + dagesh           # house / canonical: vowel first
    bad = base + dagesh + qamats          # point-first: what the ruling asks us to flag
    print("   selftest — house order  %-14r offenders %d (must be 0)"
          % (ok, len(offenders(ok))))
    print("   selftest — point-first  %-14r offenders %d (must be 1)"
          % (bad, len(offenders(bad))))
    print("   selftest — NFC agrees: house form is NFC-stable %s, point-first is %s"
          % (unicodedata.normalize("NFC", ok) == ok,
             "REORDERED by NFC" if unicodedata.normalize("NFC", bad) != bad else "stable"))
    assert len(offenders(ok)) == 0 and len(offenders(bad)) == 1
    assert unicodedata.normalize("NFC", bad) == ok, "NFC does not agree with the house order"
    print("   selftest — OK: the check fires on point-first and not on the house order")
    return 0


def main(argv):
    if "--selftest" in argv:
        return selftest()
    root = "typst"
    if "--root" in argv:
        root = argv[argv.index("--root") + 1]
    bl_path = argv[argv.index("--baseline") + 1] if "--baseline" in argv else ""
    update = "--update" in argv

    found, house_n, files_n = {}, 0, 0
    for p in walk(root):
        s = io.open(p, encoding="utf-8", newline="").read()
        files_n += 1
        house_n += house(s)
        for cluster, kind in offenders(s):
            found.setdefault(p, {}).setdefault(cluster, [0, kind])[0] += 1
    total = sum(c[0] for d in found.values() for c in d.values())

    if not bl_path:
        print("   REPORT markorder — %d file(s): %d cluster(s) in the HOUSE order "
              "(vowel first), %d point-first" % (files_n, house_n, total))
        for p in sorted(found):
            for cl in sorted(found[p]):
                n, kind = found[p][cl]
                print("          %-58s %s x%d  (%s before vowel)"
                      % (p, cl, n, kind))
        return 0

    if update:
        out = {"_comment": ("R-0803-502(4) — the FROZEN point-first population. The house "
                            "order is vowel-then-dagesh; these are the occurrences that "
                            "predate the check. F-19: they are recorded, never rewritten. "
                            "Anything not listed here is NEWLY LANDED and fails."),
               "_keyed_by": ("file plus the exact cluster, with a count. Not line numbers: "
                             "a line rots at the next edit and a cluster does not."),
               "_house_order_clusters_at_freeze": house_n,
               "population": {p: {cl: found[p][cl][0] for cl in sorted(found[p])}
                              for p in sorted(found)}}
        io.open(bl_path, "w", encoding="utf-8", newline="\n").write(
            json.dumps(out, ensure_ascii=False, indent=1) + "\n")
        print("   NOTE markorder — baseline re-frozen: %d point-first cluster(s) in %d file(s)"
              % (total, len(found)))
        return 0

    try:
        bl = json.load(io.open(bl_path, encoding="utf-8"))
    except FileNotFoundError:
        print("   FAIL markorder — no baseline at %s (run with --update once, deliberately)"
              % bl_path)
        return 1
    ruled = bl.get("population") or {}
    new = []
    for p in sorted(found):
        for cl in sorted(found[p]):
            n = found[p][cl][0]
            allowed = (ruled.get(p) or {}).get(cl, 0)
            if n > allowed:
                new.append((p, cl, n, allowed, found[p][cl][1]))
    if new:
        print("   FAIL markorder — %d NEWLY LANDED point-first cluster(s); the house order "
              "is vowel-then-dagesh (R-0803-502(4)). Re-order the import; do not add it here."
              % len(new))
        for p, cl, n, allowed, kind in new:
            print("          %-58s %s  found %d, ruled %d  (%s before vowel)"
                  % (p, cl, n, allowed, kind))
        return 1
    print("   OK   markorder — %d cluster(s) in the house order (vowel first); the %d "
          "point-first cluster(s) are the ruled population, unchanged (R-0803-502(4); a "
          "check, never a pass — F-19)" % (house_n, total))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

#!/usr/bin/env python3
"""Editorial-marker gate — internal vocabulary printing to the congregation.

WHY THIS EXISTS (R-0803-02, ruled 2026-08-03). Three separate loci were found printing
notes-to-self on real pages, by two different means, and NO review seat reading pages
caught any of them:

  * the Psalm 92 and Psalm 93 rail captions printed "(bracketed, Wave 5)" at machzor
    folios 93 and 94 -- a wave number, in the margin, for the congregation;
  * an Akedah rubric printed "The teaching layer holds three readings.";
  * the SHIPPED Shabbat-morning volume printed
    "[warning sign] CHECK license wording/version against LICENSE.md"
    ON ITS TITLE PAGE, directly under Daniel's name. That one surfaced only because
    Daniel happened to rule on copyright placement.

This is the same defect class as TOFU-1 and R-0802-4: a silent VISUAL defect that
reading does not catch, because the eye reads a caption for its sense and slides past
a parenthesis. The third gate in three days built for that reason.

WHY THE SCAN READS THE PDF AND NOT THE SOURCE. Printing is not a property of a string,
it is a property of where the string sits. `shacharit/frontmatter.typ` carries a
warning sign on line 5 inside a `//` comment, where it is a perfectly good note, and
carried one on line 31 inside the title-page content block, where it was a
catastrophe. A source grep sees both and cannot tell them apart; it would have to be
either taught to parse Typst or resigned to false positives, and a gate that cries
wolf gets switched off. So this reads the rendered text out of the PDF -- see
tools/pdftext.py for why that had to be written by hand (no poppler, no pypdf, and
`typst query "text"` is not possible: text is not locatable).

MATCHING IS WHITESPACE-BLIND, deliberately. Typst splits a printed line into several
show-text operations wherever kerning or a style change falls, so "teaching layer" can
arrive as "teach" + "ing layer". Every pattern is therefore matched against the page
with ALL whitespace removed, and every pattern here is written whitespace-free. This
is why the patterns look odd ("teachinglayer"): matching the pretty form would miss
the split, which is exactly the silent failure the gate exists to prevent.

THE PATTERN LIST IS A RULING, NOT A GUESS. R-0803-02 named the list, and it ships
STRICT rather than WARN because the question was retired BY MEASUREMENT, not by
asking: Cowork ran the census across all three rendered volumes and found five hits,
all five of them the three defects above, with ZERO false positives. Two refinements
came out of that data and are honoured here:

  * "Wave" must carry a digit ("Wave 5", not bare "Wave") -- bare "Wave" is clean
    today, but a psalm could print the word and the gate would block the book;
  * CHECK stays CASE-SENSITIVE, so ordinary prose "check" does not trip it.

Anything genuinely legitimate goes in tests/marker-allowlist.json with a ruling and a
date, on the xref-gate precedent -- and a stale entry is reported loudly but never
fails the build, because failing because somebody fixed the book is the wrong
incentive.

Usage:  python3 tools/marker_scan.py --slug <slug> [--pdf <path>] [--entry <typ>]
                                     [--allowlist tests/marker-allowlist.json]
                                     [--typst /tmp/typst-bin/typst] [--font-path fonts]
        (run from build/; prefers an already-compiled --pdf, else compiles --entry)

Exit 0 clean or fully allowlisted, 1 on a non-allowlisted printed marker,
2 if the PDF could not be produced or read (never "clean by failure to look").
"""
import argparse
import json
import os
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pdftext import pages_text, tight, loose, PdfShapeError   # noqa: E402

# (name, whitespace-free regex, flags). Names are what the report and the allowlist use.
PATTERNS = [
    ("warning-sign",  "⚠",         0),
    ("CHECK",         r"CHECK",         0),                 # case-sensitive, per the ruling
    ("TODO",          r"TODO",          0),
    ("FIXME",         r"FIXME",         0),
    ("XXX",           r"XXX",           0),
    ("wave-number",   r"wave[0-9]",     re.I),              # "Wave 5" -> "Wave5"
    ("teaching-layer", r"teachinglayer", re.I),
    ("placeholder",   r"placeholder",   re.I),
    ("scaffold",      r"scaffold",      re.I),
]


def compile_pdf(entry, typst, font_path, out):
    cmd = [typst, "compile"]
    if font_path:
        cmd += ["--font-path", font_path]
    cmd += [entry, out]
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode != 0:
        sys.stderr.write(r.stderr[-2000:] + "\n")
        return False
    return True


def context(page_loose, name, pat, flags, width=70):
    """A readable snippet around the hit, found in the SPACED text when possible.
    The match itself is located in whitespace-stripped text, so the pretty form may
    not contain it; fall back to saying so rather than inventing a quotation."""
    probe = pat.replace(r"[0-9]", "")
    m = re.search(re.escape(probe.replace("\\", "")), page_loose, flags) if probe else None
    if not m:
        m = re.search(pat.replace("teachinglayer", "teaching layer")
                         .replace("wave[0-9]", "Wave [0-9]"), page_loose, flags)
    if not m:
        return "(printed with internal spacing Typst split; see the page)"
    a = max(0, m.start() - width)
    b = min(len(page_loose), m.end() + width)
    return ("..." if a else "") + page_loose[a:b].strip() + ("..." if b < len(page_loose) else "")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--slug", required=True)
    ap.add_argument("--pdf")
    ap.add_argument("--entry")
    ap.add_argument("--typst", default="/tmp/typst-bin/typst")
    ap.add_argument("--font-path", default="fonts")
    ap.add_argument("--allowlist")
    ap.add_argument("--list", action="store_true",
                    help="print every hit and exit 0 (for probing, never for the gate)")
    a = ap.parse_args()

    pdf = a.pdf
    tmp = None
    if not (pdf and os.path.exists(pdf)):
        if not a.entry:
            print(f"   FAIL marker — no --pdf and no --entry for {a.slug}")
            return 2
        tmp = tempfile.NamedTemporaryFile(suffix=".pdf", delete=False)
        tmp.close()
        if not compile_pdf(a.entry, a.typst, a.font_path, tmp.name):
            print(f"   FAIL marker — {a.slug} did not compile; nothing was scanned")
            os.unlink(tmp.name)
            return 2
        pdf = tmp.name

    try:
        texts = pages_text(open(pdf, "rb").read())
    except (PdfShapeError, OSError) as e:
        print(f"   FAIL marker — could not read rendered text from {pdf}: {e}")
        return 2
    finally:
        if tmp:
            os.unlink(tmp.name)

    allowed = []
    if a.allowlist and os.path.exists(a.allowlist):
        try:
            allowed = json.load(open(a.allowlist, encoding="utf-8")).get(a.slug, [])
        except (ValueError, OSError) as e:
            print(f"   FAIL marker — unreadable allowlist {a.allowlist}: {e}")
            return 2
        # A malformed entry must not silently read as "nothing allowlisted", which would
        # look like a clean strict pass rather than a broken exception list.
        if not isinstance(allowed, list) or any(not isinstance(e, dict) for e in allowed):
            print(f"   FAIL marker — {a.allowlist}: '{a.slug}' must be a LIST of objects, "
                  f"each with a 'pattern'")
            return 2

    # Keyed on the PATTERN, not on the page. tests/xref-allowlist.json learned this the
    # hard way and says so in its own header: "folios are deliberately NOT part of the
    # key, since any reflow moves them." An entry may still pin `phys` when it really
    # means one specific page, but the default is page-independent so that an ordinary
    # reflow does not turn a ruled exception back into a build failure.
    def is_allowed(name, phys):
        for e in allowed:
            if e.get("pattern") != name:
                continue
            if "phys" in e and int(e["phys"]) != phys:
                continue
            return True
        return False

    hits, ok_listed, seen_keys = [], [], set()
    for i, t in enumerate(texts, 1):
        ts, tl = tight(t), loose(t)
        for name, pat, flags in PATTERNS:
            if re.search(pat, ts, flags):
                rec = (name, i, context(tl, name, pat, flags))
                seen_keys.add((name, i))
                (ok_listed if is_allowed(name, i) else hits).append(rec)

    npages = len(texts)
    if a.list:
        print(f"   marker/{a.slug} — {npages}pp scanned, {len(hits) + len(ok_listed)} hit(s)")
        for name, phys, ctx in hits + ok_listed:
            print(f"        phys {phys:<4} {name:<15} {ctx}")
        return 0

    if hits:
        print(f"   FAIL marker — {len(hits)} editorial marker(s) PRINT to the reader "
              f"({npages}pp scanned)")
        for name, phys, ctx in hits:
            print(f"        phys {phys:<4} {name:<15} {ctx}")
        return 1

    if ok_listed:
        print(f"   OK   marker — {len(ok_listed)} printed marker(s), all allowlisted "
              f"({npages}pp scanned)")
        for name, phys, ctx in ok_listed:
            print(f"        phys {phys:<4} {name:<15} {ctx}")
    else:
        print(f"   OK   marker — no editorial vocabulary reaches the reader "
              f"({npages}pp scanned)")

    seen_patterns = {n for n, _p in seen_keys}
    for e in allowed:
        if e.get("pattern") not in seen_patterns:
            print(f"        STALE allowlist entry no longer prints — delete it: "
                  f"{e.get('pattern')} ({e.get('ruling', 'no ruling')})")
    return 0


if __name__ == "__main__":
    sys.exit(main())

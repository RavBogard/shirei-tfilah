#!/usr/bin/env python3
"""overflow.py — ink that runs off the paper. Stdlib only (tools/pdfspans.py).

THE DEFECT THIS EXISTS FOR (found 2026-08-15, HANDOFF-CODE-WAVE2-RETURN §8.9; ruled a
mechanism fix at R-0803-324 and R-0803-332). ritual() places its gloss with `place()`,
deliberately layout-inert so a margin mark never reflows the body. R-0803-179 gave the
label a conditional width so it can never clip horizontally against the bleed tab.
NOTHING BOUNDED IT VERTICALLY. A nine-word gloss in a 7pt channel wraps to six or seven
lines, and with its mark anchored low on the page those lines simply continued past the
paper — three of them did, in the shipped machzor and morning book:

    machzor phys 173   "— aloud or in our hearts — and ask, together, for r'fuah sh'leimah"   to y=709.4
    machzor phys 248   "some step back, bow, and take leave"                                  to y=713.0
    morning phys  42   "some gather the four tzitzit here, to hold through the Sh'ma"          to y=718.5

No gate could see it. The ink gate measures whole-sheet coverage, so a few lines in the
bleed move it by nothing; the spread and feed gates read marks, not glyph boxes. The page
looked fine in every report and lost its last lines to the trimmer.

THE RULE, exactly as the return recorded it: a glyph FAILS if its bottom edge falls
below `reference box bottom - 12pt`, or if any part of it lies outside the reference box.
The reference box is the TrimBox where the PDF declares one (the press form, which floods
ink into a real bleed by design — PB-1) and the MediaBox otherwise (the reading form,
where the page edge IS the trim). One rule, both distribution forms, no special cases:
what is being asked is always "is this glyph inside the paper the reader will hold".

The 12pt band is not a safety margin invented here. It is the figure the three proof loci
were measured against on a 720pt page, and it is well below the footer: the running head
and folio sit at y 655-690, the body ends at 644.4 (bottom margin 1.05in), so nothing
this book prints on purpose comes within 12pt of the trim.

R-0803-407 (P2a) moved this out of the scratchpad and into the gate, on the vendored
reader — see tools/pdfspans.py for why that took a ruling.

usage:
  python3 tools/overflow.py <pdf> [<pdf> ...] [--allow-phys N,M] [--offset K]
exit 0 iff no glyph overflows on any page of any PDF given.
"""
import argparse
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pdfspans                                                     # noqa: E402

BAND = 12.0          # pt above the trim bottom that must stay clear
EDGE_EPS = 0.35      # a glyph box touching the edge is not over it (rounding, stroke join)


def scan_page(page, trimbox=None):
    """[(class, text, bbox)] for every offending glyph run on this page."""
    r = page.rect
    x0, y0, x1, y1 = trimbox if trimbox else (r.x0, r.y0, r.x1, r.y1)
    limit = y1 - BAND
    hits = []
    for b in page.get_text("dict")["blocks"]:
        for line in b.get("lines", []):
            for s in line["spans"]:
                if not s["text"].strip():
                    continue
                sx0, sy0, sx1, sy1 = s["bbox"]
                if sy1 > limit + EDGE_EPS:
                    hits.append(("below-band", s["text"], s["bbox"]))
                elif (sx0 < x0 - EDGE_EPS or sx1 > x1 + EDGE_EPS
                      or sy0 < y0 - EDGE_EPS):
                    hits.append(("outside-box", s["text"], s["bbox"]))
    return hits


def trimboxes(path):
    """phys -> TrimBox, for the press form. Read with pdftext's object layer, the same
    reader bleed_gate.py uses, so the two agree about what a TrimBox is."""
    from pdftext import _REF, _dict_get, _page_nums
    import re
    data = open(path, "rb").read()
    objs, pages = _page_nums(data)
    out = {}
    for i, pnum in enumerate(pages):
        pd = objs[pnum][0]
        tb = _dict_get(pd, "TrimBox")
        if tb:
            v = [float(x) for x in re.findall(rb"[-+0-9.]+", tb)]
            if len(v) == 4:
                # PDF y grows up; pdfspans reports top-left. Convert.
                mb = _dict_get(pd, "MediaBox")
                mv = [float(x) for x in re.findall(rb"[-+0-9.]+", mb)] if mb else [0, 0, 0, 0]
                h = mv[3] - mv[1]
                out[i + 1] = (v[0], h - v[3], v[2], h - v[1])
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("pdfs", nargs="+")
    # Keyed on PHYSICAL page, not folio, deliberately: physical is what a PDF page
    # unambiguously is, it is how the three proof loci were reported (machzor 173/248,
    # morning 42), and it needs no feed query to resolve. --offset only adds the folio to
    # the printed line for a human reading the report.
    ap.add_argument("--allow-phys", default="", help="comma-separated PHYSICAL page "
                    "numbers exempt by ruling")
    ap.add_argument("--offset", type=int, default=0, help="phys - folio, for display only")
    ap.add_argument("--verbose", action="store_true")
    args = ap.parse_args()
    allow = {int(x) for x in args.allow_phys.split(",") if x.strip()}
    rc = 0
    for path in args.pdfs:
        name = os.path.basename(path)
        tbs = trimboxes(path)
        doc = pdfspans.open(path)
        bad, exempt = [], []
        for i in range(len(doc)):
            page = doc[i]
            hits = scan_page(page, tbs.get(i + 1))
            if not hits:
                continue
            folio = i + 1 - args.offset
            (exempt if (i + 1) in allow else bad).append((i + 1, folio, hits))
        form = "press form (TrimBox)" if tbs else "reading form (MediaBox)"
        if bad:
            rc = 1
            print(f"   FAIL overflow — {name}: {len(bad)} page(s) print ink off the paper "
                  f"[{form}]:")
            for phys, folio, hits in bad:
                for cls, text, bb in hits[:3]:
                    print(f"          - phys {phys} (folio {folio}): {cls} — "
                          f"{text.strip()[:58]!r} to y={bb[3]:.1f} (limit "
                          f"{doc[phys-1].rect.y1 - BAND:.1f})")
                if len(hits) > 3:
                    print(f"            ... and {len(hits) - 3} more run(s) on this page")
        else:
            note = (f" ({len(exempt)} page(s) exempt by ruling: phys "
                    f"{sorted(p for p, _, _ in exempt)})" if exempt else "")
            print(f"   OK   overflow — {name}: {len(doc)}pp, no glyph within {BAND:g}pt of "
                  f"the trim and none outside it [{form}]{note}")
    return rc


if __name__ == "__main__":
    sys.exit(main())

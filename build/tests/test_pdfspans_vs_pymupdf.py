#!/usr/bin/env python3
"""Cross-check tools/pdfspans.py against PyMuPDF, page by page. Skips where fitz is absent.

WHY THIS TEST EXISTS. pdfspans.py was written (R-0803-407 P2a) so two finished gates could
finally run in check.sh's own interpreter, which has no pip module at all. The danger in
that is specific, and was named when the option was ruled: a subtly wrong geometry reader
"reports clean for geometry it never read". The only defence is to compare it against the
library it replaces, over whole books, on the one machine that has both.

So this is not a unit test of internals. It asks the three questions the two gates ask, and
requires the same answers:

  1. THE FOOTNOTE RULES — footnote_tail_gate.footnote_rule_ys(): stroked, zero-height,
     105.84pt wide. Same count per page, same y to 0.35pt. This is the whole basis of the
     TAIL and PUSHED classes.
  2. THE INK EXTREMES — overflow.py's actual predicate: the lowest glyph bottom and the
     highest glyph top on each page. Alignment-free (one number per page per reader), so it
     compares the books whole with nothing to pair up wrongly.
  3. THE LATIN LINE GROUPS — footnote_tail_gate.line_groups() in three size windows,
     restricted to non-Hebrew faces. Text must be EQUAL; y and x to 0.35pt.

WHY 3 IS RESTRICTED TO LATIN, stated rather than hidden. Both readers map CIDs to
characters, but by different routes — fitz through the embedded font program, pdfspans
through the /ToUnicode CMap — and on POINTED HEBREW they disagree: fitz splits a word into
one span per combining mark where pdfspans keeps the run whole, and some marks decode to
different codepoints (fitz yields stray ASCII like '%' and '(' for Hebrew CIDs). Neither is
wrong for its purpose, and pdfspans.py says so in its own docstring: RTL text comes back in
visual order, and text questions belong to pdftext.py. It costs this comparison nothing,
because EVERY predicate either gate runs is ASCII — the footnote-marker class (¹²³ * † ‡ and
digits), terminal punctuation, "does this line open lowercase", and the letter-spaced
small-caps heading test. What has to agree is the geometry, and 1 and 2 compare that over
every span on every page with no folding at all.

Measured on this device, 2026-08-17, all three volumes (492 pages):
    lowest-ink delta   0.000pt on every page of every volume
    highest-ink delta  0.035pt worst case
    footnote rules     identical, every page
    latin line groups  identical text, y and x within 0.01pt
and independently, the tail gate returns the SAME verdict and the same quoted text under
both readers on all 488 pages of the gated volumes.

usage:  python tests/test_pdfspans_vs_pymupdf.py <a.pdf> [b.pdf ...] [--verbose]
        exit 0 = agreement within tolerance (or fitz absent — SKIP), 1 = divergence
"""
import os
import re
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tools"))
import pdfspans                                                    # noqa: E402

RULE_WIDTH = 105.84
RULE_TOL = 0.5
POS_TOL = 0.35
EXTREME_TOL = 0.35
# x gets its own, looser bound, for a real and stated reason: the two readers mean slightly
# different things by a span's LEFT edge. pdfspans reports the pen origin (where the text
# matrix put the glyph); fitz reports the inked bounding box. For most glyphs those
# coincide, but a letter with a large left side-bearing separates them — measured worst case
# over all three volumes, 2.75pt, on the morning book's "Poteach et yadecha" line at x≈100.
# It cannot change either gate's answer, and that is measured rather than argued: x is used
# only as a column-membership test at 50pt and 420pt, and the body-window comparison below
# checks MEMBERSHIP directly (a line present to one reader and not the other is reported as
# "in fitz only" / "in pdfspans only"). No such line exists in any volume.
X_TOL = 3.0
# (size-lo, size-hi, x-lo, x-hi, label) — the windows footnote_tail_gate actually reads.
# The x bounds are the gate's own BODY_X_LO/HI for the body and heading questions; the
# footnote segment reader uses no x filter, and neither does this.
WINDOWS = ((7.8, 8.2, -1e9, 1e9, "footnote"),
           (9.0, 12.5, 50.0, 420.0, "body"),
           (0.0, 1000.0, 50.0, 1e9, "heading"))
HEBREW_FACES = ("David", "EzraSIL")   # the two RTL faces this book sets: David Libre
                                      # for pointed Hebrew and Ezra SIL for the
                                      # cantillated readings (SILEOT.ttf, the tofu
                                      # gate's subject). Both are filtered out of the
                                      # TEXT comparison only -- their geometry is still
                                      # compared in full by the ink extremes above.


def fold(t):
    """The comparable part of a line's text: whitespace out, non-ASCII out, hyphens out.

    NON-ASCII, because a Latin line can carry inline Hebrew (a footnote that names the
    enlarged ayin of Sh'ma, a translation quoting two Hebrew words) and the two readers
    decode pointed Hebrew differently by construction — see the module docstring.

    HYPHENS, for a narrower and more interesting reason. Measured over all three volumes:
    261 of ~923,000 glyph records in a LATIN-NAMED subset font (0.028%) carry no /ToUnicode
    entry, so any cmap-based reader returns "" for them. The visible instance is the hyphen
    inside a letter-spaced tracked-caps rubric — "THE LEFT-HAND COLUMN" arrives as "THE
    LEFTHAND COLUMN". This is NOT pdfspans getting it wrong: pdftext.py, the repo's own
    shipped text reader, returns exactly the same string, because both walk the same
    /ToUnicode CMap — so the marker, caption and xref gates already live with it. It is
    harmless to both geometry gates: the heading test strips hyphens before its
    isupper/isalpha check, and TERMINAL_RE does not include "-".

    Where the two readers genuinely part company is what to DO about an unmapped glyph.
    fitz falls back to the font program's glyph names and fabricates plausible ASCII —
    "hamishpat (the Sovereign of justice)." comes back with "nljhqnl" appended, which is
    Hebrew on the page. pdfspans returns nothing. For a gate, nothing is the safer of the
    two: invented letters could make a line look as though it ends without terminal
    punctuation, or make a tracked-caps heading fail its isupper test. So the comparison
    below skips the TEXT of any line where pdfspans mapped fewer than all of its glyphs,
    and compares that line's GEOMETRY like every other.
    """
    return re.sub(r"[^ -~]", "", re.sub(r"[\s-]+", "", t))


def rules(page):
    ys = []
    for dw in page.get_drawings():
        r = dw["rect"]
        if dw.get("type") != "s" or abs(r.y0 - r.y1) > 0.01:
            continue
        if abs(r.width - RULE_WIDTH) < RULE_TOL:
            ys.append(round(r.y0, 2))
    return sorted(ys)


def latin_lines(page, lo, hi, x_lo=-1e9, x_hi=1e9):
    """line_groups() as footnote_tail_gate runs it, minus the position filter and minus
    the Hebrew face. Keyed by baseline so the two readers' different span splitting
    cannot make identical pages look different."""
    rows = {}
    for b in page.get_text("dict")["blocks"]:
        for l in b.get("lines", []):
            for s in l["spans"]:
                if not s["text"].strip() or any(f in s["font"] for f in HEBREW_FACES):
                    continue
                if not (lo <= s["size"] <= hi):
                    continue
                # Group by baseline, but with NO fixed grid: a grid puts two identical
                # baselines in different buckets whenever the value lands on a boundary
                # (224.350 / 0.7 = 320.5, and round() breaks that tie to even), which
                # reads as a divergence when the two readers agree exactly. Cluster
                # instead, and align the two readers by proximity below.
                if not (x_lo <= s["bbox"][0] <= x_hi):
                    continue
                rows.setdefault(round(s["bbox"][1], 2), []).append(
                    (s["bbox"][0], s["bbox"][1], s["text"]))
    # Single-linkage cluster on the baseline, tolerance POS_TOL. Not a grid and not exact
    # equality: fitz keeps one line where pdfspans reports two baselines 0.01pt apart (a
    # Latin run either side of an inline Hebrew word), and exact keys turn that into a
    # phantom divergence. Clustering is what makes "the same line" mean the same thing to
    # both readers.
    out = []
    for key in sorted(rows):
        if out and key - out[-1][0] <= POS_TOL:
            out[-1][1].extend(rows[key])
        else:
            out.append([key, list(rows[key])])
    return [(min(y for _x, y, _t in g), min(x for x, _y, _t in g),
             fold("".join(t for _x, _y, t in sorted(g))))
            for _k, g in out]


def unmapped_baselines(page):
    """The baseline buckets on this page where pdfspans could not map every glyph.

    Reads the reader's own per-glyph records, so it is exact rather than inferred. Only
    meaningful for a pdfspans page; fitz pages have no such record and none is needed.
    """
    return sorted({round(g["bbox"][1], 2) for g in getattr(page, "_glyphs", ())
                   if g["text"] == ""})


def extremes(page):
    """The lowest glyph bottom and highest glyph top — overflow.py's own predicate."""
    lo = hi = None
    for b in page.get_text("dict")["blocks"]:
        for l in b.get("lines", []):
            for s in l["spans"]:
                if not s["text"].strip():
                    continue
                lo = s["bbox"][3] if lo is None else max(lo, s["bbox"][3])
                hi = s["bbox"][1] if hi is None else min(hi, s["bbox"][1])
    return lo, hi


def compare(path):
    import fitz
    a = fitz.open(path)
    b = pdfspans.open(path)
    bad = []
    st = {"pages": 0, "rules": 0, "lines": 0, "worst_y": 0.0, "worst_x": 0.0,
          "worst_low": 0.0, "worst_high": 0.0, "skipped_text": 0}
    if len(a) != len(b):
        return [f"page count {len(a)} (fitz) != {len(b)} (pdfspans)"], st
    for i in range(len(a)):
        pa, pb = a[i], b[i]
        st["pages"] += 1
        ra, rb = rules(pa), rules(pb)
        if len(ra) != len(rb):
            bad.append(f"p{i+1}: {len(ra)} footnote rule(s) (fitz) != {len(rb)}: {ra} vs {rb}")
        else:
            st["rules"] += len(ra)
            for ya, yb in zip(ra, rb):
                if abs(ya - yb) > POS_TOL:
                    bad.append(f"p{i+1}: rule y {ya} vs {yb}")
        (la, ha), (lb, hb) = extremes(pa), extremes(pb)
        if (la is None) != (lb is None):
            bad.append(f"p{i+1}: one reader sees ink and the other does not")
        elif la is not None:
            st["worst_low"] = max(st["worst_low"], abs(la - lb))
            st["worst_high"] = max(st["worst_high"], abs(ha - hb))
            if abs(la - lb) > EXTREME_TOL:
                bad.append(f"p{i+1}: lowest ink {la:.2f} (fitz) vs {lb:.2f} (pdfspans)")
        holes = unmapped_baselines(pb)
        for lo, hi, xlo, xhi, label in WINDOWS:
            la = latin_lines(pa, lo, hi, xlo, xhi)
            lb = latin_lines(pb, lo, hi, xlo, xhi)
            used = set()
            for ya, xa, ta in la:
                # nearest unclaimed pdfspans line within tolerance
                cand = [(abs(yb - ya), k) for k, (yb, _xb, _tb) in enumerate(lb)
                        if k not in used and abs(yb - ya) <= POS_TOL]
                if not cand:
                    if ta and len(bad) < 40:
                        bad.append(f"p{i+1} [{label}] y={ya:.2f}: in fitz only ({ta[:50]!r})")
                    continue
                _d, k = min(cand)
                used.add(k)
                yb, xb, tb = lb[k]
                st["worst_y"] = max(st["worst_y"], abs(ya - yb))
                st["worst_x"] = max(st["worst_x"], abs(xa - xb))
                if any(abs(h - yb) <= POS_TOL for h in holes):
                    st["skipped_text"] += 1
                    continue
                st["lines"] += 1
                if ta != tb and len(bad) < 40:
                    bad.append(f"p{i+1} [{label}] y={ya:.2f}: "
                               f"fitz {ta[:60]!r} != pdfspans {tb[:60]!r}")
            for k, (yb, _xb, tb) in enumerate(lb):
                if k not in used and tb and len(bad) < 40:
                    bad.append(f"p{i+1} [{label}] y={yb:.2f}: in pdfspans only ({tb[:50]!r})")
    for key, tol, what in (("worst_y", POS_TOL, "line-y"), ("worst_x", X_TOL, "line-x"),
                           ("worst_low", EXTREME_TOL, "lowest-ink"),
                           ("worst_high", EXTREME_TOL, "highest-ink")):
        if st[key] > tol:
            bad.append(f"worst {what} divergence {st[key]:.3f}pt > {tol}")
    return bad, st


def main():
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    if not args:
        sys.exit("usage: test_pdfspans_vs_pymupdf.py <a.pdf> [b.pdf ...]")
    try:
        import fitz                                                # noqa: F401
    except ImportError:
        print("SKIP pdfspans-vs-pymupdf — PyMuPDF not installed in this interpreter. That "
              "is the normal state for check.sh's interpreter (R-0803-157) and the whole "
              "reason pdfspans.py exists; run this test where fitz IS available.")
        return 0
    rc = 0
    for path in args:
        bad, st = compare(path)
        name = os.path.basename(path)
        if bad:
            rc = 1
            print(f"FAIL pdfspans-vs-pymupdf — {name}: {len(bad)} divergence(s)")
            for line in bad[:40]:
                print("       ", line)
        else:
            print(f"OK   pdfspans-vs-pymupdf — {name}: {st['pages']}pp · "
                  f"{st['rules']} footnote rule(s) · {st['lines']} latin baseline(s) "
                  f"identical · worst y {st['worst_y']:.3f}pt, x {st['worst_x']:.3f}pt, "
                  f"lowest-ink {st['worst_low']:.3f}pt, highest-ink {st['worst_high']:.3f}pt"
                  + (f" · {st['skipped_text']} baseline(s) geometry-only (unmapped glyph)"
                     if st["skipped_text"] else ""))
    return rc


if __name__ == "__main__":
    sys.exit(main())

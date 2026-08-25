#!/usr/bin/env python3
"""bleed_gate.py — PB-1's gate (R-0803-155). Stdlib only.

Every page of every press form must declare a 7x10 trim AND actually carry ink out to
the bleed edge.

The boxes alone are not enough. `BLEED` at book.typ:70 and the page-box half of the
mechanism are coupled: with BLEED=false and a bleed compile, the fore-edge tab would
stop AT the trim and leave 0.125in of bare parchment beyond it — a file that declares
bleed and has none, which is worse than no bleed at all (MZ-202's prediction). So this
gate checks three things per page, at vector precision, with no rasterisation:

  1. /MediaBox = 7.25 x 10.25 in, /BleedBox = /MediaBox, /TrimBox = the centred 7 x 10
     rectangle, no /ArtBox  (ISO 15930: TrimBox XOR ArtBox).
  2. the PARCH page flood covers the whole media box.
  3. every page that draws the fore-edge tab draws it from inside the trim, across the
     trim line, to the media edge.

WHY STDLIB (R-0803-02). `check.sh` runs this, and `check.sh` is stdlib-only and needs no
network; the interpreter it actually runs on has no `pip` module at all. The object
layer, the page-tree walk and the shape guards are tools/pdftext.py's — the repo's one
PDF reader, which marker_scan, lexicon_scan and apostrophe_census already stand on. What
is added here is a content-stream scanner for the four operator classes this gate needs
(q/Q/cm, the fill-colour operators, and `re`), written to the same contract as pdftext:
anything structural it does not recognise RAISES rather than quietly returning less than
the page holds. A gate that silently reads half a page reports "clean" for ink it never
looked at.

Usage:  python3 tools/bleed_gate.py <press.pdf> [more.pdf ...]
Exit 0 iff every page of every file passes. Prints one OK/FAIL line per file.
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pdftext import PdfShapeError, _REF, _dict_get, _page_nums     # noqa: E402

PT = 72.0
TRIM_W, TRIM_H = 7.0 * PT, 10.0 * PT
BLEEDW = 0.125 * PT
MEDIA = [0, 0, TRIM_W + 2 * BLEEDW, TRIM_H + 2 * BLEEDW]      # [0 0 522 738]
TRIM = [BLEEDW, BLEEDW, BLEEDW + TRIM_W, BLEEDW + TRIM_H]     # [9 9 513 729]
PARCH = (0.9843137, 0.96862745, 0.9372549)
TWID = (0.13333334, 0.16470589, 0.32941177)
TOL = 0.01
EPS = 0.02

_TOK = re.compile(rb"""(?P<num>[-+]?(?:\d+\.\d*|\.\d+|\d+))
                    | (?P<name>/[^\s/\[\]()<>{}]+)
                    | (?P<op>[A-Za-z'"][A-Za-z0-9*'"]*)
                    | (?P<arr>[\[\]])""", re.X)


def close(a, b, tol=TOL):
    return all(abs(x - y) <= tol for x, y in zip(a, b))


def box(dbytes, key):
    raw = _dict_get(dbytes, key)
    if raw is None:
        return None
    nums = re.findall(rb"[-+]?[0-9.]+", raw)
    return [float(x) for x in nums] if len(nums) == 4 else None


def mat_mul(m, n):
    a, b, c, d, e, f = m
    A, B, C, D, E, F = n
    return [a * A + b * C, a * B + b * D, c * A + d * C,
            c * B + d * D, e * A + f * C + E, e * B + f * D + F]


def apply_pt(m, x, y):
    a, b, c, d, e, f = m
    return (a * x + c * y + e, b * x + d * y + f)


def tokens(buf):
    """(operands, operator) pairs. Strings, hex strings and inline dicts are consumed
    and dropped — this gate never needs their values, only that they cannot be mistaken
    for numbers. An inline image (BI/ID/EI) carries raw binary that no tokenizer can walk
    safely, so it raises instead."""
    ops, i, n = [], 0, len(buf)
    while i < n:
        c = buf[i:i + 1]
        if c in b" \t\r\n":
            i += 1
            continue
        if c == b"%":                                   # comment to end of line
            j = buf.find(b"\n", i)
            i = n if j == -1 else j + 1
            continue
        if c == b"(":                                   # literal string
            depth, i = 0, i
            while i < n:
                ch = buf[i:i + 1]
                if ch == b"\\":
                    i += 2
                    continue
                if ch == b"(":
                    depth += 1
                elif ch == b")":
                    depth -= 1
                    if depth == 0:
                        i += 1
                        break
                i += 1
            else:
                raise PdfShapeError("unterminated literal string in content stream")
            ops.append(None)
            continue
        if buf[i:i + 2] == b"<<":                       # inline dict (BDC properties)
            depth = 0
            while i < n - 1:
                if buf[i:i + 2] == b"<<":
                    depth += 1
                    i += 2
                    continue
                if buf[i:i + 2] == b">>":
                    depth -= 1
                    i += 2
                    if depth == 0:
                        break
                    continue
                i += 1
            ops.append(None)
            continue
        if c == b"<":                                   # hex string
            j = buf.find(b">", i)
            if j == -1:
                raise PdfShapeError("unterminated hex string in content stream")
            i = j + 1
            ops.append(None)
            continue
        m = _TOK.match(buf, i)
        if not m:
            raise PdfShapeError(
                f"unparsable byte {buf[i:i+1]!r} at {i} in a content stream; this gate "
                f"models the operators Typst 0.13.1 emits and will not guess"
            )
        i = m.end()
        if m.group("op"):
            op = m.group("op")
            if op in (b"BI", b"ID"):
                raise PdfShapeError("inline image (BI/ID) in a content stream — "
                                    "this gate cannot walk raw inline image data")
            if op in (b"true", b"false", b"null"):
                ops.append(None)
                continue
            yield ops, op
            ops = []
        elif m.group("num"):
            ops.append(float(m.group("num")))
        else:
            ops.append(None)                            # /Name or [ or ]


def scan_page(content):
    """(flood_ok, tab_spans) for one page."""
    ctm = [1, 0, 0, 1, 0, 0]
    stack, color = [], None
    flood_ok, tab_spans = False, None
    for operands, op in tokens(content):
        if op == b"q":
            stack.append(list(ctm))
        elif op == b"Q" and stack:
            ctm = stack.pop()
        elif op == b"cm" and len(operands) >= 6:
            ctm = mat_mul([float(o) for o in operands[-6:]], ctm)
        elif op in (b"scn", b"sc", b"rg"):
            vals = [o for o in operands if isinstance(o, float)]
            color = tuple(vals) if len(vals) == len(operands) and vals else None
        elif op == b"re" and color is not None and len(operands) == 4 \
                and all(isinstance(o, float) for o in operands):
            x, y, w, h = operands
            xs = [apply_pt(ctm, px, py)[0] for px, py in
                  ((x, y), (x + w, y), (x, y + h), (x + w, y + h))]
            x0, x1 = min(xs), max(xs)
            if close(color, PARCH) and x1 - x0 >= MEDIA[2] - EPS:
                flood_ok = True
            elif close(color, TWID):
                if x0 <= MEDIA[0] + EPS and x1 >= TRIM[0] - EPS:
                    tab_spans = True
                elif x1 >= MEDIA[2] - EPS and x0 <= TRIM[2] + EPS:
                    tab_spans = True
                else:
                    tab_spans = False
    return flood_ok, tab_spans


def check(path):
    data = open(path, "rb").read()
    objs, page_nums = _page_nums(data)
    bad_box, bad_flood, bad_tab, tabbed = [], [], [], 0
    for i, num in enumerate(page_nums, start=1):
        d = objs[num][0]
        mb, bb, tb = box(d, "MediaBox"), box(d, "BleedBox"), box(d, "TrimBox")
        if (mb is None or not close(mb, MEDIA) or bb is None or not close(bb, MEDIA)
                or tb is None or not close(tb, TRIM)
                or _dict_get(d, "ArtBox") is not None):
            bad_box.append(i)
            continue
        cref = _dict_get(d, "Contents")
        chunks = []
        if cref is not None:
            for cn in (int(x) for x in _REF.findall(cref)):
                st = objs[cn][1]
                if st:
                    chunks.append(st)
        if not chunks:
            raise PdfShapeError(f"{path}: page {i} yielded no content stream")
        flood_ok, tab_spans = scan_page(b"\n".join(chunks))
        if not flood_ok:
            bad_flood.append(i)
        if tab_spans is True:
            tabbed += 1
        elif tab_spans is False:
            bad_tab.append(i)
    n = len(page_nums)
    ok = not (bad_box or bad_flood or bad_tab)
    name = path.split("/")[-1]
    if ok:
        print(f"   OK   bleed/boxes — {name}: {n}pp, TrimBox 7x10 centred on every page, "
              f"flood to the media box, tab reaches the bleed edge on {tabbed}pp")
    else:
        print(f"   FAIL bleed/boxes — {name}: {n}pp")
        if bad_box:
            print(f"        box geometry wrong or /ArtBox present on {len(bad_box)}pp: {bad_box[:12]}")
        if bad_flood:
            print(f"        page flood does not cover the media box on {len(bad_flood)}pp: {bad_flood[:12]}")
        if bad_tab:
            print(f"        fore-edge tab stops at the trim (BLEED off?) on {len(bad_tab)}pp: {bad_tab[:12]}")
    return ok


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    sys.exit(0 if all([check(p) for p in sys.argv[1:]]) else 1)

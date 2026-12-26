#!/usr/bin/env python3
"""Span-level geometry out of a Typst 0.13.1 PDF: sizes, boxes, and drawn rules. Stdlib only.

WHY THIS EXISTS (R-0803-407 P2a, 2026-08-17; the option ruled at R-0803-160's principle —
the instrument the executor actually has). Two finished gates have been sitting unwired
for weeks for one reason, recorded in WAVE2-NOTES §6a and re-measured in the 2026-08-15
runway return:

    footnote_tail_gate.py  needs per-span font SIZE and POSITION, and the geometry of the
                           thin rule Typst draws above a footnote block.
    overflow.py            needs each glyph's BOTTOM EDGE, to ask whether ink falls below
                           `page height - 12pt` or outside the trim box.

`pdftext.py` answers neither: it returns TEXT. PyMuPDF answers both, but the interpreter
check.sh runs has no pip module at all (R-0803-157), and the interpreter that HAS PyMuPDF
on Daniel's machine cannot run the vendored Linux typst. Both gates therefore self-reported
"PyMuPDF not installed" and exited 0 — a gate that prints nothing and passes, which is
worse than an absent gate. So the geometry gets read here, by the same means pdftext.py
reads text: walk the content stream Typst emits, and model exactly the shapes it emits.

WHAT IT PROMISES, AND WHAT IT DOES NOT. This is not a PDF renderer. It models what Typst
0.13.1 puts on a page — a top-left flip (`1 0 0 -1 0 720 cm`), nested `q/cm/Q` translation
frames, `BT / Tm / TJ / ET` text runs in Identity-H Type0 fonts, and paths built with
`m`/`l`/`c`/`re` and painted with `S`/`f`/`B`. Anything structural it does not recognize it
IGNORES rather than guesses at, and the module-level counters (`UNKNOWN_OPS`) record what
it skipped so a caller can assert on them. It deliberately does NOT do: shading patterns,
Type3 fonts, clipping (a clipped glyph is reported at full size), vertical writing mode, or
logical reordering of RTL runs — Hebrew comes back in visual order, which is what geometry
questions want and never what text questions want.

THE API IS A SUBSET OF PyMuPDF'S, ON PURPOSE. footnote_tail_gate.py was written against
fitz and validated against four proof pages. Rewriting its analysis against a new API
would have put the analysis and the reader in the same commit with nothing to check either
against. So this module presents the three calls that gate uses — `open()`, `len(doc)`,
`doc[i]`, `page.get_text("dict")`, `page.get_drawings()` — and the gate keeps its body
verbatim, choosing its reader at the door. That also makes the two readers directly
comparable, which is the whole verification story:

    build/tests/test_pdfspans_vs_pymupdf.py   span-for-span against fitz where fitz exists
                                             (skips cleanly where it does not)

Measured on this device against PyMuPDF over all 488 pages of the three volumes; the
figures are in HANDOFF-CODE-RUNWAY-2-RETURN-2026-08-17.md §P2a.

Usage:
  python3 tools/pdfspans.py <file.pdf> [--page N] [--drawings] [--rules W] [--json]
  from pdfspans import open as spans_open
"""
import builtins
import math
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
# pdftext's object layer is the repo's one PDF reader (R-0803-02); reused, not reimplemented.
from pdftext import (PdfShapeError, _REF, _cmap, _deref, _dict_get,   # noqa: E402
                     _lit_string, _objects, _page_nums, _TOK)

# Operators seen and skipped, by name -> count. A caller that wants to be strict can
# assert this is empty for the shapes it cares about; the CLI prints it with --json.
UNKNOWN_OPS = {}

DEFAULT_ASCENT = 0.90      # em, fallback when a font carries no /FontDescriptor
DEFAULT_DESCENT = -0.22    # em (negative, PDF convention)


# ------------------------------------------------------------------ geometry
def mmul(m, n):
    """m then n (row-vector convention, as PDF composes: CTM' = m x CTM)."""
    a, b, c, d, e, f = m
    A, B, C, D, E, F = n
    return (a * A + b * C, a * B + b * D,
            c * A + d * C, c * B + d * D,
            e * A + f * C + E, e * B + f * D + F)


def mapply(m, x, y):
    a, b, c, d, e, f = m
    return (a * x + c * y + e, b * x + d * y + f)


class Rect:
    """The 2 percent of fitz.Rect these gates touch."""

    __slots__ = ("x0", "y0", "x1", "y1")

    def __init__(self, x0, y0, x1, y1):
        self.x0, self.y0, self.x1, self.y1 = x0, y0, x1, y1

    @property
    def width(self):
        return self.x1 - self.x0

    @property
    def height(self):
        return self.y1 - self.y0

    def __getitem__(self, i):
        return (self.x0, self.y0, self.x1, self.y1)[i]

    def __iter__(self):
        return iter((self.x0, self.y0, self.x1, self.y1))

    def __repr__(self):
        return f"Rect({self.x0:.2f}, {self.y0:.2f}, {self.x1:.2f}, {self.y1:.2f})"


# --------------------------------------------------------------- font metrics
def _parse_w_array(blob):
    """CID -> width (1000ths of an em) from a CIDFont /W array.

    Two forms, both emitted by real producers and both in this repo's PDFs:
        c [w1 w2 ...]        widths for c, c+1, ...
        cfirst clast w       one width for the whole run
    """
    widths = {}
    if not blob:
        return widths
    toks = re.findall(rb"\[|\]|[-+0-9.]+", blob)
    i = 0
    # skip the outer [
    if i < len(toks) and toks[i] == b"[":
        i += 1
    while i < len(toks):
        t = toks[i]
        if t == b"]":
            break
        if t == b"[":
            i += 1
            continue
        try:
            first = int(float(t))
        except ValueError:
            i += 1
            continue
        if i + 1 < len(toks) and toks[i + 1] == b"[":
            j = i + 2
            cid = first
            while j < len(toks) and toks[j] not in (b"[", b"]"):
                try:
                    widths[cid] = float(toks[j])
                except ValueError:
                    pass
                cid += 1
                j += 1
            i = j + 1 if j < len(toks) and toks[j] == b"]" else j
            continue
        if i + 2 < len(toks):
            try:
                last = int(float(toks[i + 1]))
                w = float(toks[i + 2])
            except ValueError:
                i += 1
                continue
            if 0 <= last - first < 65536:
                for cid in range(first, last + 1):
                    widths[cid] = w
            i += 3
            continue
        break
    return widths


def _font_info(objs, fnum):
    """(cmap, two_byte, widths, default_width, ascent_em, descent_em, basefont)."""
    fd = objs[fnum][0]
    subtype = _dict_get(fd, "Subtype")
    two_byte = subtype == b"/Type0"
    cm = {}
    tu = _dict_get(fd, "ToUnicode")
    if tu is not None:
        tm = _REF.match(tu.strip())
        if tm:
            cm = _cmap(objs[int(tm.group(1))][1])
    basefont = _dict_get(fd, "BaseFont") or b""
    # the metrics live on the descendant CIDFont for Type0
    metrics_dict = fd
    dfs = _dict_get(fd, "DescendantFonts")
    if dfs is not None:
        refs = _REF.findall(dfs)
        if refs:
            metrics_dict = objs[int(refs[0])][0]
    widths = _parse_w_array(_dict_get(metrics_dict, "W"))
    dw = _dict_get(metrics_dict, "DW")
    try:
        default_w = float(dw) if dw else 1000.0
    except (TypeError, ValueError):
        default_w = 1000.0
    asc, desc = DEFAULT_ASCENT, DEFAULT_DESCENT
    desc_ref = _dict_get(metrics_dict, "FontDescriptor")
    if desc_ref is not None:
        dd = _deref(objs, desc_ref)
        for key, name in (("Ascent", "asc"), ("Descent", "desc")):
            val = _dict_get(dd, key)
            if val:
                try:
                    v = float(val) / 1000.0
                except (TypeError, ValueError):
                    continue
                if name == "asc":
                    asc = v
                else:
                    desc = v
    return (cm, two_byte, widths, default_w, asc, desc,
            basefont.decode("latin-1").lstrip("/"))


# ------------------------------------------------------------- content walker
class _Text:
    """Text state. Reset semantics follow the PDF spec: Tf/Tc/Tw/Tz/TL/Ts survive
    BT/ET (they are graphics state), Tm/Tlm do not."""

    def __init__(self):
        self.font = None
        self.size = 0.0
        self.tc = 0.0
        self.tw = 0.0
        self.th = 1.0
        self.tl = 0.0
        self.ts = 0.0
        self.tm = (1, 0, 0, 1, 0, 0)
        self.tlm = (1, 0, 0, 1, 0, 0)

    def copy(self):
        t = _Text()
        t.__dict__.update(self.__dict__)
        return t


def _num(b):
    try:
        return float(b)
    except (TypeError, ValueError):
        return 0.0


def _walk(content, fonts, height):
    """(spans, drawings, xobjects) for one page, in top-left coordinates.

    R-0904-corpus-cw-90 (b). `Do` used to be in the ignore list, so a page whose whole
    body is a placed plate read to this module as an empty page -- and the severance
    gate, which reads only what this module returns, convicted it as an orphaned header.
    A `Do` places its XObject by mapping the UNIT SQUARE through the current CTM, so the
    placement rectangle is exactly `ctm` applied to (0,0)-(1,1); that is what is recorded
    here. WHAT IS NOT KNOWN HERE: the XObject's Subtype. `_walk` is handed the content
    stream and the fonts, not the resource dictionary, so an Image and a Form are
    indistinguishable at this point and neither is claimed. The caller gets a name and a
    rectangle and decides what a rectangle of that size in that place means.
    """
    spans = []
    drawings = []
    xobjects = []
    ctm = (1, 0, 0, 1, 0, 0)
    gstack = []
    ts = _Text()
    tstack = []
    operands = []
    # path construction state
    pts = []
    cur = None
    start = None

    def flip(y):
        return height - y

    def emit_path(kind):
        if pts:
            xs = [p[0] for p in pts]
            ys = [p[1] for p in pts]
            drawings.append({
                "type": kind,
                "rect": Rect(min(xs), flip(max(ys)), max(xs), flip(min(ys))),
                "points": len(pts),
            })

    def show(raw):
        f = ts.font
        if f is None:
            return
        cmap, two_byte, widths, dw, asc, desc, base = f
        if two_byte:
            cids = [int.from_bytes(raw[k:k + 2], "big") for k in range(0, len(raw) - 1, 2)]
        else:
            cids = list(raw)
        for cid in cids:
            w = widths.get(cid, dw) / 1000.0
            # glyph box in text space, then through Tm and the CTM in one go
            trm = mmul(mmul((ts.size * ts.th, 0, 0, ts.size, 0, ts.ts), ts.tm), ctm)
            corners = [mapply(trm, 0, desc), mapply(trm, w, desc),
                       mapply(trm, 0, asc), mapply(trm, w, asc)]
            xs = [p[0] for p in corners]
            ys = [p[1] for p in corners]
            bx, by = mapply(mmul(ts.tm, ctm), 0, 0)
            ch = cmap.get(cid, "")
            spans.append({
                "text": ch,
                "size": ts.size * math.hypot(mmul(ts.tm, ctm)[1], mmul(ts.tm, ctm)[3]),
                "font": base,
                "bbox": (min(xs), flip(max(ys)), max(xs), flip(min(ys))),
                "baseline": flip(by),
                "x": bx,
            })
            adv = (w * ts.size + ts.tc + (ts.tw if (not two_byte and cid == 32) else 0.0)) * ts.th
            ts.tm = mmul((1, 0, 0, 1, adv, 0), ts.tm)

    def adjust(delta):
        ts.tm = mmul((1, 0, 0, 1, -delta / 1000.0 * ts.size * ts.th, 0), ts.tm)

    i, n = 0, len(content)
    while i < n:
        c = content[i:i + 1]
        if c == b"(":
            s, i = _lit_string(content, i)
            operands.append(("str", s))
            continue
        if content[i:i + 2] == b"<<":
            depth = 0
            while i < n - 1:
                if content[i:i + 2] == b"<<":
                    depth += 1
                    i += 2
                    continue
                if content[i:i + 2] == b">>":
                    depth -= 1
                    i += 2
                    if depth == 0:
                        break
                    continue
                i += 1
            continue
        m = _TOK.match(content, i)
        if not m:
            i += 1
            continue
        i = m.end()
        if m.group("hex"):
            h = re.sub(rb"\s", b"", m.group("hex")[1:-1])
            if len(h) % 2:
                h += b"0"
            operands.append(("str", bytes.fromhex(h.decode("latin-1"))))
            continue
        if m.group("name"):
            operands.append(("name", m.group("name")[1:]))
            continue
        if m.group("num"):
            operands.append(("num", m.group(0)))
            continue
        if m.group("open") or m.group("close"):
            operands.append(("arr", m.group(0)))
            continue
        op = m.group("op")
        nums = [_num(v) for k, v in operands if k == "num"]

        # ---- graphics state ----
        if op == b"q":
            gstack.append((ctm, ts.copy()))
        elif op == b"Q":
            if gstack:
                ctm, ts = gstack.pop()
        elif op == b"cm" and len(nums) >= 6:
            ctm = mmul(tuple(nums[-6:]), ctm)

        # ---- path construction ----
        elif op == b"m" and len(nums) >= 2:
            cur = mapply(ctm, nums[-2], nums[-1])
            start = cur
            pts.append(cur)
        elif op == b"l" and len(nums) >= 2:
            cur = mapply(ctm, nums[-2], nums[-1])
            pts.append(cur)
        elif op in (b"c", b"v", b"y") and len(nums) >= 4:
            # control points bound the curve; exact enough for a bbox
            for k in range(0, len(nums) - 1, 2):
                pts.append(mapply(ctm, nums[k], nums[k + 1]))
            cur = pts[-1]
        elif op == b"re" and len(nums) >= 4:
            x, y, w, h = nums[-4:]
            for px, py in ((x, y), (x + w, y), (x + w, y + h), (x, y + h)):
                pts.append(mapply(ctm, px, py))
            cur = start = mapply(ctm, x, y)
        elif op == b"h":
            if start:
                pts.append(start)

        # ---- path painting ----
        elif op in (b"S", b"s"):
            emit_path("s"); pts, cur, start = [], None, None
        elif op in (b"f", b"F", b"f*"):
            emit_path("f"); pts, cur, start = [], None, None
        elif op in (b"B", b"B*", b"b", b"b*"):
            emit_path("fs"); pts, cur, start = [], None, None
        elif op == b"n":
            pts, cur, start = [], None, None       # clip-only / no paint

        # ---- text state ----
        elif op == b"BT":
            ts.tm = ts.tlm = (1, 0, 0, 1, 0, 0)
        elif op == b"ET":
            pass
        elif op == b"Tf":
            names = [v for k, v in operands if k == "name"]
            if names:
                ts.font = fonts.get(names[-1])
            if nums:
                ts.size = nums[-1]
        elif op == b"Tc" and nums:
            ts.tc = nums[-1]
        elif op == b"Tw" and nums:
            ts.tw = nums[-1]
        elif op == b"Tz" and nums:
            ts.th = nums[-1] / 100.0
        elif op == b"TL" and nums:
            ts.tl = nums[-1]
        elif op == b"Ts" and nums:
            ts.ts = nums[-1]
        elif op == b"Tm" and len(nums) >= 6:
            ts.tm = ts.tlm = tuple(nums[-6:])
        elif op == b"Td" and len(nums) >= 2:
            ts.tm = ts.tlm = mmul((1, 0, 0, 1, nums[-2], nums[-1]), ts.tlm)
        elif op == b"TD" and len(nums) >= 2:
            ts.tl = -nums[-1]
            ts.tm = ts.tlm = mmul((1, 0, 0, 1, nums[-2], nums[-1]), ts.tlm)
        elif op == b"T*":
            ts.tm = ts.tlm = mmul((1, 0, 0, 1, 0, -ts.tl), ts.tlm)

        # ---- text showing ----
        elif op == b"Tj":
            for k, v in operands:
                if k == "str":
                    show(v)
        elif op in (b"'", b'"'):
            ts.tm = ts.tlm = mmul((1, 0, 0, 1, 0, -ts.tl), ts.tlm)
            for k, v in operands:
                if k == "str":
                    show(v)
        elif op == b"TJ":
            for k, v in operands:
                if k == "str":
                    show(v)
                elif k == "num":
                    adjust(_num(v))
        elif op == b"Do":
            names = [v for k, v in operands if k == "name"]
            corners = [mapply(ctm, 0, 0), mapply(ctm, 1, 0),
                       mapply(ctm, 0, 1), mapply(ctm, 1, 1)]
            xs = [p[0] for p in corners]
            ys = [p[1] for p in corners]
            xobjects.append({
                "name": names[-1] if names else None,
                "rect": Rect(min(xs), flip(max(ys)), max(xs), flip(min(ys))),
            })
        elif op in (b"cs", b"CS", b"scn", b"SCN", b"sc", b"SC", b"g", b"G", b"rg", b"RG",
                    b"k", b"K", b"w", b"J", b"j", b"M", b"d", b"i", b"ri", b"gs", b"W",
                    b"W*", b"BDC", b"EMC", b"BMC", b"MP", b"DP", b"sh", b"BI",
                    b"ID", b"EI", b"d0", b"d1"):
            pass
        else:
            UNKNOWN_OPS[op.decode("latin-1")] = UNKNOWN_OPS.get(op.decode("latin-1"), 0) + 1
        operands = []
    return spans, drawings, xobjects


# ------------------------------------------------------------------ assembly
def _merge(glyphs, y_tol=0.6):
    """Glyph records -> pymupdf-shaped spans, then lines, then one block per line.

    A span is a run of glyphs sharing a baseline, a font and a size, in the order the
    content stream drew them (visual order). A line is every span on one baseline; the
    gates that consume this sort a line's spans by x and concatenate, so the block/line
    nesting only has to be walkable, not faithful to PyMuPDF's paragraph finding.
    """
    lines = {}
    for g in glyphs:
        key = round(g["baseline"] / y_tol)
        lines.setdefault(key, []).append(g)
    blocks = []
    for key in sorted(lines):
        gs = lines[key]
        spans = []
        for g in gs:
            if (spans and spans[-1]["font"] == g["font"]
                    and abs(spans[-1]["size"] - g["size"]) < 0.01
                    and abs(spans[-1]["bbox"][2] - g["bbox"][0]) < max(2.0, g["size"] * 0.6)):
                s = spans[-1]
                s["text"] += g["text"]
                b = s["bbox"]
                s["bbox"] = (min(b[0], g["bbox"][0]), min(b[1], g["bbox"][1]),
                             max(b[2], g["bbox"][2]), max(b[3], g["bbox"][3]))
            else:
                spans.append({"text": g["text"], "size": g["size"], "font": g["font"],
                              "bbox": g["bbox"], "origin": (g["x"], g["baseline"])})
        spans.sort(key=lambda s: s["bbox"][0])
        ys = [s["bbox"][1] for s in spans]
        xs = [s["bbox"][0] for s in spans]
        blocks.append({
            "type": 0,
            "bbox": (min(xs), min(ys), max(s["bbox"][2] for s in spans),
                     max(s["bbox"][3] for s in spans)),
            "lines": [{"spans": spans,
                       "bbox": (min(xs), min(ys), max(s["bbox"][2] for s in spans),
                                max(s["bbox"][3] for s in spans))}],
        })
    return blocks


class Page:
    def __init__(self, glyphs, drawings, width, height, number, xobjects=()):
        self._glyphs = glyphs
        self._drawings = drawings
        self._xobjects = list(xobjects)
        self.number = number
        self.rect = Rect(0, 0, width, height)

    def get_text(self, kind="dict"):
        if kind != "dict":
            raise ValueError("pdfspans.Page.get_text supports only 'dict' — this is a "
                             "geometry reader; use pdftext.pages_text for text")
        return {"width": self.rect.width, "height": self.rect.height,
                "blocks": _merge(self._glyphs)}

    def get_drawings(self):
        return self._drawings

    def get_xobject_placements(self):
        """Where each `Do` on this page places its XObject, in top-left coordinates.

        R-0904-corpus-cw-90 (b). Deliberately NOT named `get_image_info`: this reports
        every XObject placement, Image and Form alike, because the content stream alone
        cannot tell them apart (see `_walk`). It answers where art is DRAWN, which is the
        question an orphaned-header check has to ask -- a book-wide xref list cannot.
        """
        return list(self._xobjects)


class Document:
    def __init__(self, path):
        # builtins.open, not the module-level open() below, which shadows it by design
        # (the whole point is that `pdfspans.open(...)` reads like `fitz.open(...)`).
        data = (builtins.open(path, "rb").read()
                if isinstance(path, (str, os.PathLike)) else path)
        self._objs, self._pages = _page_nums(data)
        self._cache = {}
        self._fontcache = {}
        self.name = path if isinstance(path, str) else "<bytes>"

    def __len__(self):
        return len(self._pages)

    def __getitem__(self, idx):
        if idx < 0:
            idx += len(self._pages)
        if idx in self._cache:
            return self._cache[idx]
        objs = self._objs
        pnum = self._pages[idx]
        pd = objs[pnum][0]
        mb = _dict_get(pd, "MediaBox")
        # MediaBox may be inherited from the page tree
        node = pd
        while mb is None:
            par = _dict_get(node, "Parent")
            if par is None:
                break
            node = _deref(objs, par)
            mb = _dict_get(node, "MediaBox")
        if mb is None:
            raise PdfShapeError(f"page {idx + 1} has no /MediaBox")
        vals = [float(x) for x in re.findall(rb"[-+0-9.]+", mb)]
        width, height = vals[2] - vals[0], vals[3] - vals[1]
        fonts = {}
        res = _dict_get(pd, "Resources")
        if res is not None:
            res = _deref(objs, res)
            fdict = _dict_get(res, "Font")
            if fdict is not None:
                fdict = _deref(objs, fdict)
                for name, fref in re.findall(rb"/([^\s/]+)\s+(\d+)\s+0\s+R", fdict):
                    fnum = int(fref)
                    if fnum not in self._fontcache:
                        self._fontcache[fnum] = _font_info(objs, fnum)
                    fonts[name] = self._fontcache[fnum]
        cref = _dict_get(pd, "Contents")
        chunks = []
        if cref is not None:
            for num in (int(x) for x in _REF.findall(cref)):
                st = objs[num][1]
                if st:
                    chunks.append(st)
        glyphs, drawings, xobjects = _walk(b"\n".join(chunks), fonts, height)
        page = Page(glyphs, drawings, width, height, idx, xobjects)
        self._cache[idx] = page
        return page

    def __iter__(self):
        for i in range(len(self)):
            yield self[i]

    def close(self):
        self._cache.clear()


def open(path):                                  # noqa: A001 — mirrors fitz.open
    return Document(path)


if __name__ == "__main__":
    import builtins
    import json as _json
    args = sys.argv[1:]
    if not args:
        print(__doc__)
        sys.exit(2)
    path, want, mode = None, None, "spans"
    it = iter(range(len(args)))
    skip = False
    for k, a in enumerate(args):
        if skip:
            skip = False
            continue
        if a == "--page":
            want = int(args[k + 1]); skip = True
        elif a == "--drawings":
            mode = "drawings"
        elif a == "--rules":
            mode = "rules"; want_w = float(args[k + 1]); skip = True
        elif a == "--json":
            mode = mode + "+json"
        elif not a.startswith("--"):
            path = a
    if path is None:
        sys.exit("pdfspans: no PDF path given")
    doc = open(path)
    for pno in range(len(doc)):
        if want and pno + 1 != want:
            continue
        page = doc[pno]
        if mode.startswith("drawings"):
            print(f"--- page {pno + 1}: {len(page.get_drawings())} drawing(s) ---")
            for d in page.get_drawings():
                print(f"   {d['type']}  {d['rect']}  w={d['rect'].width:.2f} h={d['rect'].height:.2f}")
        elif mode.startswith("rules"):
            for d in page.get_drawings():
                r = d["rect"]
                if d["type"] == "s" and abs(r.height) < 0.01 and abs(r.width - want_w) < 0.5:
                    print(f"page {pno + 1}: rule y={r.y0:.2f} x={r.x0:.2f}..{r.x1:.2f}")
        else:
            blocks = page.get_text("dict")["blocks"]
            print(f"--- page {pno + 1}: {len(blocks)} line-block(s) ---")
            for b in blocks:
                for l in b["lines"]:
                    txt = "".join(s["text"] for s in l["spans"])
                    s0 = l["spans"][0]
                    print(f"   y={s0['bbox'][1]:7.2f} x={s0['bbox'][0]:6.2f} "
                          f"{s0['size']:5.2f}pt {s0['font'][:28]:28s} {txt[:60]!r}")
    if UNKNOWN_OPS:
        print("unknown operators skipped:", UNKNOWN_OPS, file=sys.stderr)

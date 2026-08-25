#!/usr/bin/env python3
"""font_gate.py — every glyph on the page comes from a font this repo owns. Stdlib only.

FONT-1 / R-0803-161. `book.typ` printed `✦` U+2726 for the seasonal mark, and no face in
build/fonts contains that codepoint. Typst does not fail on a missing glyph; it falls back
to whatever the compiling machine happens to offer. So one commit produced three different
books: the shipped dist/shirei-shabbat.pdf drew the mark in **DejaVu Sans Bold**, the Cowork
sandbox in **GNU FreeSans**, and a machine with no system fonts in Typst's bundled **NewCM
Math** — different shapes, different advance widths, different line lengths, on 10 evening
and 13 Shabbat-morning pages. It is also why two of three screen-form sha256 would not
reproduce across machines (R-0803-158), which is how the whole thing was found.

Nothing caught it. tools/tofu_scan.py exists for exactly this failure mode and its docstring
describes it exactly -- but it is scoped to cantillated HEBREW, and a symbol-range glyph is
outside its question. And the defect is silent by construction: every candidate fallback HAS
the glyph, so no tofu box ever printed. All 23 pages looked right. They looked right
differently on every machine.

    python3 tools/font_gate.py <file.pdf> [more.pdf ...] [--fonts DIR]

Exit 0 iff every font embedded in every file is one this repo vendors. One OK/FAIL line per
file; a failure names the intruding face and the pages that draw it.

THE ALLOWLIST IS THE FONT DIRECTORY ITSELF, read at run time -- not a hard-coded list.
Each file's PostScript name (OpenType `name` table, nameID 6) is what Typst embeds, and it
is not always the filename: SILEOT.ttf presents as `EzraSIL`. Reading the table means adding
a face to build/fonts is all it takes to allow it, and renaming a file cannot silently widen
the gate. Measured 2026-08-09: with the mark drawn and `--ignore-system-fonts` set at every
producer, all three volumes embed EXACTLY the ten vendored faces -- Typst's own bundled
NewCM Math disappears too -- so this gate asserts an absolute, with no exception list.

Pairs with `--ignore-system-fonts` (R-0803-159) and does not replace it: the flag stops the
host's fonts being reachable, and this gate proves the result. Either alone is weaker -- the
flag can be dropped from one producer and nothing would say so, and without it a machine
carrying a face that happens to share a vendored PostScript name would pass.
"""
import os
import re
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
# pdftext's object layer is the repo's one PDF reader (R-0803-02); reused, not reimplemented.
from pdftext import PdfShapeError, _REF, _dict_get, _objects, _page_nums   # noqa: E402

_SUBSET = re.compile(r"^[A-Z]{6}\+")
_CIDSUF = "-Identity-H"


# ------------------------------------------------------------------ the allowlist
def _sfnt_tables(blob):
    """{tag: (offset, length)} for a TrueType or CFF/OpenType file."""
    if len(blob) < 12:
        raise PdfShapeError("font file too short to be sfnt")
    tag = blob[:4]
    if tag == b"ttcf":                       # collection: take face 0
        n_off = struct.unpack(">I", blob[12:16])[0]
        return _sfnt_tables(blob[n_off:]) if n_off < len(blob) else {}
    if tag not in (b"\x00\x01\x00\x00", b"OTTO", b"true", b"typ1"):
        raise PdfShapeError(f"unrecognised font header {tag!r}")
    num = struct.unpack(">H", blob[4:6])[0]
    out = {}
    for i in range(num):
        rec = blob[12 + 16 * i: 28 + 16 * i]
        if len(rec) < 16:
            break
        t, _sum, off, ln = struct.unpack(">4sIII", rec)
        out[t] = (off, ln)
    return out


def postscript_name(path):
    """nameID 6 -- the name Typst writes into /BaseFont. Raises if absent."""
    blob = open(path, "rb").read()
    tabs = _sfnt_tables(blob)
    if b"name" not in tabs:
        raise PdfShapeError(f"{path}: no `name` table")
    off, _ln = tabs[b"name"]
    fmt, count, str_off = struct.unpack(">HHH", blob[off:off + 6])
    best = None
    for i in range(count):
        rec = blob[off + 6 + 12 * i: off + 18 + 12 * i]
        if len(rec) < 12:
            break
        pid, eid, lid, nid, ln, o = struct.unpack(">HHHHHH", rec)
        if nid != 6:
            continue
        raw = blob[off + str_off + o: off + str_off + o + ln]
        try:
            name = raw.decode("utf-16-be") if pid == 3 else raw.decode("latin-1")
        except UnicodeDecodeError:
            continue
        name = name.strip("\x00").strip()
        if not name:
            continue
        # a Windows/Unicode record is the authoritative one where both exist
        if best is None or pid == 3:
            best = name
    if best is None:
        raise PdfShapeError(f"{path}: `name` table carries no PostScript name")
    return best


def allowlist(fontdir):
    """{PostScript name: filename} for every font file in the vendored directory."""
    out = {}
    if not os.path.isdir(fontdir):
        sys.exit(f"font_gate: no font directory at {fontdir}")
    for fn in sorted(os.listdir(fontdir)):
        if not fn.lower().endswith((".ttf", ".otf", ".ttc", ".otc")):
            continue
        out[postscript_name(os.path.join(fontdir, fn))] = fn
    if not out:
        sys.exit(f"font_gate: {fontdir} holds no font files — refusing to pass anything")
    return out


# --------------------------------------------------------------------- the check
def _clean(basefont):
    n = _SUBSET.sub("", basefont)
    return n[:-len(_CIDSUF)] if n.endswith(_CIDSUF) else n


_TF = re.compile(rb"/([^\s/\[\]()<>{}]+)\s+[-+0-9.]+\s+Tf|\b(Tj|TJ)\b|\'|\"")


def _drawn_on_page(content, resource_names):
    """Which resource font names this page's content stream actually SHOWS TEXT with.

    Typst lists every font of the document in EVERY page's /Resources, so a
    resource-level answer would report all 72 pages of the evening for a face drawn
    on ten. A gate that reports a number that is wrong by 7x is the class of defect
    this repo keeps ruling against, so the content stream is read."""
    drawn, cur = set(), None
    for m in _TF.finditer(content):
        if m.group(1) is not None:
            nm = m.group(1).decode("latin-1")
            cur = nm if nm in resource_names else None
        elif cur is not None:
            drawn.add(cur)
    return drawn


def embedded(data):
    """{PostScript name: sorted page numbers that DRAW with it}."""
    objs, page_nums = _page_nums(data)
    name_of = {}
    for num, (d, _s) in objs.items():
        bf = _dict_get(d, "BaseFont")
        if bf is not None:
            name_of[num] = _clean(bf.decode("latin-1").lstrip("/"))
    out = {}
    for i, pnum in enumerate(page_nums, start=1):
        pd = objs[pnum][0]
        res = _dict_get(pd, "Resources")
        if res is None:
            continue
        fdict = _dict_get(_deref(objs, res), "Font")
        if fdict is None:
            continue
        local = {}
        for rn, fref in re.findall(rb"/([^\s/]+)\s+(\d+)\s+0\s+R", _deref(objs, fdict)):
            n = name_of.get(int(fref))
            if n:
                local[rn.decode("latin-1")] = n
        cref = _dict_get(pd, "Contents")
        chunks = []
        if cref is not None:
            for cn in (int(x) for x in _REF.findall(cref)):
                st = objs[cn][1]
                if st:
                    chunks.append(st)
        if not chunks:
            raise PdfShapeError(f"page {i} yielded no content stream")
        for rn in _drawn_on_page(b"\n".join(chunks), set(local)):
            out.setdefault(local[rn], set()).add(i)
    return {k: sorted(v) for k, v in out.items()}


def _deref(objs, blob):
    m = _REF.match(blob.strip())
    return objs[int(m.group(1))][0] if m else blob


def check(path, allowed):
    data = open(path, "rb").read()
    found = embedded(data)
    bad = {n: p for n, p in found.items() if n not in allowed}
    name = path.split("/")[-1]
    if not bad:
        print(f"   OK   font/vendored — {name}: {len(found)} face(s), every one from build/fonts")
        return True
    print(f"   FAIL font/vendored — {name}: {len(bad)} face(s) this repo does not own")
    for n in sorted(bad):
        pages = bad[n]
        shown = ", ".join(str(p) for p in pages[:12]) + (" …" if len(pages) > 12 else "")
        print(f"        {n} on {len(pages)}pp: {shown}")
    print( "        A glyph fell back to the compiling machine's fonts. The page still")
    print( "        prints — that is why this is silent — but it prints differently on")
    print( "        every machine. Add the face to build/fonts, or draw the mark.")
    return False


if __name__ == "__main__":
    args = [a for a in sys.argv[1:]]
    fontdir = "fonts"
    if "--fonts" in args:
        i = args.index("--fonts")
        fontdir = args[i + 1]
        del args[i:i + 2]
    if not args:
        sys.exit(__doc__)
    allowed = allowlist(fontdir)
    sys.exit(0 if all([check(p, allowed) for p in args]) else 1)

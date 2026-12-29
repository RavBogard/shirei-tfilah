#!/usr/bin/env python3
"""bleed_postprocess.py — stamp TrimBox/BleedBox on a bleed-compiled volume. Stdlib only.

PB-1 / R-0803-150..154. Typst 0.13.1 can set page WIDTH/HEIGHT/MARGIN and nothing
else: it emits a /MediaBox and no /TrimBox, /BleedBox, /CropBox or /ArtBox, and it has
no PDF/X output intent. So the Typst half of the mechanism (`--input bleed=1`, which
grows the page to 7.25x10.25in and every margin by 0.125in) produces a file whose ink
genuinely runs past the trim -- but a printer receiving it has no way to know where the
trim is. This step says so, in the only place a press RIP looks.

    python3 tools/bleed_postprocess.py <src.pdf> [dst.pdf] [--trim 7x10] [--bleed 0.125]

Writes, on EVERY page:
    /MediaBox  unchanged  (7.25 x 10.25 in = 522 x 738 pt)
    /BleedBox  = MediaBox (bleed runs to the sheet edge; no slug area)
    /TrimBox   = the 7 x 10 in rectangle centred in the MediaBox = [9 9 513 729]

and DELETES any /ArtBox. PDF/X (ISO 15930, all parts) forbids a page carrying both a
TrimBox and an ArtBox; a bound book page is a trim page, so TrimBox is the correct one
and ArtBox must not be present. /CropBox is deliberately left absent -- it then defaults
to MediaBox, which is what a press RIP wants to image.

And sets the catalog's /ViewerPreferences /Direction to /R2L (R-1228-print-7). Every volume
here is bound on the right (book.typ, `binding: right`), and Typst writes /L2R from the
document's `lang: "en"`, so a two-page preview paired the wrong pages. It does not change
the order of the pages or what is on them.

Refuses to run on a page whose MediaBox is still the bare 7x10 trim: that means the
volume was compiled WITHOUT bleed, and stamping a TrimBox equal to the MediaBox would
tell the printer "this file has bleed" when it has none -- the exact lie PB-1 is about.
Refuses on mixed geometry too.

WHY STDLIB (R-0803-02, and the reason the pikepdf draft of this tool was returned
unapplied on 2026-08-09): `check.sh` is stdlib-only and needs no network, and the
interpreter it actually runs on has no `pip` module at all. Every PDF-reading gate in
this repo goes through tools/pdftext.py for exactly this reason. So does this one: the
object layer, the page-tree walk and the shape guards are pdftext's, and the only thing
added here is a PDF WRITER -- and the narrowest one that can do the job.

HOW IT WRITES. An INCREMENTAL UPDATE (PDF 1.7 s7.5.6): the original bytes are copied
verbatim and a new version of each page object is appended, followed by a fresh xref
section whose trailer carries /Prev pointing at the original startxref. Nothing already
in the file is rewritten, so no content stream, font, or xref offset can be disturbed by
this step -- which is the property that makes a metadata stamp safe to run on a file
that is about to be sent to a printer. It also means the operation is verifiable by
subtraction: the first N bytes of the output are byte-identical to the input.

NOT in scope here (vendor side per R-0803-136): CMYK conversion, ICC output intent,
PDF/X-1a or PDF/X-4 conformance keys. This step is box geometry and the reading direction only; it is deliberately
a pure metadata edit and touches no content stream.
"""
import os
import re
import sys
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
# pdftext's object layer is the repo's one PDF reader (R-0803-02). _page_nums is
# deliberately reused rather than reimplemented: if Typst's output shape ever changes,
# one module has to learn about it, not four.
from pdftext import PdfShapeError, _dict_get, _page_nums     # noqa: E402

PT = 72.0
_BOXKEYS = ("TrimBox", "BleedBox", "ArtBox")


def _dict_slice(body, num):
    """The `<< ... >>` of an object. pdftext hands back the whole object body (the dict
    plus `endobj` plus whatever trails it up to the next object), which is exactly right
    for reading and wrong for rewriting."""
    i = body.find(b"<<")
    if i == -1:
        raise PdfShapeError(f"object {num} is not a dictionary")
    depth, j = 0, i
    while j < len(body) - 1:
        if body[j:j + 2] == b"<<":
            depth += 1
            j += 2
            continue
        if body[j:j + 2] == b">>":
            depth -= 1
            j += 2
            if depth == 0:
                return body[i:j]
            continue
        j += 1
    raise PdfShapeError(f"object {num}: unbalanced dictionary")


def _drop_keys(dbytes, keys):
    """Remove `/Key [ ... ]` array entries from a dict's bytes. Arrays only -- these
    four boxes are always direct arrays in a Typst page dict, and anything else is a
    shape this tool does not model, so it raises rather than half-editing."""
    out = dbytes
    for k in keys:
        while True:
            m = re.search(rb"\s*/" + k.encode() + rb"\b\s*", out)
            if not m:
                break
            j = m.end()
            if out[j:j + 1] != b"[":
                raise PdfShapeError(f"/{k} is not a direct array; refusing to edit")
            depth = 0
            while j < len(out):
                if out[j:j + 1] == b"[":
                    depth += 1
                elif out[j:j + 1] == b"]":
                    depth -= 1
                    if depth == 0:
                        j += 1
                        break
                j += 1
            out = out[:m.start()] + out[j:]
    return out


def _fmt(v):
    return (b"%d" % int(round(v))) if abs(v - round(v)) < 1e-9 else (b"%.4f" % v).rstrip(b"0")


def _media(dbytes, num):
    raw = _dict_get(dbytes, "MediaBox")
    if raw is None:
        raise PdfShapeError(
            f"page object {num} has no direct /MediaBox. This tool models the plain page "
            f"dicts Typst 0.13.1 emits, where every page carries its own box."
        )
    nums = re.findall(rb"[-+]?[0-9.]+", raw)
    if len(nums) != 4:
        raise PdfShapeError(f"page object {num}: /MediaBox is not four numbers")
    return [float(x) for x in nums]


def _trailer_bits(data):
    """(/Root ref, /Info ref or None, /ID literal or None, /Size, prev startxref)."""
    t = data.rfind(b"trailer")
    if t == -1:
        raise PdfShapeError("no `trailer` keyword; this file is not the plain shape "
                            "Typst 0.13.1 emits")
    tail = data[t:]
    end = tail.find(b"startxref")
    tdict = tail[:end if end != -1 else len(tail)]
    root = _dict_get(tdict, "Root")
    size = _dict_get(tdict, "Size")
    info = _dict_get(tdict, "Info")
    idv = _dict_get(tdict, "ID")
    sx = re.search(rb"startxref\s+(\d+)\s*%%EOF\s*$", data)
    if root is None or size is None or sx is None:
        raise PdfShapeError("trailer lacks /Root, /Size or a final startxref")
    return root.strip(), (info.strip() if info else None), (idv.strip() if idv else None), \
        int(size), int(sx.group(1))


def _right_to_left(catalog, num):
    """The catalog dict with /ViewerPreferences /Direction /R2L; refuses a shape it does not know."""
    if b"/ViewerPreferences" not in catalog:
        body = catalog.rstrip()
        if not body.endswith(b">>"):
            raise PdfShapeError(f"catalog object {num}: dict does not end in >>")
        return body[:-2].rstrip() + b"\n  /ViewerPreferences << /Direction /R2L >>\n>>"
    new, n = re.subn(rb"/Direction\s*/(?:L2R|R2L)", b"/Direction /R2L", catalog)
    if n != 1:
        raise PdfShapeError(f"catalog object {num}: {n} /Direction keys, expected one")
    return new


def stamp(src, dst=None, trim_w=7.0, trim_h=10.0, bleed=0.125, verbose=True):
    dst = dst or src
    data = Path(src).read_bytes()
    want_w, want_h = (trim_w + 2 * bleed) * PT, (trim_h + 2 * bleed) * PT
    b = bleed * PT

    objs, page_nums = _page_nums(data)
    seen = set()
    revised = {}
    for n, num in enumerate(page_nums, 1):
        d = objs[num][0]
        mb = _media(d, num)
        w, h = mb[2] - mb[0], mb[3] - mb[1]
        seen.add((round(w, 3), round(h, 3)))
        if abs(w - want_w) > 0.01 or abs(h - want_h) > 0.01:
            sys.exit(
                f"{src}: page {n} MediaBox is {w:.2f}x{h:.2f}pt, expected "
                f"{want_w:.2f}x{want_h:.2f}pt. This volume was NOT compiled with "
                f"`--input bleed=1` — refusing to stamp a TrimBox onto a file that "
                f"has no bleed."
            )
        trim = [mb[0] + b, mb[1] + b, mb[0] + b + trim_w * PT, mb[1] + b + trim_h * PT]
        body = _drop_keys(_dict_slice(d, num), _BOXKEYS).rstrip()
        if not body.endswith(b">>"):
            raise PdfShapeError(f"page object {num}: dict does not end in >>")
        add = (b"  /BleedBox [" + b" ".join(_fmt(x) for x in mb) + b"]\n"
               b"  /TrimBox ["  + b" ".join(_fmt(x) for x in trim) + b"]\n")
        revised[num] = body[:-2].rstrip(b" \t\r\n") + b"\n" + add + b">>"
    if len(seen) != 1:
        sys.exit(f"{src}: mixed page geometry {sorted(seen)} — refusing")

    root, info, idv, size, prev = _trailer_bits(data)
    rootnum = int(root.split()[0])
    revised[rootnum] = _right_to_left(_dict_slice(objs[rootnum][0], rootnum), rootnum)

    out = bytearray(data)
    if not out.endswith(b"\n"):
        out += b"\n"
    offsets = {}
    for num in sorted(revised):
        offsets[num] = len(out)
        out += b"%d 0 obj\n" % num + revised[num] + b"\nendobj\n"
    xref_at = len(out)
    out += b"xref\n"
    for num in sorted(revised):
        out += b"%d 1\n" % num
        out += b"%010d %05d n \n" % (offsets[num], 0)
    out += b"trailer\n<<\n  /Size %d\n  /Root " % size + root + b"\n"
    if info:
        out += b"  /Info " + info + b"\n"
    if idv:
        out += b"  /ID " + idv + b"\n"
    out += b"  /Prev %d\n>>\nstartxref\n%d\n%%%%EOF\n" % (prev, xref_at)

    Path(dst).write_bytes(bytes(out))
    if verbose:
        print(f"{Path(dst).name}: {len(page_nums)} pages  MediaBox/BleedBox "
              f"{want_w:.0f}x{want_h:.0f}pt  TrimBox [{b:.0f} {b:.0f} "
              f"{b + trim_w * PT:.0f} {b + trim_h * PT:.0f}]")
    return len(page_nums)


def parse_args(argv):
    trim_w, trim_h, bleed, rest = 7.0, 10.0, 0.125, []
    i = 0
    while i < len(argv):
        a = argv[i]
        if a == "--trim":
            i += 1
            w, h = argv[i].lower().split("x")
            trim_w, trim_h = float(w), float(h)
        elif a == "--bleed":
            i += 1
            bleed = float(argv[i])
        else:
            rest.append(a)
        i += 1
    if not rest:
        sys.exit(__doc__)
    return rest[0], (rest[1] if len(rest) > 1 else rest[0]), trim_w, trim_h, bleed


if __name__ == "__main__":
    stamp(*parse_args(sys.argv[1:]))

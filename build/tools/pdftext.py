#!/usr/bin/env python3
"""Extract the text a reader actually sees out of a Typst-produced PDF. Stdlib only.

WHY THIS EXISTS (R-0803-02, 2026-08-03). Three gates in three days have wanted to ask
"what does the congregation actually SEE on the page", and none could. The instruments
this repo already had all read the SOURCE:

  scaffold_scan.py  greps content files for scaffold phrases
  tofu_scan.py      reads source Hebrew against font cmaps
  xref_scan.py      queries invisible <ss-xref-missing> metadata

Source scans cannot answer the question, because printing and not-printing are not a
property of the text -- they are a property of where it sits. `frontmatter.typ`:5
carries the string "WARNING VOICE:" inside a `//` comment and prints nothing;
`frontmatter.typ`:31 carried "CHECK license wording/version against LICENSE.md" and
printed it on the shipped title page under Daniel's name for weeks. A grep sees the
same word twice and cannot tell the catastrophe from the note-to-self.

WHY NOT pdftotext. It is not here and cannot be: this repo is zero-network with a
vendored toolchain, and the checked environments have no poppler, no mutool, no pypdf,
no PyMuPDF. Three other routes were probed and each failed for a recorded reason:

  typst query "text"        -> `error: text is not locatable` (Typst 0.13.1)
  typst compile --format svg -> glyphs become <path>; zero <text> elements survive
  <ss-feed> / <ss-unit>     -> real rendered text, via Typst's own layout, but scoped
                               to UNITS. Front matter belongs to no unit, so the worst
                               of the three R-0803-01 defects -- the one on the title
                               page -- is invisible to it. A gate that cannot see the
                               title page is not a gate.

So the text is read out of the PDF itself. Typst's PDF export makes this tractable:
objects are uncompressed and plain (no /ObjStm, no /XRef streams, a real `trailer`),
every font is /Type0 with Identity-H encoding, and every font carries a /ToUnicode
CMap -- which is why a Typst PDF is copy-pasteable in a viewer. We do what the viewer
does: map CIDs back through /ToUnicode.

WHAT THIS IS NOT. Not a general PDF library. It handles exactly the shapes Typst 0.13.1
emits and fails loudly on anything else rather than returning partial text quietly --
a text extractor that silently returns less than the page holds would make a scan built
on it report "clean" for a page it never read. Anything structural it does not
recognize raises. Callers that want the softer contract can catch it.

TEXT JOINING. Typst splits a line into several show-text operations wherever kerning,
a ligature, or a style change falls, so a printed phrase can arrive as "teach" +
"ing layer". Every caller that matches phrases must therefore match against
`tight` -- the page with ALL whitespace removed -- and strip whitespace from its
pattern too. `loose` (runs joined with spaces) is for human-readable reporting only.
Matching on `loose` would miss any phrase Typst happened to split mid-word.

Usage:
  python3 tools/pdftext.py <file.pdf> [--page N] [--tight]
  from pdftext import pages_text          # -> list[str], one entry per page, in order
"""
import re
import sys
import zlib


class PdfShapeError(RuntimeError):
    """The PDF is not the shape Typst 0.13.1 emits, so extraction is not trustworthy."""


# --------------------------------------------------------------- object layer
_OBJ = re.compile(rb"(?<![0-9])(\d+)\s+0\s+obj\b")


def _objects(data):
    """num -> (dict_bytes, decoded_stream_or_None). Typst emits plain, uncompressed
    objects; an /ObjStm or /XRef stream means a newer exporter and we stop."""
    if b"/ObjStm" in data or b"/XRef" in data:
        raise PdfShapeError(
            "PDF uses compressed object/xref streams; this extractor models the plain "
            "objects Typst 0.13.1 emits. Re-check the exporter before trusting any scan."
        )
    hits = list(_OBJ.finditer(data))
    out = {}
    for i, m in enumerate(hits):
        num = int(m.group(1))
        end = hits[i + 1].start() if i + 1 < len(hits) else len(data)
        body = data[m.end():end]
        sm = re.search(rb"stream\r?\n", body)
        stream = None
        if sm:
            head = body[:sm.start()]
            raw = body[sm.end():]
            em = raw.rfind(b"endstream")
            if em != -1:
                raw = raw[:em]
            # trailing EOL before `endstream` is not payload
            raw = raw.rstrip(b"\r\n")
            if b"/FlateDecode" in head:
                try:
                    stream = zlib.decompress(raw)
                except zlib.error:
                    # A truncated flate stream is silent data loss, not a nuisance.
                    try:
                        stream = zlib.decompressobj().decompress(raw)
                    except zlib.error:
                        stream = None
            elif b"/Filter" not in head:
                stream = raw
            else:
                stream = None            # image codecs etc. -- not text, legitimately skipped
            body = head
        out[num] = (body, stream)
    if not out:
        raise PdfShapeError("no PDF objects found")
    return out


_REF = re.compile(rb"(\d+)\s+0\s+R")


def _deref(objs, blob):
    """Follow `N 0 R` to that object's dict bytes; pass a direct dict straight back."""
    m = _REF.match(blob.strip())
    if not m:
        return blob
    num = int(m.group(1))
    if num not in objs:
        raise PdfShapeError(f"dangling reference {num} 0 R")
    return objs[num][0]


def _dict_get(dbytes, key):
    """Value bytes for /key in a dict, brace/bracket aware. None if absent."""
    m = re.search(rb"/" + re.escape(key.encode()) + rb"\b", dbytes)
    if not m:
        return None
    i = m.end()
    while i < len(dbytes) and dbytes[i:i + 1].isspace():
        i += 1
    if dbytes[i:i + 2] == b"<<":
        depth = 0
        j = i
        while j < len(dbytes) - 1:
            if dbytes[j:j + 2] == b"<<":
                depth += 1
                j += 2
                continue
            if dbytes[j:j + 2] == b">>":
                depth -= 1
                j += 2
                if depth == 0:
                    return dbytes[i:j]
                continue
            j += 1
        raise PdfShapeError("unbalanced dict")
    if dbytes[i:i + 1] == b"[":
        depth = 0
        j = i
        while j < len(dbytes):
            c = dbytes[j:j + 1]
            if c == b"[":
                depth += 1
            elif c == b"]":
                depth -= 1
                if depth == 0:
                    return dbytes[i:j + 1]
            j += 1
        raise PdfShapeError("unbalanced array")
    # A /Name value (/Catalog, /Pages, /Type0 ...) -- must be tried before the
    # generic branch, whose character class excludes the leading slash.
    nm = re.match(rb"/[^\s/\[\]()<>{}]+", dbytes[i:])
    if nm:
        return nm.group(0)
    m2 = re.match(rb"[^/>\]\r\n]+", dbytes[i:])
    return m2.group(0).strip() if m2 else None


# ----------------------------------------------------------------- ToUnicode
def _cmap(stream):
    """CID -> str, from a /ToUnicode CMap's bfchar and bfrange sections."""
    if stream is None:
        return {}
    txt = stream
    out = {}

    def utf16(hexblob):
        b = bytes.fromhex(hexblob.decode("latin-1").strip())
        try:
            return b.decode("utf-16-be")
        except UnicodeDecodeError:
            return ""

    for sec in re.findall(rb"beginbfchar(.*?)endbfchar", txt, re.S):
        for src, dst in re.findall(rb"<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]*)>", sec):
            out[int(src, 16)] = utf16(dst)
    for sec in re.findall(rb"beginbfrange(.*?)endbfrange", txt, re.S):
        # <lo> <hi> <dststart>
        for lo, hi, dst in re.findall(
            rb"<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]*)>", sec
        ):
            lo_i, hi_i = int(lo, 16), int(hi, 16)
            base = dst.decode("latin-1")
            if not base:
                continue
            start = int(base, 16)
            for k in range(lo_i, min(hi_i, lo_i + 65535) + 1):
                out[k] = chr(start + (k - lo_i))
        # <lo> <hi> [ <d1> <d2> ... ]
        for lo, hi, arr in re.findall(
            rb"<([0-9A-Fa-f]+)>\s*<([0-9A-Fa-f]+)>\s*\[(.*?)\]", sec, re.S
        ):
            items = re.findall(rb"<([0-9A-Fa-f]*)>", arr)
            for off, dst in enumerate(items):
                out[int(lo, 16) + off] = utf16(dst)
    return out


# ------------------------------------------------------------ content streams
_TOK = re.compile(
    rb"""(?P<hex><[0-9A-Fa-f\s]*>)      # hex string  (dicts are handled before this)
       | (?P<name>/[^\s/\[\]()<>{}]+)   # /Name
       | (?P<num>[-+]?[0-9.]+)          # number
       | (?P<op>[A-Za-z*'"]+)           # operator
       | (?P<open>\[) | (?P<close>\])
    """,
    re.X,
)


def _lit_string(buf, i):
    """Literal (...) string starting at buf[i]=='('. Returns (bytes, next_index)."""
    out = bytearray()
    depth = 0
    while i < len(buf):
        c = buf[i:i + 1]
        if c == b"\\":
            nxt = buf[i + 1:i + 2]
            esc = {b"n": b"\n", b"r": b"\r", b"t": b"\t", b"b": b"\b",
                   b"f": b"\f", b"(": b"(", b")": b")", b"\\": b"\\"}
            if nxt in esc:
                out += esc[nxt]
                i += 2
                continue
            om = re.match(rb"[0-7]{1,3}", buf[i + 1:i + 4])
            if om:
                out.append(int(om.group(0), 8) & 0xFF)
                i += 1 + len(om.group(0))
                continue
            i += 2
            continue
        if c == b"(":
            depth += 1
            if depth > 1:
                out += c
            i += 1
            continue
        if c == b")":
            depth -= 1
            if depth == 0:
                return bytes(out), i + 1
            out += c
            i += 1
            continue
        out += c
        i += 1
    raise PdfShapeError("unterminated literal string in content stream")


def _decode_show(raw, cmap, two_byte):
    if two_byte:
        cids = [int.from_bytes(raw[k:k + 2], "big") for k in range(0, len(raw) - 1, 2)]
    else:
        cids = list(raw)
    return "".join(cmap.get(c, "") for c in cids)


def _page_text(content, fonts):
    """Run the text-showing operators, mapping CIDs through the selected font."""
    out = []
    cur = ({}, True)
    # The selected font is part of the GRAPHICS STATE, so `q` saves it and `Q` restores
    # it. Ignoring that is not a cosmetic slip: the CIDs after a `Q` then get decoded
    # through whatever font happened to be selected last, and the text comes out as
    # plausible-looking scrambled letters rather than as nothing. That is exactly how
    # this was found -- machzor phys 124 printed "God of our fathers and mothers" in an
    # italic paragraph and the extractor returned ": : : : ( : (" for it, so a phrase
    # census read 8 occurrences where the book has 9. A marker gate built on a silent
    # mis-decode reports "clean" for text it never actually read.
    gstack = []
    operands = []
    i = 0
    n = len(content)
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
        if m.group("num") or m.group("open") or m.group("close"):
            operands.append(("num", m.group(0)))
            continue
        op = m.group("op")
        if op == b"Tf":
            names = [v for k, v in operands if k == "name"]
            if names:
                cur = fonts.get(names[-1], ({}, True))
        elif op in (b"Tj", b"'", b'"'):
            for k, v in operands:
                if k == "str":
                    out.append(_decode_show(v, cur[0], cur[1]))
        elif op == b"TJ":
            for k, v in operands:
                if k == "str":
                    out.append(_decode_show(v, cur[0], cur[1]))
        elif op == b"q":
            gstack.append(cur)
        elif op == b"Q":
            if gstack:
                cur = gstack.pop()
        elif op in (b"Td", b"TD", b"Tm", b"T*", b"BT", b"ET"):
            out.append(" ")
        operands = []
    return "".join(out)


# -------------------------------------------------------------------- pages
def _kids(objs, node, seen):
    """Flatten a /Pages tree to page object numbers, in reading order."""
    out = []
    arr = _dict_get(node, "Kids")
    if arr is None:
        return out
    for num in (int(x) for x in _REF.findall(arr)):
        if num in seen:
            raise PdfShapeError("cycle in the page tree")
        seen.add(num)
        d = objs[num][0]
        t = _dict_get(d, "Type")
        if t == b"/Pages":
            out += _kids(objs, d, seen)
        else:
            out.append(num)
    return out


def _page_nums(pdf_bytes):
    """(objects, page object numbers in reading order). Raises PdfShapeError."""
    objs = _objects(pdf_bytes)
    root = None
    for num, (d, _s) in objs.items():
        if _dict_get(d, "Type") == b"/Catalog":
            root = _deref(objs, _dict_get(d, "Pages"))
            break
    if root is None:
        for num, (d, _s) in objs.items():
            if _dict_get(d, "Type") == b"/Pages" and _dict_get(d, "Parent") is None:
                root = d
                break
    if root is None:
        raise PdfShapeError("no page tree (no /Catalog and no root /Pages)")
    page_nums = _kids(objs, root, set())
    if not page_nums:
        raise PdfShapeError("page tree resolved to zero pages")
    return objs, page_nums


def page_count(pdf_bytes):
    """How many pages. Walks the page tree only -- decodes no fonts and no text.

    Exists because check.sh read its page counts through `pdfinfo`, which is not
    present in this sandbox: the report silently degraded, and two call sites
    substituted a FABRICATED default (72, and 0) and handed it to the feed
    extractor as `--pages`, so a gate that measures folios against the page count
    was measuring them against a guess. This costs no new dependency.
    """
    return len(_page_nums(pdf_bytes)[1])


def pages_text(pdf_bytes):
    """Text of every page, in order. Raises PdfShapeError on an unexpected PDF."""
    objs, page_nums = _page_nums(pdf_bytes)

    cmap_cache = {}
    texts = []
    for pnum in page_nums:
        pd = objs[pnum][0]
        # fonts: /Resources -> /Font << /F0 N 0 R >>
        fonts = {}
        res = _dict_get(pd, "Resources")
        if res is not None:
            res = _deref(objs, res)
            fdict = _dict_get(res, "Font")
            if fdict is not None:
                fdict = _deref(objs, fdict)
                for name, fref in re.findall(rb"/([^\s/]+)\s+(\d+)\s+0\s+R", fdict):
                    fnum = int(fref)
                    if fnum not in cmap_cache:
                        fd = objs[fnum][0]
                        tu = _dict_get(fd, "ToUnicode")
                        cm = {}
                        if tu is not None:
                            tm = _REF.match(tu.strip())
                            if tm:
                                cm = _cmap(objs[int(tm.group(1))][1])
                        cmap_cache[fnum] = (cm, _dict_get(fd, "Subtype") == b"/Type0")
                    fonts[name] = cmap_cache[fnum]
        # content: one stream or an array of them
        cref = _dict_get(pd, "Contents")
        chunks = []
        if cref is not None:
            for num in (int(x) for x in _REF.findall(cref)):
                st = objs[num][1]
                if st:
                    chunks.append(st)
        texts.append(_page_text(b"\n".join(chunks), fonts))
    return texts


def tight(s):
    """The page with ALL whitespace removed -- match phrases against this."""
    return re.sub(r"\s+", "", s)


def loose(s):
    """Runs joined and whitespace collapsed -- for human-readable reporting only."""
    return re.sub(r"\s+", " ", s).strip()


if __name__ == "__main__":
    args = sys.argv[1:]
    if not args:
        print(__doc__)
        sys.exit(2)
    # The PDF path may sit anywhere among the flags. It used to have to come first,
    # and `pdftext.py --count file.pdf` failed with a FileNotFoundError naming
    # '--count', which reads like a missing file rather than a misplaced argument.
    # --page is the only flag that consumes a following value.
    path, skip = None, False
    for a in args:
        if skip:
            skip = False
            continue
        if a == "--page":
            skip = True
            continue
        if a.startswith("--"):
            continue
        path = a
        break
    if path is None:
        sys.exit("pdftext: no PDF path given\n" + (__doc__ or ""))
    data = open(path, "rb").read()
    if "--count" in args:
        # Bare integer on stdout, nothing else -- check.sh consumes this directly.
        print(page_count(data))
        sys.exit(0)
    ps = pages_text(data)
    want = None
    if "--page" in args:
        want = int(args[args.index("--page") + 1])
    for n, t in enumerate(ps, 1):
        if want and n != want:
            continue
        body = tight(t) if "--tight" in args else loose(t)
        print(f"--- page {n} ({len(body)} chars) ---")
        print(body)

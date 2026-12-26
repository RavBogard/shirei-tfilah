#!/usr/bin/env python3
"""ink_gate.py — the near-blank gate (R-0803-236 (i)). Stdlib only.

R-0803-224 says the shofar service ships with no near-blank pages. R-0803-233 goes
further and makes it book-wide and permanent: *"i do not want, ever full blank pages
like that to begin sections. feels really wasteful."* A section gets a fresh page
carrying its title, with everything flowing beneath it — never a blank leaf. Both were
verified once, by hand, at the moment they were ruled. This gate is what keeps them
true on every build afterwards.

WHAT IT MEASURES. Per page, the fraction of pixels whose ITU-R 601 luma
(0.299R + 0.587G + 0.114B, the same "grayscale" every imaging library means by the
word) falls below 235, rendered at 100dpi. A page under 0.5% is near-blank and FAILs.
The proxy is not invented here: it was validated 2026-08-12 in the container-mirror
harness, where it reproduced that sitting's near-blank list (187/189/193/195) exactly
(COWORK-FIELD-NOTES.md, "The container mirror" — now archived under
planning/2026-09-19-governance-retirement/), and this implementation reproduces the
same four on the same tree. The proxy is reused verbatim and deliberately NOT re-derived.

THE BAND IS 0.5%, AND IT WAS RULED, NOT TUNED. That sitting's working figure was 2%,
calibrated against four pages on one tree and never against the corpus. Run book-wide it
flagged 21 pages, and they fell into two classes with NOTHING in 469 pages between them:
two genuinely blank versos at 0.07%, and designed-sparse pages — compact section openers,
whose whole content is the accordion rail at 6.5-7.2pt — from 0.89% up. Code measured the
gap and handed the choice back rather than picking a number (R-0803-167); Daniel ruled
0.5%, which sits in the empty gap, ~7x above a blank leaf and ~1.8x below the sparsest
page the book means to print (R-0803-239). The two blank versos were then fixed by adding
ink, not by widening the band.

NO EXEMPTIONS. The 2026-08-12b audit ran with "section-divider pages exempt" and used
that reading to excuse 182/183 as "the section-divider's own facing blank." R-0803-233
revoked the exemption, so the gate that enforces it may not carry the exemption either.
Every page of every volume is measured, front matter included. If a threshold ever
looks wrong, that is a finding to hand back (R-0803-167) — not a number to tune until
the gate goes green.

WHY IT RASTERISES, AND WHY IN PURE PYTHON. Ink coverage is a question about the printed
surface, so it is asked of pixels, not of the content stream — bleed_gate.py already
covers the vector-precision questions. Typst exports PNG natively at a chosen ppi, so
no poppler/pdftoppm is needed (there is none here; see pngall.sh's header). The
interpreter check.sh runs on has no pip module at all (R-0803-157), hence no PIL and no
numpy — so the PNG decoder below is written on zlib and itertools, which are stdlib.
It costs ~0.07s/page to decode, measured. Like pdftext.py and bleed_gate.py, anything
structural it does not recognise RAISES rather than quietly returning less than the page
holds: a gate that silently reads half a page reports "clean" for ink it never saw.

Usage:
  python3 tools/ink_gate.py --entry typst/shirei-tshuvah-FULL.typ --slug shirei-tshuvah \
      --typst /tmp/typst-bin/typst --font-path fonts [--ppi 100] [--band 2.0]

Exit 0 iff every page of the volume carries at least `band` percent ink.
"""
import argparse
import glob
import os
import shutil
import struct
import subprocess
import sys
import tempfile
import zlib
from itertools import accumulate

PPI = 100          # validated proxy — do not re-derive (see docstring)
BAND = 0.5         # percent; a page below this is near-blank (R-0803-239)
LUMA = 235         # a pixel darker than this counts as ink

_WR = [299 * v for v in range(256)]
_WG = [587 * v for v in range(256)]
_WB = [114 * v for v in range(256)]
_LIMIT = LUMA * 1000

_CHANNELS = {0: 1, 2: 3, 4: 2, 6: 4}      # greyscale, RGB, greyscale+A, RGBA


class PngShapeError(Exception):
    """The PNG is not the shape this gate knows how to read — never swallowed."""


def _read_png(path):
    """Return (width, height, colour_type, decompressed_scanlines). Stdlib only."""
    with open(path, "rb") as fh:
        data = fh.read()
    if data[:8] != b"\x89PNG\r\n\x1a\n":
        raise PngShapeError(f"{path}: not a PNG")
    pos, idat, hdr = 8, [], None
    while pos < len(data):
        (length,) = struct.unpack(">I", data[pos:pos + 4])
        kind = data[pos + 4:pos + 8]
        if kind == b"IHDR":
            hdr = struct.unpack(">IIBBBBB", data[pos + 8:pos + 21])
        elif kind == b"IDAT":
            idat.append(data[pos + 8:pos + 8 + length])
        pos += 12 + length
    if hdr is None:
        raise PngShapeError(f"{path}: no IHDR")
    w, h, depth, ctype, comp, filt, interlace = hdr
    if depth != 8:
        raise PngShapeError(f"{path}: bit depth {depth}, expected 8")
    if interlace != 0:
        raise PngShapeError(f"{path}: interlaced PNGs are not read by this gate")
    if ctype not in _CHANNELS:
        raise PngShapeError(f"{path}: colour type {ctype}")
    raw = zlib.decompress(b"".join(idat))
    stride = w * _CHANNELS[ctype]
    if len(raw) != (stride + 1) * h:
        raise PngShapeError(
            f"{path}: {len(raw)} scanline bytes, expected {(stride + 1) * h}")
    return w, h, ctype, raw


def _unfilter(kind, row, prev, bpp):
    """Reconstruct one scanline. All five PNG filter types, so a change in what typst
    emits (it emits Sub today) cannot silently produce garbage instead of a failure."""
    if kind == 0:
        return row
    out = bytearray(row)
    if kind == 1:                                    # Sub
        for i in range(bpp, len(out)):
            out[i] = (out[i] + out[i - bpp]) & 255
    elif kind == 2:                                  # Up
        for i in range(len(out)):
            out[i] = (out[i] + prev[i]) & 255
    elif kind == 3:                                  # Average
        for i in range(len(out)):
            left = out[i - bpp] if i >= bpp else 0
            out[i] = (out[i] + ((left + prev[i]) >> 1)) & 255
    elif kind == 4:                                  # Paeth
        for i in range(len(out)):
            a = out[i - bpp] if i >= bpp else 0
            b = prev[i]
            c = prev[i - bpp] if i >= bpp else 0
            p = a + b - c
            pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
            pr = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
            out[i] = (out[i] + pr) & 255
    else:
        raise PngShapeError(f"unknown PNG filter type {kind}")
    return bytes(out)


try:                                   # optional accelerator; see _flags_numpy
    import numpy as _np
except ImportError:                    # the stdlib path below is complete on its own
    _np = None
if os.environ.get("INK_GATE_NUMPY", "") == "0":
    _np = None


def _flags_numpy(w, h, nch, stride, grey, raw):
    """The same flags as the stdlib walk in _flags, computed by numpy when it is installed.

    Daniel, 2026-11-17: dependencies are allowed where they buy speed. This one is OPTIONAL:
    with numpy absent, or INK_GATE_NUMPY=0, the stdlib decoder runs and gives the same
    bytes — it is the reference, and the audit proved the two agree on every page of four
    volumes. Handles exactly the case typst emits (every scanline Sub-filtered) and returns
    None for anything else, so an unexpected filter still goes through the general
    reconstruction instead of being guessed at. Sub is a per-channel running sum mod 256
    along the row, which is a uint8 cumsum; the ink test is the same integer arithmetic
    (299R + 587G + 114B < LUMA*1000), not a float luma.
    """
    if _np is None:
        return None
    a = _np.frombuffer(raw, dtype=_np.uint8).reshape(h, stride + 1)
    if not (a[:, 0] == 1).all():
        return None
    px = _np.cumsum(a[:, 1:].reshape(h, w, nch), axis=1, dtype=_np.uint8)
    if grey:
        flags = px[:, :, 0] < LUMA
    else:
        c = px[:, :, :3].astype(_np.int32)
        flags = (299 * c[:, :, 0] + 587 * c[:, :, 1] + 114 * c[:, :, 2]) < _LIMIT
    return flags.astype(_np.uint8).tobytes()


def _flags(path):
    """Decode one page into (w, h, flags): one byte per pixel, 1 where the pixel is ink
    (darker than LUMA). The Sub-filtered RGB(A) case — which is every page typst emits
    today — runs on itertools.accumulate at C speed; the other filter types fall back to
    the general reconstruction above."""
    w, h, ctype, raw = _read_png(path)
    nch = _CHANNELS[ctype]
    stride = w * nch
    grey = ctype in (0, 4)
    fast = _flags_numpy(w, h, nch, stride, grey, raw)
    if fast is not None:
        return w, h, fast
    out = []
    prev = bytes(stride)
    for y in range(h):
        off = y * (stride + 1)
        kind = raw[off]
        row = raw[off + 1:off + 1 + stride]
        # Only Up/Average/Paeth read the row above, so a Sub row is reconstructed
        # byte-by-byte only when the NEXT row will actually need it.
        nxt = raw[(y + 1) * (stride + 1)] if y + 1 < h else 0
        if kind == 1 and nxt not in (2, 3, 4):
            # per-channel prefix sum mod 256 — Sub, done at C speed
            if grey:
                out.append(bytes(1 if (v & 255) < LUMA else 0
                                 for v in accumulate(row[0::nch])))
            else:
                out.append(bytes(
                    1 if _WR[x & 255] + _WG[y_ & 255] + _WB[z & 255] < _LIMIT else 0
                    for x, y_, z in zip(accumulate(row[0::nch]),
                                        accumulate(row[1::nch]),
                                        accumulate(row[2::nch]))))
            continue
        rec = _unfilter(kind, row, prev, nch)
        if grey:
            out.append(bytes(1 if v < LUMA else 0 for v in rec[0::nch]))
        else:
            out.append(bytes(1 if _WR[x] + _WG[y_] + _WB[z] < _LIMIT else 0
                             for x, y_, z in zip(rec[0::nch], rec[1::nch], rec[2::nch])))
        prev = rec
    return w, h, b"".join(out)


def ink_mask(path):
    """(w, h, flags) for one rendered page, decoded ONCE and kept beside the PNG.

    Decoding a page in stdlib Python is the gate's single largest cost, and two gates ask
    the same question of the same pixel — is it ink? — before counting different regions:
    ink_fraction counts the sheet, furniture_scan.body_ink counts the body window. So the
    answer is written as `<page>.png.mask` (zlib of a 1-byte-per-pixel flag row, behind
    the width and height) and the second gate reads it instead of decoding the PNG again.
    The mask lives and dies with the PNG it describes: same directory, and render_pages
    clears that directory before any re-render, so a mask can never outlive its page. A
    mask that is missing, unreadable or the wrong size is simply recomputed.
    """
    mpath = path + ".mask"
    try:
        with open(mpath, "rb") as fh:
            blob = zlib.decompress(fh.read())
        w, h = struct.unpack(">II", blob[:8])
        if len(blob) == 8 + w * h:
            return w, h, blob[8:]
    except (OSError, zlib.error, struct.error):
        pass
    w, h, flags = _flags(path)
    try:
        tmp = "%s.%d.tmp" % (mpath, os.getpid())
        with open(tmp, "wb") as fh:
            fh.write(zlib.compress(struct.pack(">II", w, h) + flags, 1))
        os.replace(tmp, mpath)
    except OSError:
        pass                     # the cache is an economy, never a requirement
    return w, h, flags


def ink_fraction(path):
    """Percent of pixels darker than LUMA."""
    w, h, flags = ink_mask(path)
    return 100.0 * flags.count(1) / (w * h)


def alpha_is_opaque(path):
    """Every page must be fully opaque, or the luma above is measured against nothing.
    Typst floods the page with PARCH, so this holds — but it is checked, not assumed."""
    w, h, ctype, raw = _read_png(path)
    if ctype not in (4, 6):
        return True
    nch = _CHANNELS[ctype]
    stride = w * nch
    prev = bytes(stride)
    for y in range(h):
        off = y * (stride + 1)
        rec = _unfilter(raw[off], raw[off + 1:off + 1 + stride], prev, nch)
        if min(rec[nch - 1::nch]) != 255:
            return False
        prev = rec
    return True


def map_pages(fn, *iterables):
    """Ordered map of a per-page measure over every core.

    The PNG decoder here is pure stdlib Python, and measuring a page costs more than
    rendering it (80pp Friday volume, measured 2026-11-17: 3.7s to render, 5.1s to
    measure). Each page is independent, so the measure fans out; results come back in
    page order, so every line the gate prints is unchanged. INK_GATE_JOBS=1 forces the
    serial path, which is also the fallback if a pool cannot start.
    """
    jobs = int(os.environ.get("INK_GATE_JOBS", "0") or 0) or (os.cpu_count() or 1)
    if jobs > 1:
        try:
            from concurrent.futures import ProcessPoolExecutor
            pool = ProcessPoolExecutor(max_workers=jobs)
        except (ImportError, OSError):
            pool = None
        if pool is not None:
            with pool:
                return list(pool.map(fn, *iterables, chunksize=4))
    return list(map(fn, *iterables))


def render_pages(args, prefix):
    """Render every page of args.entry to PNG. Returns (dir, owned, proc).

    Without --png-dir this renders into a fresh temp dir the caller deletes (owned=True),
    exactly as before. With --png-dir, the pages live in <png-dir>/<slug>/ and are NOT
    deleted, so a second gate handed the same --png-dir reuses them instead of paying for
    the same rasterization again (ink_gate and furniture_scan issue the identical render;
    together it was 44% of the gate). A stamp records the entry and ppi the pages were
    rendered at; a missing or different stamp re-renders. The stamp cannot see a SOURCE
    change, so the caller must hand a directory that is fresh for this run (mktemp -d) —
    never a path that outlives the tree it was rendered from. proc is None on a reuse.
    """
    if not getattr(args, "png_dir", ""):
        tmp = tempfile.mkdtemp(prefix=prefix)
        owned = True
    else:
        tmp = os.path.join(args.png_dir, args.slug)
        owned = False
        stamp = os.path.join(tmp, ".rendered")
        want = f"{os.path.abspath(args.entry)}\n{args.ppi:g}\n"
        try:
            with open(stamp, encoding="utf-8") as fh:
                if fh.read() == want and glob.glob(os.path.join(tmp, "p*.png")):
                    return tmp, owned, None
        except OSError:
            pass
        shutil.rmtree(tmp, ignore_errors=True)
        os.makedirs(tmp)
    proc = subprocess.run(
        [args.typst, "compile", "--font-path", args.font_path,
         "--format", "png", "--ppi", str(args.ppi),
         args.entry, os.path.join(tmp, "p{0p}.png")],
        capture_output=True, text=True)
    if not owned and proc.returncode == 0:
        with open(os.path.join(tmp, ".rendered"), "w", encoding="utf-8") as fh:
            fh.write(f"{os.path.abspath(args.entry)}\n{args.ppi:g}\n")
    return tmp, owned, proc


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--entry", required=True)
    ap.add_argument("--slug", required=True)
    ap.add_argument("--typst", default="/tmp/typst-bin/typst")
    ap.add_argument("--font-path", default="fonts")
    ap.add_argument("--ppi", type=float, default=PPI)
    ap.add_argument("--band", type=float, default=BAND)
    ap.add_argument("--png-dir", default="",
                    help="a directory fresh for THIS run; pages are rendered into "
                         "<png-dir>/<slug>/ once and reused by any gate given the same dir")
    ap.add_argument("--verbose", action="store_true",
                    help="print every page's ink fraction, not just failures")
    args = ap.parse_args()

    tmp, owned, proc = render_pages(args, "inkgate-")
    try:
        if proc is not None and proc.returncode != 0:
            print(f"   FAIL ink/render — {args.slug}: PNG export failed")
            sys.stderr.write(proc.stderr[-2000:])
            return 1
        pages = sorted(glob.glob(os.path.join(tmp, "p*.png")))
        if not pages:
            print(f"   FAIL ink/render — {args.slug}: no pages exported")
            return 1
        if not alpha_is_opaque(pages[0]):
            print(f"   FAIL ink/alpha — {args.slug}: page 1 is not opaque; the "
                  f"luma measure below would be meaningless")
            return 1
        bad = []
        lowest = []
        for i, frac in enumerate(map_pages(ink_fraction, pages), 1):
            lowest.append((frac, i))
            if args.verbose:
                print(f"        p{i:<4d} {frac:6.2f}%")
            if frac < args.band:
                bad.append((i, frac))
        lowest.sort()
        if bad:
            print(f"   FAIL ink/near-blank — {args.slug}: {len(bad)} page(s) below "
                  f"{args.band:g}% ink at {args.ppi:g}dpi:")
            for i, frac in bad[:20]:
                print(f"          - page {i}: {frac:.2f}%")
            print("          (R-0803-224/233 — a page may not be near-blank, and a "
                  "section may not open onto one; NO divider exemption. This is a "
                  "finding, not a threshold to tune: R-0803-167)")
            return 1
        floor = ", ".join(f"p{i}={f:.2f}%" for f, i in lowest[:3])
        print(f"   OK   ink/near-blank — {args.slug}: {len(pages)}pp, every page "
              f"carries ink; sparsest {floor} (band {args.band:g}%)")
        return 0
    finally:
        if owned:
            shutil.rmtree(tmp, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())

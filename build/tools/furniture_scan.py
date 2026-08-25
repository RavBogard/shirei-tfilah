#!/usr/bin/env python3
"""furniture_scan.py — the furniture-only page instrument (R-0803-400). Stdlib only.

WHY THIS EXISTS. R-0803-233 is a ruling about wasted paper: *"i do not want, ever full
blank pages like that to begin sections. feels really wasteful."* tools/ink_gate.py
enforces it by measuring ink across the WHOLE page — and that is exactly why it cannot
see the page R-0803-233 is about. On 2026-08-16, WAVE-A1's held §3 produced evening
physical p51: rail, fore-edge tab, rail caption, folio number — and not one word of
prayer. It measured 1.19% ink, the second-sparsest page in the volume, comfortably above
the 0.5% band, and the ink gate passed it. The failure was caught by the feed gate's
folio bookkeeping (unclaimed folio 45) — by accident, and only because that page also
happened to break folio continuity. A page that is furniture-only but folio-clean would
have shipped.

WHAT IT MEASURES. The same rasterization and the same ink proxy as ink_gate.py —
ITU-R 601 luma below 235 at 100dpi, reused verbatim, deliberately NOT re-derived
(R-0803-239 ruled that band off measured data; see ink_gate.py's docstring) — but
restricted to the BODY REGION: the text block, with every furniture zone masked out.
The rail, the fore-edge bleed tab and the rail caption all live inside the 1.25in outer
margin (RAILW=0.98in flush to the trim, GUT=0.27in gutter — and the ritual glyph is
placed into that same gutter); the folio and footer live in the 1.05in bottom margin.
So masking the four page margins masks all of them at once, by the book's own geometry
rather than by a hand-drawn zone list. Footnotes are INSIDE the body region and count as
body ink — deliberately: the target class is a page with no text at all, not a sparse one.

TWO DENOMINATORS, BOTH REPORTED, NO BAND RULED. The body region is ~57% of the sheet, so
one amount of ink reads ~1.75x higher as a fraction of the body than as a fraction of the
page. R-0803-239's 0.5% was calibrated against whole-page fractions, so it does not
transfer to a body-relative measure by assumption. Every page therefore reports both
fractions, and the run prints the sorted sparsest tail, so a band can be ruled off the
same kind of measured two-class gap that produced 0.5% in the first place. The --band
default below is a REPORTING threshold for legibility, not a ruled number.

TWO MODES. Without --allowlist this is the report-only census R-0803-400 ordered: exit 0
whether or not pages flag, because enforcement waited on the census itself. WITH
--allowlist it has teeth (R-0803-407 P2b): the ruled population passes, anything NEW
fails. Exit 1 is also reserved for the instrument itself failing — a render that dies or
a PNG shape it does not recognise — because a broken
instrument that reports "clean" is worse than no instrument. Like ink_gate.py, anything
structural it does not recognise RAISES rather than quietly measuring less than the page
holds.

Usage:
  python3 tools/furniture_scan.py --entry typst/shirei-shabbat-FULL.typ --slug shabbat-maariv \
      --typst /tmp/typst-bin/typst --font-path fonts [--ppi 100] [--band 0.5] \
      [--lowest 12] [--folio-offset 6] [--allowlist tests/furniture-allowlist.json]
"""
import argparse
import glob
import json
import os
import shutil
import subprocess
import sys
import tempfile
from itertools import accumulate

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ink_gate  # noqa: E402  — the rasterization and the ink proxy are reused, not re-derived

PPI = 100          # same as ink_gate; the validated proxy is 100dpi
BAND = 0.5         # percent of the BODY region — a reporting threshold, NOT a ruled band

# The locked page geometry, from build/typst/book.typ (MARGIN-OUT / inside / top /
# bottom in the `set page` of #let book, and BLEEDW). Inches.
TRIM_W, TRIM_H = 7.0, 10.0
MARGIN_OUT, MARGIN_IN = 1.25, 0.85
MARGIN_TOP, MARGIN_BOT = 0.8, 1.05
BLEEDW = 0.125


class GeometryError(Exception):
    """The rendered sheet is not the shape this instrument knows how to mask."""


def body_rect(w, h, ppi, page):
    """Pixel half-open rect (x0, x1, y0, y1) of the text block on physical `page`.

    book.typ binds on the right and derives the outer edge as
    `outer-right = calc.even(here().page())` — even physical pages carry the outer
    margin (and therefore the rail, the tab and the caption) on the RIGHT. That one
    expression is the whole parity rule; it is read from the book, not guessed.

    With bleed on, the media box grows by BLEEDW on every side AND every margin grows
    by the same BLEEDW, so the body rect is the no-bleed rect translated by BLEEDW.
    The offset is recovered from the sheet's own size rather than from a flag.
    """
    trim = (int(round(TRIM_W * ppi)), int(round(TRIM_H * ppi)))
    bled = (int(round((TRIM_W + 2 * BLEEDW) * ppi)),
            int(round((TRIM_H + 2 * BLEEDW) * ppi)))
    if (w, h) == trim:
        bl = 0.0
    elif (w, h) == bled:
        bl = BLEEDW
    else:
        raise GeometryError(
            f"sheet is {w}x{h}px at {ppi:g}dpi; expected {trim[0]}x{trim[1]} (trim) "
            f"or {bled[0]}x{bled[1]} (trim+bleed). The mask below would be wrong.")
    outer_right = page % 2 == 0
    left = (MARGIN_IN if outer_right else MARGIN_OUT) + bl
    right = (MARGIN_OUT if outer_right else MARGIN_IN) + bl
    x0 = int(round(left * ppi))
    x1 = w - int(round(right * ppi))
    y0 = int(round((MARGIN_TOP + bl) * ppi))
    y1 = h - int(round((MARGIN_BOT + bl) * ppi))
    if not (0 < x0 < x1 <= w and 0 < y0 < y1 <= h):
        raise GeometryError(f"degenerate body rect ({x0},{x1},{y0},{y1}) on {w}x{h}px")
    return x0, x1, y0, y1


def body_ink(path, page, ppi):
    """Return (body_ink_px, body_px, page_ink_px, page_px) for one rendered page.

    The scanline walk mirrors ink_gate.ink_fraction: typst emits Sub-filtered rows, and
    a Sub row is a per-channel prefix sum mod 256, which accumulate() does at C speed.
    Rows above and below the body window are still walked (never skipped) so the
    Up/Average/Paeth reconstruction chain stays intact if typst ever changes filter.
    """
    w, h, ctype, raw = ink_gate._read_png(path)
    nch = ink_gate._CHANNELS[ctype]
    stride = w * nch
    grey = ctype in (0, 4)
    x0, x1, y0, y1 = body_rect(w, h, ppi, page)
    WR, WG, WB, LIM, LUMA = (ink_gate._WR, ink_gate._WG, ink_gate._WB,
                             ink_gate._LIMIT, ink_gate.LUMA)
    body = 0
    total = 0
    prev = bytes(stride)
    for y in range(h):
        off = y * (stride + 1)
        kind = raw[off]
        row = raw[off + 1:off + 1 + stride]
        nxt = raw[(y + 1) * (stride + 1)] if y + 1 < h else 0
        if kind == 1 and nxt not in (2, 3, 4):
            if grey:
                px = [v & 255 for v in accumulate(row[0::nch])]
                flags = [1 if v < LUMA else 0 for v in px]
            else:
                flags = [1 if WR[r & 255] + WG[g & 255] + WB[b & 255] < LIM else 0
                         for r, g, b in zip(accumulate(row[0::nch]),
                                            accumulate(row[1::nch]),
                                            accumulate(row[2::nch]))]
        else:
            rec = ink_gate._unfilter(kind, row, prev, nch)
            if grey:
                flags = [1 if v < LUMA else 0 for v in rec[0::nch]]
            else:
                flags = [1 if WR[r] + WG[g] + WB[b] < LIM else 0
                         for r, g, b in zip(rec[0::nch], rec[1::nch], rec[2::nch])]
            prev = rec
        total += sum(flags)
        if y0 <= y < y1:
            body += sum(flags[x0:x1])
    return body, (x1 - x0) * (y1 - y0), total, w * h


def identity_ruled(candidates, ent, args):
    """Which flagged leaves are RULED PAPER by IDENTITY (R-0803-494(2)).

    THE ONE NAMED EXCEPTION TO R-0803-485(1), and the reason it is keyed this way.
    R-0803-243.1/-298 gave the machzor a deliberate leaf of breathing room immediately
    before Un'taneh Tokef's who-shall-live facing display — Daniel's original praised
    design. R-0803-485(1) then forbade blank interior versos absolutely, which took that
    leaf with it. R-0803-494(2) restores it SCOPED: whenever parity places a leaf before
    that display it is deliberate and legal; when parity does not, no leaf exists.

    NO FUTURE WAVE RE-TUNES THIS LEAF.

    So the fixture must be true in BOTH states and must never assert the leaf's presence.
    That rules out a page number twice over: a page-anchored entry goes stale on the next
    reflow (the defect class this whole file's `pages` key exists to work around), and it
    would also claim the leaf exists when parity has not placed one.

    The identity used instead is the fixture's `ruled_leaves`: a unit id (AR-3, the
    identity that survives a reflow) plus a text fingerprint of the display itself. A
    flagged leaf is ruled iff the page immediately AFTER it carries that fingerprint. The
    leaf sits INSIDE the named unit rather than before it — the display is that unit's
    climax, not its opening — so the unit id alone cannot locate it, and the fingerprint is
    what pins the display. Both are properties of the text, not of the pagination.

    Costs one PDF compile, and only when a flagged page is not already in `phys`. The
    common case — nothing flagged, or everything ruled by page — pays nothing. This is the
    feed-free form of the refinement this tool's docstring names as unbuilt.
    """
    leaves = ent.get("ruled_leaves") or []
    if not candidates or not leaves:
        return set(), []
    tmp = tempfile.mkdtemp(prefix="furniture-id-")
    try:
        pdf = os.path.join(tmp, "v.pdf")
        proc = subprocess.run(
            [args.typst, "compile", "--font-path", args.font_path, args.entry, pdf],
            capture_output=True, text=True)
        if proc.returncode != 0:
            raise GeometryError(
                "identity check could not compile a PDF to read; refusing to guess "
                "whether a flagged leaf is the ruled one")
        here = os.path.dirname(os.path.abspath(__file__))
        ruled, notes = set(), []
        for page in candidates:
            got = subprocess.run(
                [sys.executable, os.path.join(here, "pdftext.py"), pdf,
                 "--page", str(page + 1)], capture_output=True)
            after = got.stdout.decode("utf-8", "replace")
            for leaf in leaves:
                fp = leaf.get("display_fingerprint") or ""
                if fp and fp in after:
                    ruled.add(page)
                    notes.append(
                        "   OK   furniture/ruled-paper — %s: physical %d is RULED PAPER "
                        "by identity, not by page number — the leaf parity placed before "
                        "%s (R-0803-494(2); no future wave re-tunes this leaf)"
                        % (args.slug, page, leaf.get("unit_id", "?")))
                    break
        return ruled, notes
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--entry", required=True)
    ap.add_argument("--slug", required=True)
    ap.add_argument("--typst", default="/tmp/typst-bin/typst")
    ap.add_argument("--font-path", default="fonts")
    ap.add_argument("--ppi", type=float, default=PPI)
    ap.add_argument("--band", type=float, default=BAND,
                    help="report a page whose BODY ink falls below this percent of the "
                         "body region (reporting threshold; no band is ruled yet)")
    ap.add_argument("--lowest", type=int, default=12,
                    help="how many sparsest bodies to print, so a band can be ruled "
                         "off a measured gap rather than a guess")
    ap.add_argument("--folio-offset", type=int, default=None,
                    help="physical page minus printed folio, if known; annotates the "
                         "report with folios as well as physical pages")
    ap.add_argument("--allowlist", default="",
                    help="tests/furniture-allowlist.json — ENFORCING mode (R-0803-407 P2b). "
                         "Without it this stays the report-only census R-0803-400 ordered.")
    ap.add_argument("--verbose", action="store_true")
    args = ap.parse_args()

    tmp = tempfile.mkdtemp(prefix="furniture-")
    try:
        proc = subprocess.run(
            [args.typst, "compile", "--font-path", args.font_path,
             "--format", "png", "--ppi", str(args.ppi),
             args.entry, os.path.join(tmp, "p{0p}.png")],
            capture_output=True, text=True)
        if proc.returncode != 0:
            print(f"   ERROR furniture/render — {args.slug}: PNG export failed")
            sys.stderr.write(proc.stderr[-2000:])
            return 1
        pages = sorted(glob.glob(os.path.join(tmp, "p*.png")),
                       key=lambda p: int(os.path.basename(p)[1:-4]))
        if not pages:
            print(f"   ERROR furniture/render — {args.slug}: no pages exported")
            return 1

        rows = []
        for png in pages:
            i = int(os.path.basename(png)[1:-4])
            b, bpx, t, tpx = body_ink(png, i, args.ppi)
            rows.append((100.0 * b / bpx, 100.0 * b / tpx, 100.0 * t / tpx, i))
            if args.verbose:
                print(f"        p{i:<4d} body {rows[-1][0]:6.2f}%  "
                      f"(={rows[-1][1]:5.2f}% of sheet)  sheet {rows[-1][2]:6.2f}%")

        w0, h0 = ink_gate._read_png(pages[0])[:2]
        x0, x1, y0, y1 = body_rect(w0, h0, args.ppi, 1)
        sheet_px = w0 * h0

        def label(i):
            if args.folio_offset is None:
                return f"page {i}"
            f = i - args.folio_offset
            return f"page {i} (folio {f})" if f > 0 else f"page {i} (front matter)"

        flagged = sorted((r for r in rows if r[0] < args.band), key=lambda r: r[3])
        print(f"   REPORT furniture/body-ink — {args.slug}: {len(rows)}pp; body region "
              f"{x1 - x0}x{y1 - y0}px of {sheet_px}px sheet "
              f"({100.0 * ((x1 - x0) * (y1 - y0)) / sheet_px:.0f}% of the sheet), "
              f"{len(flagged)} page(s) below {args.band:g}% body ink")
        for bodyp, sheetshare, sheetp, i in flagged:
            furn = (100.0 - 100.0 * sheetshare / sheetp) if sheetp else 100.0
            print(f"          - {label(i)}: body {bodyp:.2f}% · sheet {sheetp:.2f}% "
                  f"— furniture carries {furn:.0f}% of this page's ink")
        tail = sorted(rows)[:max(0, args.lowest)]
        if tail:
            print("          sparsest bodies (body% · sheet%): " + ", ".join(
                f"{label(i).replace('page ', 'p')}={bodyp:.2f}·{sheetp:.2f}"
                for bodyp, _s, sheetp, i in tail))
        if not args.allowlist:
            print("          (R-0803-400 — report-only. The ink gate measures the whole "
                  "sheet and so cannot see a page whose only ink is furniture.)")
            return 0

        # ---- ENFORCING (R-0803-407 P2b) ------------------------------------------
        # The ruled population is allowed; anything NEW fails. Two measured facts make
        # this less simple than it sounds:
        #
        # 1. The identities are PAGES, and pagination is lane-dependent. This book is 263
        #    pages with the licensed JPS reading translations and 259 without, and the
        #    furniture-only set differs past the Torah service — 12 pages against 11. CI
        #    has no licensed file, so CI measures the other lane. An identity list is only
        #    meaningful at the pagination it was measured at, which is why every entry in
        #    tests/furniture-allowlist.json records its own `pages`.
        # 2. At any OTHER pagination the honest check is the one that still holds: the
        #    population may not GROW. So the gate falls back to a count ceiling and says so
        #    in the report, naming both page counts. It never silently passes, and it never
        #    fails a volume for being a legitimately different build.
        #
        # The better identity — "the blank leaf before <unit>", read from the feed — would
        # be lane-independent and need no page-count key. Named in
        # HANDOFF-CODE-RUNWAY-2-RETURN-2026-08-17.md §P2b as the next refinement, not built
        # here: it puts a feed query inside an instrument that today needs only a render.
        try:
            with open(args.allowlist, encoding="utf-8") as fh:
                al = json.load(fh)
        except FileNotFoundError:
            print(f"   FAIL furniture/allowlist — {args.slug}: {args.allowlist} not found; "
                  f"refusing to enforce against nothing")
            return 1
        ent = al.get(args.slug)
        if ent is None:
            print(f"   FAIL furniture/allowlist — {args.slug}: no entry in "
                  f"{os.path.basename(args.allowlist)}. A volume in the gate with no ruled "
                  f"population cannot be enforced; measure it and add one.")
            return 1
        allowed = set(ent.get("phys") or [])
        at_pages = ent.get("pages")
        found = {i for _b, _s, _sh, i in flagged}
        # R-0803-494(2): a leaf ruled by IDENTITY is legal at ANY pagination, so it joins
        # `allowed` only when it actually appears. Resolving it here rather than listing it
        # in the fixture's `phys` is precisely what keeps the fixture from asserting the
        # leaf's presence — absent, there is nothing to add and nothing goes stale.
        by_id, id_notes = identity_ruled(sorted(found - allowed), ent, args)
        for line in id_notes:
            print(line)
        allowed |= by_id
        if at_pages == len(rows):
            new_pages = sorted(found - allowed)
            gone = sorted(allowed - found)
            if new_pages:
                print(f"   FAIL furniture/enforce — {args.slug}: {len(new_pages)} NEW "
                      f"furniture-only page(s) outside the ruled population: physical "
                      f"{new_pages}")
                print(f"          Ruled at {at_pages}pp: {sorted(allowed)}. A page carrying "
                      f"rail, tab, caption and folio and not one word of prayer is "
                      f"R-0803-233's wasted leaf. Fix the page — or, if the leaf is ruled, "
                      f"add it to {os.path.basename(args.allowlist)} in the same commit as "
                      f"the ruling.")
                return 1
            note = (f"; {len(gone)} ruled page(s) now carry body text (physical {gone}) — "
                    f"shrink the list" if gone else "")
            print(f"   OK   furniture/enforce — {args.slug}: {len(found)} furniture-only "
                  f"page(s), every one in the ruled population at {at_pages}pp{note}")
            return 0
        if len(found) > len(allowed):
            print(f"   FAIL furniture/enforce — {args.slug}: {len(found)} furniture-only "
                  f"page(s) at {len(rows)}pp, above the ruled population of "
                  f"{len(allowed)} (measured at {at_pages}pp). Identities cannot be checked "
                  f"across paginations, but the population may not grow.")
            print(f"          found physical {sorted(found)}; ruled {sorted(allowed)}")
            return 1
        print(f"   OK   furniture/enforce — {args.slug}: {len(found)} furniture-only page(s) "
              f"at {len(rows)}pp, within the ruled population of {len(allowed)} — count "
              f"ceiling only, because the ruled identities were measured at {at_pages}pp "
              f"(the other licensed lane; see the note in this tool)")
        return 0
    except (ink_gate.PngShapeError, GeometryError) as exc:
        print(f"   ERROR furniture/shape — {args.slug}: {exc}")
        return 1
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())

#!/usr/bin/env python3
"""footnote_tail_gate.py — the footnote-tail/orphan gate (R-0803-252.3a). Stdlib only.

RULING (verbatim): "the footnote-tail/orphan gate — a footnote may not outlive its
paragraph across a leaf turn... maariv folios 32/54/59/60 are the proof" — i.e. a
footnote whose text continues onto a page after the page where its paragraph/body
sits, or a footnote tail stranded on a following page, is a FAIL. Plus a HEADING-ORPHAN
class: a heading that sets alone at the foot of a page with its paragraph on the next
page (known instance: maariv physical page 4, heading "THE GOLD LINE").

Every constant and pattern below was read off the four proof pages (and phys 4) before
being written down — nothing here is an invented threshold. Three checks:

  A. TAIL — Typst draws a thin rule (a stroked segment exactly 105.84pt wide, read off
     every footnote on every proof page) above a page's footnote block. A page can
     carry more than one such rule (more than one footnote lands on it); each rule
     starts a "segment" running to the next rule or the footer. Walking every segment
     of the whole book in reading order: if a segment does not open with a footnote
     marker (¹²³… or *†‡) AND the immediately preceding segment (same page or the
     previous page's last one) does not end with terminal punctuation, this segment is
     a TAIL — a stranded continuation of a footnote whose home page is the one before
     it. Proof: maariv folio 54 (phys 60, tail of the Aleinu note) and folio 59
     (phys 65, tail of the Adon Olam note).

  C. PUSHED — a TAIL page that carries NO feed content of its own (checked against the
     compiled `<ss-feed>`, the same source check_spread.py trusts for phys/folio) is a
     wholly wasted leaf: nothing was meant to print there, the footnote's overflow
     alone fills it. That wasted leaf pushes whatever comes next back by a full leaf
     turn, so the page immediately after a content-free TAIL is flagged too. Proof:
     maariv folio 59 (phys 65) is content-free — a lone footnote tail and nothing
     else — and folio 60 (phys 66, "Seasonal Insertions & Kiddush") is what it pushed.
     (Folio 54, phys 60, is likewise content-free and pushes folio 55 — not one of the
     four named proof folios, but the same mechanism, reported for completeness.)

  B. OUTLIVES — the page's very first line of body text (in the main column, not the
     fixed side rail) opens with a lowercase letter — i.e. it continues a sentence
     from the page before — AND the previous page's last body line, read up to that
     same page's own footnote rule (or the footer if it has none), does not end with
     terminal punctuation, AND this page carries a footnote. That is a paragraph that
     was still open when the leaf turned, arriving on the far side together with the
     footnote it triggers. Proof: maariv folio 32 (phys 38) — the Hashkivenu
     translation's last line, and the footnote it ends on, both print on 38 while the
     rest of the same paragraph is on 37.

  H. HEADING-ORPHAN — a small-caps, letter-spaced sub-heading (Typst's tracked-caps
     rubric style, e.g. "T H E G O L D L I N E") is the last line in the main column
     before the footer, with no paragraph beneath it on the same page. Proof: maariv
     physical page 4, "THE GOLD LINE" (and, found the same way, physical page 2,
     "ABOUT THE WORDS").

THE READER, AND WHY THIS TOOK THREE WEEKS TO WIRE. The analysis needs per-span font
size and position and the geometry of a stroked rule — things stdlib has no library for
and pdftext.py does not return. Built as a prototype against PyMuPDF (R-0803-252.3a),
this gate then could not join check.sh at all: that interpreter has no pip module
(R-0803-157), so it imported fitz, failed, and exited 0 — printing nothing and passing,
which is worse than an absent gate. R-0803-407 ruled the vendored option, and
tools/pdfspans.py is it: a stdlib span+drawing reader presenting exactly the subset of
PyMuPDF's API the analysis below calls. NOTHING in the analysis changed; only the door
did (see _reader). PyMuPDF is still selectable with --reader pymupdf, for the one job of
proving the two agree — tests/test_pdfspans_vs_pymupdf.py compares them page by page.

Usage:
  python3 tools/footnote_tail_gate.py --entry typst/shirei-shabbat-FULL.typ --slug shabbat-maariv \
      --typst /tmp/typst-bin/typst --font-path fonts [--pdf already-built.pdf] \
      [--exempt 19,32] [--verbose]

  Where typst and PyMuPDF cannot share a process (a Windows host: the vendored
  typst is Linux-only, PyMuPDF is on the Windows interpreter only), dump the feed
  on one side and read it on the other — R-0803-368:
      typst query --font-path fonts typst/shirei-shabbat-FULL.typ '<ss-feed>' \
          --field value > /tmp/feed-ev.json          # WSL
      python footnote_tail_gate.py --entry ... --slug shabbat-maariv \
          --pdf ev.pdf --feed /tmp/feed-ev.json      # Windows

Exit 0 iff no non-exempt TAIL, PUSHED, OUTLIVES, or HEADING-ORPHAN page is found.
"""
import argparse
import json
import os
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))


def _reader(name="pdfspans"):
    """The PDF reader, chosen at the door (R-0803-407 P2a, 2026-08-17).

    This gate used to `import fitz` at module scope and exit if it was missing, which is
    why it never joined check.sh: the interpreter check.sh runs has no pip module at all
    (R-0803-157), so the gate could only ever announce its own absence. tools/pdfspans.py
    is the stdlib answer -- a span+drawing reader presenting the subset of PyMuPDF's API
    the analysis below uses -- so the analysis is UNCHANGED and only the door moved.
    PyMuPDF stays selectable (--reader pymupdf) for exactly one purpose: proving the two
    agree, which tests/test_pdfspans_vs_pymupdf.py does page by page.
    """
    if name == "pymupdf":
        try:
            import fitz
        except ImportError:
            sys.exit("footnote_tail_gate: --reader pymupdf asked for, PyMuPDF not "
                     "installed. Drop the flag to use the vendored reader (pdfspans).")
        return fitz
    import pdfspans
    return pdfspans

FN_SIZE_LO, FN_SIZE_HI = 7.8, 8.2          # footnote type size, read off the proof pages
RULE_WIDTH = 105.84                        # the footnote separator's exact stroked width
RULE_WIDTH_TOL = 0.5
BODY_SIZE_LO, BODY_SIZE_HI = 9.0, 12.5     # translation (10.5) / transliteration (11.0)
BODY_X_LO, BODY_X_HI = 50.0, 420.0         # main column; excludes the fixed side rail
TOP_Y = 60.0                               # "first line on the page" band
FOOTER_Y = 655.0                           # running head / folio number band, every volume
MARKER_RE = re.compile(r"^[¹²³⁴-⁹\d*†‡]")
TERMINAL_RE = re.compile(r'[.!?…”"\')]\s*$')


def compile_pdf(typst, entry, font_path, out_pdf):
    proc = subprocess.run([typst, "compile", "--font-path", font_path, entry, out_pdf],
                           capture_output=True, text=True)
    if proc.returncode != 0:
        sys.exit(f"footnote_tail_gate: typst compile failed:\n{proc.stderr[-3000:]}")


def query_feed(typst, entry, font_path, feed_json=None):
    """The <ss-feed> marks, either queried from typst or read from a file.

    R-0803-368 (Code's lane, tool hygiene): --feed exists because this gate needs
    the Typst binary and PyMuPDF in ONE process, and on a Windows host they cannot
    be in one — the vendored typst is x86_64-linux-musl (WSL only) and PyMuPDF is
    installed on the Windows interpreter only. Dumping the feed on one side and
    reading it on the other is the whole fix. Everything below this function is
    unchanged, so a --feed run and a --typst run measure identically.
    """
    if feed_json is not None:
        with open(feed_json, encoding="utf-8") as fh:
            return json.load(fh)
    out = subprocess.run(
        [typst, "query", "--font-path", font_path, "--field", "value", entry, "<ss-feed>"],
        capture_output=True, text=True, encoding="utf-8")
    if out.returncode != 0:
        sys.exit(f"footnote_tail_gate: typst query failed:\n{out.stderr}")
    return json.loads(out.stdout)


# ---------- PDF geometry ----------

def footnote_rule_ys(page):
    """Every footnote-separator rule on the page (there can be more than one — more
    than one footnote landing on the same page), sorted top to bottom."""
    ys = []
    for dw in page.get_drawings():
        r = dw["rect"]
        if dw.get("type") != "s" or abs(r.y0 - r.y1) > 0.01:
            continue
        if abs(r.width - RULE_WIDTH) < RULE_WIDTH_TOL:
            ys.append(r.y0)
    return sorted(ys)


def line_groups(page, size_lo, size_hi, y_lo=-1.0, y_hi=1e9, x_lo=-1.0, x_hi=1e9):
    """Lines (not raw spans) in the given size/position window, each concatenated
    left-to-right, returned sorted top to bottom as (y, x, text)."""
    out = []
    for b in page.get_text("dict")["blocks"]:
        if "lines" not in b:
            continue
        for l in b["lines"]:
            spans = [s for s in l["spans"]
                     if s["text"].strip() and size_lo <= s["size"] <= size_hi]
            if not spans:
                continue
            y, x = spans[0]["bbox"][1], spans[0]["bbox"][0]
            if not (y_lo <= y < y_hi and x_lo < x < x_hi):
                continue
            spans.sort(key=lambda s: s["bbox"][0])
            out.append((y, x, "".join(s["text"] for s in spans)))
    out.sort(key=lambda t: t[0])
    return out


def footnote_segments(page):
    """[(rule_y, text)] — one entry per footnote rule on the page, text is every
    ~8.0pt line between this rule and the next (or the footer)."""
    ys = footnote_rule_ys(page)
    segs = []
    for i, y0 in enumerate(ys):
        y1 = ys[i + 1] if i + 1 < len(ys) else FOOTER_Y
        lines = line_groups(page, FN_SIZE_LO, FN_SIZE_HI, y_lo=y0 - 1, y_hi=y1 - 1,
                             x_lo=0, x_hi=1e9)
        segs.append((y0, "".join(t for _, _, t in lines)))
    return segs


def top_body_line(page):
    lines = line_groups(page, BODY_SIZE_LO, BODY_SIZE_HI, y_hi=TOP_Y,
                         x_lo=BODY_X_LO, x_hi=BODY_X_HI)
    return lines[0][2] if lines else None


def last_body_line(page, cutoff):
    lines = line_groups(page, BODY_SIZE_LO, BODY_SIZE_HI, y_hi=cutoff - 1,
                         x_lo=BODY_X_LO, x_hi=BODY_X_HI)
    return lines[-1][2] if lines else None


def last_content_heading(page):
    """The last main-column line before the footer, if it is a letter-spaced
    small-caps sub-heading (Typst's tracked-caps rubric style) — the mark of a
    heading printing with nothing beneath it on the same page."""
    lines = line_groups(page, 0, 1000, y_hi=FOOTER_Y, x_lo=BODY_X_LO, x_hi=1e9)
    if not lines:
        return None
    text = lines[-1][2]
    compact = text.replace(" ", "")
    stripped = re.sub(r"[&,.\-]", "", compact)
    if len(compact) >= 4 and " " in text.strip() and stripped.isalpha() and stripped.isupper():
        return text
    return None


# ---------- main analysis ----------

def verify_offset(marks):
    offs = {m["phys"] - m["folio"] for m in marks
            if m.get("phys") is not None and m.get("folio") is not None}
    if len(offs) != 1:
        sys.exit(f"footnote_tail_gate: phys-folio offset is not single-valued: {offs} "
                  "— cannot map folios to physical pages")
    return offs.pop()


def analyze(doc, marks):
    offset = verify_offset(marks)
    n = len(doc)
    phys_has_marks = set()
    for m in marks:
        if m.get("phys") is not None:
            phys_has_marks.add(m["phys"])

    # ---- gather footnote segments for every page, in reading order ----
    all_segs = []  # (phys, text)
    seg_rule_present = [False] * (n + 1)
    for i in range(n):
        segs = footnote_segments(doc[i])
        if segs:
            seg_rule_present[i + 1] = True
        for _, text in segs:
            if text:
                all_segs.append((i + 1, text))

    # ---- A. TAIL ----
    tails = []
    for idx in range(1, len(all_segs)):
        phys, text = all_segs[idx]
        prev_phys, prev_text = all_segs[idx - 1]
        if not MARKER_RE.match(text) and not TERMINAL_RE.search(prev_text.strip()):
            tails.append({"phys": phys, "folio": phys - offset,
                          "head": text[:70], "class": "tail"})
    tail_phys = {t["phys"] for t in tails}

    # ---- C. PUSHED: a content-free TAIL page displaces the next page ----
    pushed = []
    for t in tails:
        if t["phys"] not in phys_has_marks and t["phys"] + 1 <= n:
            pushed.append({"phys": t["phys"] + 1, "folio": t["phys"] + 1 - offset,
                          "source_phys": t["phys"], "source_folio": t["folio"],
                          "class": "pushed"})

    # ---- B. OUTLIVES: paragraph continues into a footnote page ----
    #
    # R-0803-376 (2026-08-16): the two tests below — "the page begins lowercase" and "the
    # previous page did not end on a full stop" — describe a broken PARAGRAPH. They also
    # describe a psalm set one verse to a line, which is how this book sets Psalms 148, 149
    # and their neighbours: verse 10 ends in a comma, verse 11 opens lowercase, and nothing
    # is broken at all. That produced two standing false positives (machzor folio 95, morning
    # folio 131), and both pages turned out to carry whole psalms plus the start of the NEXT
    # psalm. The discriminator is in the feed, which this gate already loads: if the first
    # body line on the page is the OPENING of its own english block, it is a new block, not
    # the tail of the previous one. Whitespace is stripped from both sides of the comparison
    # because the PDF text layer drops spaces at line joins ("ki l'cha" extracts as "kil'cha").
    def _norm(s):
        return re.sub(r"\s+", "", s or "").lower()

    # `en` is a plain string on english blocks, but some mark types (title blocks) carry a
    # dict there — guard rather than assume, so a new mark type cannot crash the gate.
    block_openings = set()
    for m in marks:
        txt = m.get("en")
        if m.get("type") == "english" and isinstance(txt, str) and txt:
            block_openings.add(_norm(txt)[:30])

    def starts_its_own_block(line):
        head = _norm(line)[:30]
        return bool(head) and head in block_openings

    outlives = []
    for phys in range(2, n + 1):
        if not seg_rule_present[phys]:
            continue
        prev_page = doc[phys - 2]
        cur_page = doc[phys - 1]
        prev_rule_ys = footnote_rule_ys(prev_page)
        prev_cutoff = prev_rule_ys[0] if prev_rule_ys else FOOTER_Y
        prev_last = last_body_line(prev_page, prev_cutoff)
        cur_first = top_body_line(cur_page)
        if not prev_last or not cur_first:
            continue
        if starts_its_own_block(cur_first):
            continue
        if re.match(r"^[a-z]", cur_first.strip()) and not TERMINAL_RE.search(prev_last.strip()):
            outlives.append({"phys": phys, "folio": phys - offset,
                              "origin_phys": phys - 1, "origin_folio": phys - 1 - offset,
                              "head": cur_first[:70], "class": "outlives"})

    # ---- H. HEADING-ORPHAN ----
    # R-0904-corpus-cw-91: A HEADING-ORPHAN IS A WITHIN-UNIT PROPERTY, the same sentence
    # R-0904-corpus-cw-90 (a) wrote for severance_gate.py's translation pairs, owed to this
    # gate for the same reason. This check had NO unit attribution at all: it saw a heading
    # as the last line of a page and convicted, whatever came next. So Friday's
    # `amidah.please-be-seated` -- the LAST unit in its file, whose entire content is one
    # rubric line and which therefore has no body to be separated from -- was convicted
    # against the OPENING PARAGRAPH OF ROSH CHODESH, a different unit in a different file.
    # No placement can close that gap: setting `newpage` on it cleared this line only by
    # pushing the rubric to a page where the foot-of-page condition stopped holding, and
    # cost the volume a leaf (56 -> 57pp) for nothing.
    #
    # The attribution walks the feed's `unit` marks in document order, exactly as
    # translation_severances() does. A heading is an orphan only when the paragraph missing
    # beneath it is ITS OWN unit's. When the next page's first content opens a DIFFERENT
    # unit, the turn is ordinary and the finding does not fire. Taught, not exempted
    # (rule (y)): this volume ends more than one unit in a bare rubric line, and a guard
    # satisfied once at one folio is not a guard.
    unit_at_end_of, unit_at_first_content = {}, {}
    cur_unit = None
    for m in marks:
        t = m.get("type")
        if t == "unit":
            cur_unit = m.get("id") or m.get("name")
            continue
        if t in ("section", "section-list"):
            continue
        phys = m.get("phys")
        if phys is None:
            continue
        unit_at_first_content.setdefault(phys, cur_unit)   # first CONTENT mark on the page
        unit_at_end_of[phys] = cur_unit                    # …and the last one

    heading_orphans = []
    for i in range(n):
        h = last_content_heading(doc[i])
        if not h:
            continue
        here = unit_at_end_of.get(i + 1)
        nxt = unit_at_first_content.get(i + 2)
        # Only a heading whose own unit continues overleaf is separated from its body.
        # `here is None` means the feed told us nothing about this page — convict, as
        # before, rather than let a silence excuse a page.
        if here is not None and nxt is not None and here != nxt:
            continue
        heading_orphans.append({"phys": i + 1, "folio": i + 1 - offset,
                                "heading": h, "unit": here, "class": "heading-orphan"})

    return offset, tails, pushed, outlives, heading_orphans


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--entry", required=True)
    ap.add_argument("--slug", required=True)
    ap.add_argument("--typst", default="/tmp/typst-bin/typst")
    ap.add_argument("--font-path", default="fonts")
    ap.add_argument("--pdf", help="use this already-built PDF instead of compiling --entry")
    ap.add_argument("--feed", help="read the <ss-feed> marks from this JSON file instead of "
                     "querying typst (dump it with: typst query --field value ENTRY '<ss-feed>'). "
                     "With --pdf, this makes the gate runnable where typst and PyMuPDF cannot "
                     "share a process — R-0803-368.")
    ap.add_argument("--exempt", default="", help="comma-separated folio numbers exempt by "
                     "ruling (the section-openers' facing-page pattern)")
    ap.add_argument("--verbose", action="store_true")
    ap.add_argument("--exempt-file", default="", help="JSON allowlist keyed by slug "
                    "(tests/geometry-allowlist.json): footnote_tail[<slug>].match is a list "
                    "of substrings of the offending line. Lane-independent, unlike --exempt.")
    ap.add_argument("--reader", default="pdfspans", choices=("pdfspans", "pymupdf"),
                    help="which PDF reader to read geometry with. pdfspans is the "
                         "vendored stdlib reader and the default; pymupdf exists so the "
                         "two can be compared (tests/test_pdfspans_vs_pymupdf.py).")
    args = ap.parse_args()

    if args.feed and not args.pdf:
        sys.exit("footnote_tail_gate: --feed needs --pdf — with no typst there is nothing "
                 "to compile the PDF with either.")

    exempt = {int(x) for x in args.exempt.split(",") if x.strip()}

    # R-0803-407 (P2a, 2026-08-17): exemptions keyed by the DEFECT, not by the page.
    # A folio-keyed exemption can only ever be right on one lane, which is why the key is
    # a text fingerprint. The folio numbers that stood here -- 218/254 licensed, 214/250
    # public -- were stale from a 263pp tree and are RETIRED, not corrected. AND THERE IS
    # NOW NOTHING LEFT TO EXEMPT: R-0803-451's fix set closed every finding this gate ever
    # reported (grp()'s class rule fixed the Ashrei OUTLIVES at source; FIX-R + FIX-N
    # closed the Micah TAIL, which survived trimming to half its length; FIX-O1 closed the
    # Genesis-21 OUTLIVES no exemption had ever named), verified with an EMPTY exemption
    # file on all three volumes at 78 / 267 / 154, and the allowlist's footnote_tail block
    # is deleted rather than shrunk. The keying note below stands for whatever comes next.
    # A text fingerprint of the offending line is
    # lane-independent, and it has the better failure mode: move the defect and it stays
    # exempt; CHANGE the text and the exemption stops matching and the gate speaks up
    # again, which is exactly when someone should look.
    exempt_text = []
    if args.exempt_file:
        try:
            with open(args.exempt_file, encoding="utf-8") as fh:
                _al = json.load(fh)
            _mine = (_al.get("footnote_tail") or {}).get(args.slug) or {}
            exempt_text = [re.sub(r"\s+", " ", m).strip() for m in (_mine.get("match") or [])]
        except FileNotFoundError:
            pass

    def _is_exempt(f):
        if f["folio"] in exempt:
            return True
        hay = re.sub(r"\s+", " ", f.get("head") or f.get("heading") or "").strip()
        return any(m and m in hay for m in exempt_text)

    marks = query_feed(args.typst, args.entry, args.font_path, args.feed)

    tmp = None
    pdf_path = args.pdf
    try:
        if pdf_path is None:
            tmp = tempfile.mkdtemp(prefix="footnotegate-")
            pdf_path = os.path.join(tmp, "out.pdf")
            compile_pdf(args.typst, args.entry, args.font_path, pdf_path)

        doc = _reader(args.reader).open(pdf_path)
        offset, tails, pushed, outlives, heading_orphans = analyze(doc, marks)

        all_findings = tails + pushed + outlives + heading_orphans
        kept = [f for f in all_findings if not _is_exempt(f)]
        skipped = [f for f in all_findings if _is_exempt(f)]
        kept.sort(key=lambda f: f["phys"])

        if args.verbose:
            print(f"        offset (phys-folio) = {offset}, verified from the feed")
            for f in sorted(all_findings, key=lambda f: f["phys"]):
                tag = "EXEMPT" if _is_exempt(f) else f["class"].upper()
                print(f"        p{f['phys']:<4d} folio {f['folio']:<4d} [{tag}]")

        if kept:
            print(f"   FAIL footnote-tail/orphan — {args.slug}: {len(kept)} page(s) "
                  f"violate R-0803-252.3a (offset phys-folio={offset}):")
            for f in kept:
                if f["class"] == "tail":
                    print(f"          - folio {f['folio']} (phys {f['phys']}): TAIL — "
                          f"footnote block opens mid-sentence, no marker: {f['head']!r}")
                elif f["class"] == "pushed":
                    print(f"          - folio {f['folio']} (phys {f['phys']}): PUSHED — "
                          f"displaced by the content-free tail leaf at folio "
                          f"{f['source_folio']} (phys {f['source_phys']})")
                elif f["class"] == "outlives":
                    print(f"          - folio {f['folio']} (phys {f['phys']}): OUTLIVES — "
                          f"paragraph continues from folio {f['origin_folio']} "
                          f"(phys {f['origin_phys']}) onto this footnote page: {f['head']!r}")
                else:
                    print(f"          - folio {f['folio']} (phys {f['phys']}): "
                          f"HEADING-ORPHAN — {f['heading']!r} sits alone at the foot of "
                          f"the page; its paragraph is on the next page")
            if skipped:
                print(f"          ({len(skipped)} finding(s) exempt by ruling: "
                      f"folios {sorted(set(f['folio'] for f in skipped))})")
            return 1

        note = f" ({len(skipped)} exempt: folios {sorted(set(f['folio'] for f in skipped))})" \
            if skipped else ""
        print(f"   OK   footnote-tail/orphan — {args.slug}: {len(doc)}pp, "
              f"no footnote outlives its paragraph across a leaf turn, no stranded tail, "
              f"no heading orphan{note}")
        return 0
    finally:
        if tmp:
            import shutil
            shutil.rmtree(tmp, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())

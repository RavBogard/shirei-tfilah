#!/usr/bin/env python3
"""severance_gate.py — the other two thirds of R-0803-190. Stdlib only.

THE RULING, VERBATIM (R-0803-190, Daniel): "No orphaned spillovers. No single
translation line, footnote tail, or title separated from its body across a page turn
('we just need to not allow that, period')." Reaffirmed as book-wide law for all three
volumes in the Wave-2 disposition ("a unit's translation and its footnotes may not sever
across a leaf turn"), with ONE explicit exemption: the section openers' deliberate
Hebrew-facing-English pattern.

WHY THIS FILE EXISTS. Of the ruling's three named classes, only ONE was ever mechanized.
tools/footnote_tail_gate.py implements the footnote-tail half (TAIL / PUSHED / OUTLIVES)
and a heading class -- but its heading class matches only a TRACKED SMALL-CAPS sub-heading
("T H E  G O L D  L I N E"), never a display unit header, and nothing anywhere implements
the translation half. So on 2026-08-18 the machzor shipped, gate-clean, with:

  * "The Sh'ma" printing alone at the foot of folio 5, the prayer overleaf
  * "Modim" printing alone on folio 27 above two thirds of a blank page
  * "Shalom Rav" split from its seal and all four of its English paragraphs
  * Mi Chamocha's Hebrew at the foot of folio 10, its translation on folio 11

Eleven consecutive orders passed over those pages. The gate was not wrong; it was never
asked the question. This file asks it.

TWO CHECKS:

  U. UNIT-HEADER-ORPHAN (PDF geometry). A display unit header -- startprayer()'s lockup:
     18pt bold English + 19pt bold Hebrew over a full-measure 0.7pt gold rule -- is the
     last body ink on its page. Detected by the 18pt span (a size no other class in this
     book uses: body is 10.5-11, footnotes 8, rubrics 10, section openers 21-44) with no
     body-size line beneath it above the footnote separator or the footer. Note that the
     failing pages DO carry ink below the header -- a ritual mark's superscript, a footnote
     entry -- which is precisely why the ink gate and the furniture census both cleared
     them. This check looks for the BODY, not for ink.

  S. TRANSLATION-SEVERANCE (feed structure, no PDF needed). Walks the compiled <ss-feed>
     in document order. Every english block is paired with the hebrew-bearing block
     (stanza / trope / chatimah) immediately before it; if the two sit on different
     physical pages, the pair severed at a leaf turn. Restricted to ADJACENT pairs one
     page apart, because in the two Shabbat volumes the English is legitimately grouped at
     the end of a unit and may sit several pages from the Hebrew it renders by design --
     that is the grouped layout, not a defect. What this catches is the interleaved pair
     torn in half, which is the class Daniel named.

Both classes are reported with the unit id and folio, so a finding names a place in the
book rather than a page number that rots at the next reflow.

CHECK S'S BAR IS NOW RULED (R-0803-492(3), 2026-08-20): "a pair stranding >= 300
characters of English past the leaf turn FAILS; smaller spills are legal." That closes the
R-0803-400 pattern this check was built under -- it censused first and has acquired teeth
by ruling, so it never failed a tree against a bar nobody had set. The classes are
deliberately unequal: the >= bar half FAILS (with --enforce-severance), the under-bar half
is REPORTED as a legal spill, and both halves are always printed so the population stays
visible rather than becoming invisible the moment it is legal. Check U has had teeth from
the start -- its finding set is empty on a correct tree by construction.

Usage:
  python3 tools/severance_gate.py --entry typst/shirei-tshuvah-FULL.typ --slug shirei-tshuvah \
      --typst /tmp/typst-bin/typst --font-path fonts [--pdf built.pdf] [--feed feed.json] \
      [--enforce-severance] [--severance-bar 300] [--exempt-severance-units id,id] [--verbose]

Exit 0 iff no UNIT-HEADER-ORPHAN is found (and, with --enforce-severance, no pair strands
at or above the ruled bar).
"""
import argparse
import json
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

# Read off the built pages, not invented: startprayer()'s English title sets at 18pt and
# its Hebrew at 19pt (book.typ, the lockup grid); nothing else in the body uses either.
HDR_SIZE_LO, HDR_SIZE_HI = 17.5, 19.5
BODY_SIZE_LO, BODY_SIZE_HI = 9.0, 15.0     # translation (10.5), transliteration (11), Hebrew (14.5)
BODY_X_LO, BODY_X_HI = 50.0, 420.0         # main column; excludes the fixed side rail
FOOTER_Y = 655.0                           # running head / folio band, every volume
RULE_WIDTH = 105.84                        # the footnote separator's exact stroked width
RULE_WIDTH_TOL = 0.5
HEBREW_TYPES = ("stanza", "trope", "chatimah")


def _reader():
    import pdfspans
    return pdfspans


def compile_pdf(typst, entry, font_path, out_pdf):
    proc = subprocess.run([typst, "compile", "--font-path", font_path, entry, out_pdf],
                          capture_output=True, text=True)
    if proc.returncode != 0:
        sys.exit(f"severance_gate: typst compile failed:\n{proc.stderr[-3000:]}")


def query_feed(typst, entry, font_path, feed_json=None):
    if feed_json is not None:
        with open(feed_json, encoding="utf-8") as fh:
            return json.load(fh)
    out = subprocess.run(
        [typst, "query", "--font-path", font_path, "--field", "value", entry, "<ss-feed>"],
        capture_output=True, text=True, encoding="utf-8")
    if out.returncode != 0:
        sys.exit(f"severance_gate: typst query failed:\n{out.stderr}")
    return json.loads(out.stdout)


def footnote_rule_ys(page):
    ys = []
    for dw in page.get_drawings():
        r = dw["rect"]
        if dw.get("type") != "s" or abs(r.y0 - r.y1) > 0.01:
            continue
        if abs(r.width - RULE_WIDTH) < RULE_WIDTH_TOL:
            ys.append(r.y0)
    return sorted(ys)


def spans_in(page, size_lo, size_hi, y_lo=-1.0, y_hi=1e9, x_lo=-1.0, x_hi=1e9):
    out = []
    for b in page.get_text("dict")["blocks"]:
        if "lines" not in b:
            continue
        for l in b["lines"]:
            for s in l["spans"]:
                if not s["text"].strip():
                    continue
                if not (size_lo <= s["size"] <= size_hi):
                    continue
                y, x = s["bbox"][1], s["bbox"][0]
                if not (y_lo <= y < y_hi and x_lo < x < x_hi):
                    continue
                out.append((y, x, s["text"]))
    out.sort(key=lambda t: t[0])
    return out


# R-0904-corpus-cw-90 (b). A PLATE IS A BODY, measured where it is DRAWN.
# The bar is deliberately coarse: a plate that is a unit's whole body occupies the body
# column and is at least an inch each way. A hairline rule, a ritual mark, a footer
# ornament is none of those, so none of them can excuse an orphaned header.
PLATE_MIN_H = 72.0          # 1 inch — a body, not an ornament
PLATE_MIN_W = 72.0


def page_plate_below(page, hdr_y, cutoff):
    """True when an XObject is placed below this header, inside the body column.

    NO try/except HERE, deliberately. The first cut of this wrapped the call and returned
    False on any failure, and the reader — `pdfspans`, a vendored pure-python geometry
    reader, not PyMuPDF — had no such method at all, so the gate went on convicting the
    plate page and said nothing about why. That is the same silent-no-op class this wave's
    other half is fixing in `assemble.py`. A reader that cannot answer this question must
    raise, so the next person meets the cause instead of the symptom.
    """
    for place in page.get_xobject_placements():
        r = place["rect"]
        if r.y1 <= hdr_y or r.y0 >= cutoff:
            continue                                   # not beneath this header
        if r.height < PLATE_MIN_H or r.width < PLATE_MIN_W:
            continue                                   # an ornament, not a body
        if r.x1 <= BODY_X_LO or r.x0 >= BODY_X_HI:
            continue                                   # outside the body column
        return True
    return False


def unit_header_orphans(doc, offset):
    """Class U. A unit header whose page carries no body beneath it."""
    findings = []
    for i in range(len(doc)):
        page = doc[i]
        hdrs = spans_in(page, HDR_SIZE_LO, HDR_SIZE_HI, y_hi=FOOTER_Y,
                        x_lo=BODY_X_LO, x_hi=BODY_X_HI)
        if not hdrs:
            continue
        hdr_y = hdrs[-1][0]
        # Report the LATIN half of the lockup: the Hebrew half extracts right-to-left and
        # would name the finding in reversed glyphs.
        same_line = [t for y, x, t in hdrs if abs(y - hdr_y) < 3.0]
        latin = [t for t in same_line if re.search(r"[A-Za-z]", t)]
        hdr_text = (latin[0] if latin else same_line[0])
        # Only a rule BELOW the header bounds the search. engn-near's in-flow note draws a
        # rule of the SAME 30% width as the footnote separator (both resolve to 105.84pt), so
        # a note printed higher up the page would otherwise cut the search off above the
        # header and every page carrying one would read as an orphan. Measured on machzor
        # phys 36, where exactly that happened.
        rule_ys = [y for y in footnote_rule_ys(page) if y > hdr_y]
        cutoff = rule_ys[0] if rule_ys else FOOTER_Y
        below = spans_in(page, BODY_SIZE_LO, BODY_SIZE_HI, y_lo=hdr_y + 1,
                         y_hi=cutoff - 1, x_lo=BODY_X_LO, x_hi=BODY_X_HI)
        # A lone superscript footnote/ritual marker is ink, not body -- which is exactly why
        # the ink gate and the furniture census cleared the orphaned Modim page. Require real
        # words beneath the header, not a numeral.
        below = [b for b in below if len(re.sub(r"[^0-9A-Za-z\u0590-\u05FF]", "", b[2])) >= 3]
        # R-0904-corpus-cw-90 (b), THE RASTER-BODY CLASS: A PLATE IS A BODY. This check
        # reads text spans, and a unit whose whole body is a `pageimage()` raster -- the
        # hand-lettered Shalom spiral, whose five phrases exist on the page only as
        # lettering inside the artwork -- has no spans at all. Header plus plate on ONE
        # phys is not an orphan, and convicting it would be the gate reporting its own
        # blindness. An exemption was considered and REFUSED: the gate is taught instead,
        # so this holds for every plate in every volume rather than for one fenced slug.
        # `get_image_info()` reports where art is DRAWN on this page; `get_images()`
        # reports a shared xref on every page of the book and cannot answer the question.
        if not below and page_plate_below(page, hdr_y, cutoff):
            continue
        if not below:
            findings.append({"phys": i + 1, "folio": i + 1 - offset,
                             "heading": hdr_text.strip(), "class": "unit-header-orphan"})
    return findings


# R-0803-492(3) (Daniel, 2026-08-20) — THE ACCEPTANCE BAR, SEVERITY-CLASSED: "a pair
# stranding >= 300 characters of English past the leaf turn FAILS; smaller spills are
# legal." The whole English block sits past the turn by construction (it starts on the page
# after its Hebrew), so the stranded amount IS the block's own length. The number is ruled,
# not tuned: it is a parameter here only so a report can name it, never so a wave can move
# it to make a section green.
SEVERANCE_BAR = 300


def translation_severances(marks):
    """Class S. An interleaved Hebrew/English pair torn across one leaf turn.

    UNIT ATTRIBUTION, added 2026-08-21. This function used to read `m.get("unit")` off the
    english and stanza marks — and NEITHER TYPE CARRIES THAT KEY. Measured on the compiled
    feed: `stanza` has (folio, gold, he, label, phys, sung, tr, type) and `english` has
    (folio, en, footnote, gold, phys, type); only the `unit` mark itself carries `id`. So
    every class-S finding this tool has ever printed named its unit as `None`, while the
    docstring promised "a finding names a place in the book rather than a page number that
    rots at the next reflow". The promise is kept here the way the feed extractor keeps it:
    by carrying the most recent `unit` mark forward in document order.
    """
    findings = []
    last_he = None
    cur_unit = None
    for m in marks:
        t = m.get("type")
        if t == "unit":
            cur_unit = m.get("id") or m.get("name")
            # R-0904-corpus-cw-90 (a): A SEVERANCE IS A WITHIN-UNIT PROPERTY. `last_he` was
            # cleared only after a pair was emitted, so Hebrew at the end of unit A paired
            # with the first English of unit B and the finding named unit B -- which no
            # placement of unit B can ever clear. Friday's `mourners-kaddish.kavannah` has
            # no Hebrew at all and was convicted against the previous unit's last stanza.
            # A unit boundary ends any pending pair.
            last_he = None
        phys = m.get("phys")
        if phys is None:
            continue
        if t in HEBREW_TYPES:
            last_he = m
            continue
        if t == "english" and last_he is not None:
            he_phys = last_he.get("phys")
            if he_phys is not None and phys == he_phys + 1:
                en = m.get("en")
                findings.append({
                    "phys": phys,
                    "he_phys": he_phys,
                    "unit": cur_unit,
                    "head": (en[:64] if isinstance(en, str) else ""),
                    "chars": len(en) if isinstance(en, str) else 0,
                    "class": "translation-severance",
                })
            last_he = None
    return findings


def verify_offset(marks):
    offs = {m["phys"] - m["folio"] for m in marks
            if m.get("phys") is not None and m.get("folio") is not None}
    if len(offs) != 1:
        sys.exit(f"severance_gate: phys-folio offset is not single-valued: {offs}")
    return offs.pop()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--entry", required=True)
    ap.add_argument("--slug", required=True)
    ap.add_argument("--typst", default="/tmp/typst-bin/typst")
    ap.add_argument("--font-path", default="fonts")
    ap.add_argument("--pdf")
    ap.add_argument("--feed")
    ap.add_argument("--enforce-severance", action="store_true",
                    help="make class S fail the gate on the >= bar half (R-0803-492(3))")
    ap.add_argument("--severance-bar", type=int, default=SEVERANCE_BAR,
                    help="R-0803-492(3)'s ruled bar in characters of stranded English; "
                         "present so a report can NAME it, not so a wave can move it")
    ap.add_argument("--exempt-severance-units", default="")
    ap.add_argument("--exempt-header-folios", default="")
    ap.add_argument("--verbose", action="store_true")
    a = ap.parse_args()

    fitz = _reader()
    pdf = a.pdf
    tmp = None
    if pdf is None:
        import tempfile
        tmp = tempfile.NamedTemporaryFile(suffix=".pdf", delete=False)
        tmp.close()
        pdf = tmp.name
        compile_pdf(a.typst, a.entry, a.font_path, pdf)
    marks = query_feed(a.typst, a.entry, a.font_path, a.feed)
    offset = verify_offset(marks)
    doc = fitz.open(pdf)

    orphans = unit_header_orphans(doc, offset)
    exempt_folios = {int(x) for x in a.exempt_header_folios.split(",") if x.strip()}
    orphans_kept = [f for f in orphans if f["folio"] not in exempt_folios]

    sev = translation_severances(marks)
    # R-0803-507(3): AN EXEMPTION MUST NAME THE RULING THAT GRANTED IT. Entries are
    # `unit=R-MMDD-nnn`, and a bare unit is REFUSED -- the one thing this list must never
    # become again is a place where a pair can be made quiet without a ruling behind it.
    # On 2026-08-21 the list held seven bare units; six were closed by binding the pairs
    # and the seventh (amidah.modim, whose English is the GROUPED layout this file's own
    # docstring calls legitimate) was ruled exempt BY INSTRUMENT SCOPE. So the shape of
    # the list changed with the ruling: what remains is not debt, it is a ruled row.
    exempt_units = {}
    for e in (x.strip() for x in a.exempt_severance_units.split(",")):
        if not e:
            continue
        # THE ID VOCABULARY WIDENED, THE PROPERTY DID NOT (R-0904-corpus-cw-86 §f4). This
        # read `^R-\d{3,4}-\d+` -- the OLD global id shape -- and ids have been LANE-SCOPED
        # since R-0901-vision-3: `R-<MMDD>-<lane>-<n>`. So no ruling minted since
        # 2026-09-01 could grant a severance exemption on ANY volume: the entry did not
        # match, and this gate does not ignore an unmatched entry, it prints
        # S/exempt-unruled and exits 2. That is this file's defect and it is owed to the
        # file regardless of which volume found it. The optional group admits the lane
        # segment; the TRAILING ELEMENT IS STILL REQUIRED TO BE A NUMBER, so
        # `R-0904-corpus-cw` is still refused, and the bare-unit refusal is the clause to
        # the left of this one and is untouched -- that refusal is the whole property this
        # assert exists for.
        if "=" not in e or not re.match(r"^R-\d{3,4}-(?:[a-z][a-z0-9-]*-)?\d+",
                                        e.split("=", 1)[1].strip()):
            print(f"   FAIL severance[{a.slug}] S/exempt-unruled — {e!r} names no ruling. "
                  f"An exemption is written unit=R-MMDD-nnn; a bare unit is refused.")
            sys.exit(2)
        unit, ruling = e.split("=", 1)
        exempt_units[unit.strip()] = ruling.strip()
    sev_kept = [f for f in sev if (f["unit"] or "") not in exempt_units]
    # An exemption that prints nothing is debt that has stopped being visible. Every
    # exempted pair at or above the bar is REPORTED on every run, by name, so an armed gate
    # cannot read as clean while a returned population is still outstanding.
    sev_exempt = [f for f in sev
                  if (f["unit"] or "") in exempt_units and f["chars"] >= a.severance_bar]
    # R-0803-492(3)'s severity class. Both halves are always REPORTED; only the >= bar half
    # can fail, and only with --enforce-severance.
    over = [f for f in sev_kept if f["chars"] >= a.severance_bar]
    under = [f for f in sev_kept if f["chars"] < a.severance_bar]

    tag = f"severance[{a.slug}]"
    if orphans_kept:
        print(f"   FAIL {tag} U/unit-header-orphan — {len(orphans_kept)} header(s) print with "
              f"no body on their page:")
        for f in orphans_kept:
            print(f"          - folio {f['folio']} (phys {f['phys']}): {f['heading']!r} sits "
                  f"alone; its prayer is overleaf")
        print("          (R-0803-190: no title separated from its body across a page turn. "
              "Bind the header to the first block — never by editing sacred text.)")
    else:
        print(f"   OK   {tag} U/unit-header-orphan — every unit header prints with its prayer "
              f"({len(doc)}pp scanned)")

    verdict = "FAIL" if (over and a.enforce_severance) else "OK  "
    if over:
        note = "" if a.enforce_severance else "  [census only — bar armed with --enforce-severance]"
        print(f"   {verdict} {tag} S/translation-severance — {len(over)} pair(s) strand "
              f">= {a.severance_bar} characters of English past the leaf turn "
              f"(R-0803-492(3)){note}:")
        for f in sorted(over, key=lambda f: -f["chars"]):
            print(f"          - phys {f['he_phys']}→{f['phys']} ({f['unit']}): "
                  f"{f['chars']} chars — {f['head']!r}")
        print(f"          (fix by COMPACTION or by binding the pair — never by padding, "
              f"shrinking type, or editing sacred text.)")
    else:
        # The verdict distinguishes the two populations by name (R-0803-507(3)): a RULED row
        # is a decision on the record, UNRULED RESIDUE is a failure. This line can only ever
        # say "0 unruled residue", because any unruled pair at or above the bar is the FAIL
        # branch above -- it is written out so the reader is told which is which rather than
        # having to know that a green line implies it.
        ruled = f", {len(sev_exempt)} ruled exemption(s)" if sev_exempt else ""
        print(f"   OK   {tag} S/translation-severance — no UNRULED pair strands >= "
              f"{a.severance_bar} characters of English past a leaf turn "
              f"(R-0803-492(3)); {len(sev_kept)} pair(s) sever at all{ruled}, "
              f"0 unruled residue")
    if under:
        print(f"   NOTE {tag} S/legal-spill — {len(under)} pair(s) sever below the "
              f"{a.severance_bar}-character bar, which R-0803-492(3) rules LEGAL "
              f"(largest {max(f['chars'] for f in under)} chars)")
    if sev_exempt:
        print(f"   NOTE {tag} S/returned — {len(sev_exempt)} pair(s) at or above the bar "
              f"print here as RULED EXEMPTIONS, each naming the ruling that granted it. "
              f"A ruled row is a decision on the record, not a clean pair:")
        for f in sorted(sev_exempt, key=lambda f: -f["chars"]):
            print(f"          - phys {f['he_phys']}→{f['phys']} ({f['unit']}): "
                  f"{f['chars']} chars — RULED {exempt_units[f['unit'] or '']}")

    if a.verbose:
        print(f"   .. offset={offset}, {len(marks)} feed marks, "
              f"{len(orphans)} raw orphan(s), {len(sev)} raw severance(s), "
              f"bar={a.severance_bar}, over={len(over)}, under={len(under)}")
    if tmp:
        os.unlink(tmp.name)
    bad = bool(orphans_kept) or (bool(over) and a.enforce_severance)
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()

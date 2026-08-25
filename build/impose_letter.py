#!/usr/bin/env python3
"""Center each trim page on US Letter with corner crop marks, for double-sided
home printing: trim is centered on the sheet so front/back align for cutting.

    impose_letter.py <src.pdf> <dst.pdf> [volume title]

The title is printed in the duplex caption. Pass the volume's `title` from
volumes.json — it used to be hard-coded "Shirei Shabbat", which mislabelled every
sibling volume's printable (MEMO-5, 2026-07-24). Omit it and the caption simply
carries no title."""
import sys, io
from pypdf import PdfReader, PdfWriter, PageObject
from reportlab.pdfgen import canvas

LETTER_W, LETTER_H = 612.0, 792.0

def crop_overlay(x, y, w, h, title=""):
    buf = io.BytesIO()
    c = canvas.Canvas(buf, pagesize=(LETTER_W, LETTER_H))
    c.setLineWidth(0.4); c.setStrokeColorRGB(0.4, 0.4, 0.4)
    m, g = 16, 6
    for (cx, cy, dx, dy) in [(x,y,-1,-1),(x+w,y,1,-1),(x,y+h,-1,1),(x+w,y+h,1,1)]:
        c.line(cx+dx*g, cy, cx+dx*(g+m), cy)
        c.line(cx, cy+dy*g, cx, cy+dy*(g+m))
    c.setFont("Helvetica", 7); c.setFillColorRGB(0.5,0.5,0.5)
    lead = f"{title} — " if title else ""
    c.drawString(x, y-26, f"{lead}trim {w/72:.0f}×{h/72:.0f} in — print double-sided (flip on long edge) at 100% (actual size), cut on the marks")
    c.save(); buf.seek(0)
    return PdfReader(buf).pages[0]

def main(src, dst, title=""):
    r = PdfReader(src); w = PdfWriter()
    for p in r.pages:
        # PB-1 / R-0803-153: the trim is the TrimBox, not the media box. pypdf falls
        # back to MediaBox when no TrimBox is present, so this is exactly today's
        # behaviour on today's files (proved: identical imposed content stream) and
        # correct on a bleed file, where reading the media box would put the cut marks
        # 0.125in outboard on all four sides while the caption still said "trim 7×10".
        tb = p.trimbox
        tw = float(tb.width); th = float(tb.height)
        x = (LETTER_W-tw)/2; y = (LETTER_H-th)/2
        base = PageObject.create_blank_page(width=LETTER_W, height=LETTER_H)
        base.merge_translated_page(p, x - float(tb.left), y - float(tb.bottom), expand=False)
        base.merge_page(crop_overlay(x, y, tw, th, title))
        w.add_page(base)
    with open(dst, "wb") as f:
        w.write(f)
    print("wrote", dst)

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2], sys.argv[3] if len(sys.argv) > 3 else "")

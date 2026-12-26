#!/usr/bin/env python3
"""Tofu gate — cantillated Hebrew handed to a face that has no glyph for it.

Why this exists (TOFU-1/TOFU-2, 2026-07-29). While reading a changed page from an
unrelated wave, the gold seal at psukei-reserve.typ:536 was printing BOXES where its
ta'amim belonged, while the same marks two inches above it rendered fine. Nothing in
the gate could see it: the Hebrew was correct, the compile was clean, the page count
held. The book shipped tofu in a verse of Torah because the only instrument for
catching it was someone happening to look at the right page.

The mechanism, read out of book.typ rather than guessed: the house Hebrew helpers do
not all resolve to the same font. David Libre carries no cantillation at all; Ezra SIL
(SILEOT.ttf) carries the full set. Hand a ta'am to a David-Libre helper and the mark
is lost -- sometimes loudly, as a box, sometimes silently.

A mark the intended face lacks does not simply vanish. Typst falls back to the
document's default family -- Libertinus Serif, which Typst embeds and this repo also
vendors -- so what happens depends on whether LIBERTINUS has the mark:

  box       absent from the intended face AND from Libertinus -> a hollow .notdef
            box prints. This is the TOFU-2 defect. Fatal.
  fallback  absent from the intended face but present in Libertinus -> the mark
            PRINTS, correctly shaped, but drawn from a different face than the
            letters around it. Reported, not fatal.

CORRECTION, 2026-07-30, by probe rather than by reasoning. An earlier reading of an
isolated probe concluded that a missing U+05BD meteg "renders as nothing", and this
scan first shipped calling those 28 loci "silent". That is FALSE. Stripping the 242
metegs in those loci changed 21 pages of the real book, and a before/after crop shows
the stroke appearing and disappearing. Libertinus has U+05BD; it does not have the
true accents -- which is exactly why the meteg prints and the tifcha boxed. Never
call a mark silent without stripping it and diffing the render.

Usage:  python3 tools/tofu_scan.py [--strict]     (run from build/)
Exit 0 clean, 1 on a visible tofu (or any tofu under --strict), 2 on a broken map.
"""
import os
import re
import struct
import sys

FONTS = "fonts"
CONTENT = os.path.join("typst", "content")
# TOFU_BOOK points the map tripwire at a COPY of book.typ, which is how its own FAIL
# branch is demonstrated without mutating the live tree (R-0831-guards-2). Same idea
# as the webapp suite's SERVE_ROOT: a guard you can only watch pass is not verified.
BOOK = os.environ.get("TOFU_BOOK") or os.path.join("typst", "book.typ")

# The marks at issue: the cantillation range, plus meteg and the puncta that ride
# with it in Masoretic text. Vowels are excluded -- every face here has those.
ACCENTS = list(range(0x0591, 0x05B0))
OTHER = [0x05BD, 0x05C0, 0x05C3, 0x05C4, 0x05C5, 0x05C6]
MARKSET = set(ACCENTS) | set(OTHER)
# Typst's fallback family. It embeds Libertinus Serif and this repo vendors it too,
# so a mark the intended Hebrew face lacks is drawn from here when Libertinus has it.
FALLBACK_FILE = "LibertinusSerif-Regular.otf"


# ---------------------------------------------------------------- font coverage
def cmap_codepoints(path):
    """Codepoints with a glyph, straight out of the sfnt cmap (no fontTools here)."""
    d = open(path, "rb").read()
    ntab = struct.unpack(">H", d[4:6])[0]
    tabs = {}
    for i in range(ntab):
        off = 12 + 16 * i
        tabs[d[off:off + 4].decode("latin-1")] = struct.unpack(
            ">I", d[off + 8:off + 12])[0]
    if "cmap" not in tabs:
        raise ValueError("no cmap table in %s" % path)
    c = tabs["cmap"]
    got = set()
    for i in range(struct.unpack(">H", d[c + 2:c + 4])[0]):
        p = c + 4 + 8 * i
        _pid, _eid, o = struct.unpack(">HHI", d[p:p + 8])
        o += c
        fmt = struct.unpack(">H", d[o:o + 2])[0]
        if fmt == 4:
            segx2 = struct.unpack(">H", d[o + 6:o + 8])[0]
            end, start = o + 14, o + 14 + segx2 + 2
            delta, ro = start + segx2, start + 2 * segx2
            for s in range(segx2 // 2):
                e = struct.unpack(">H", d[end + 2 * s:end + 2 * s + 2])[0]
                st = struct.unpack(">H", d[start + 2 * s:start + 2 * s + 2])[0]
                dl = struct.unpack(">h", d[delta + 2 * s:delta + 2 * s + 2])[0]
                r = struct.unpack(">H", d[ro + 2 * s:ro + 2 * s + 2])[0]
                if st == 0xFFFF:
                    continue
                for cp in range(st, min(e, 0xFFFE) + 1):
                    if r == 0:
                        g = (cp + dl) & 0xFFFF
                    else:
                        gi = ro + 2 * s + r + 2 * (cp - st)
                        if gi + 2 > len(d):
                            continue
                        g = struct.unpack(">H", d[gi:gi + 2])[0]
                        if g:
                            g = (g + dl) & 0xFFFF
                    if g:
                        got.add(cp)
        elif fmt == 12:
            for j in range(struct.unpack(">I", d[o + 12:o + 16])[0]):
                p2 = o + 16 + 12 * j
                s0, e0, g0 = struct.unpack(">III", d[p2:p2 + 12])
                if g0:
                    got.update(range(s0, min(e0, 0x10FFFF) + 1))
    return got


def family_coverage():
    """Coverage per font FAMILY -- a family can only render what every weight has."""
    fams = {}
    for fn in sorted(os.listdir(FONTS)):
        if not fn.lower().endswith((".ttf", ".otf")):
            continue
        fam = "Ezra SIL" if fn == "SILEOT.ttf" else \
              "David Libre" if fn.startswith("DavidLibre") else None
        if fam is None:
            continue                      # Latin faces set no Hebrew
        cov = cmap_codepoints(os.path.join(FONTS, fn))
        fams[fam] = cov if fam not in fams else (fams[fam] & cov)
    return fams


# ------------------------------------------------- which helper prints which face
def helper_faces():
    """Derive helper -> font from book.typ, so a new helper cannot rot this map."""
    src = open(BOOK, encoding="utf-8", newline="").read()
    starts = [(m.start(), m.group(1))
              for m in re.finditer(r"^#let ([A-Za-z][A-Za-z0-9_-]*)",
                                   src, re.M)]
    faces, bodies = {}, {}
    for i, (pos, name) in enumerate(starts):
        end = starts[i + 1][0] if i + 1 < len(starts) else len(src)
        bodies[name] = src[pos:end]
    for name, body in bodies.items():
        named = set(re.findall(r'font:\s*"([^"]+)"', body))
        heb = {f for f in named if f in ("David Libre", "Ezra SIL")}
        if len(heb) == 1:
            faces[name] = heb.pop()
        elif not heb:
            # inherits from a primitive it calls
            for prim, face in (("hbt", "Ezra SIL"), ("hb", "David Libre")):
                if re.search(r"[^A-Za-z]" + prim + r"\(", body):
                    faces[name] = face
                    break
    return faces


# --------------------------------------------------------------------- the scan
def main():
    strict = "--strict" in sys.argv or os.environ.get("TOFU_STRICT") == "1"
    try:
        cov = family_coverage()
        faces = helper_faces()
        fallback = cmap_codepoints(os.path.join(FONTS, FALLBACK_FILE))
    except Exception as exc:                                  # noqa: BLE001
        print("   FAIL tofu/map — cannot read fonts or book.typ: %s" % exc)
        return 2
    for fam in ("David Libre", "Ezra SIL"):
        if fam not in cov:
            print("   FAIL tofu/map — no %s face found in %s/" % (fam, FONTS))
            return 2
    if not faces:
        print("   FAIL tofu/map — derived no helper->font map from %s" % BOOK)
        return 2

    heb_helpers = sorted(faces)
    # `#ts(` in markup OR a bare `ts(` in code mode. A parameterized unit body is
    # `= { ... }` with code-mode guards (`if k("1") { ts(...) }`), which is the only
    # shape that stays byte-neutral once a unit takes an `only:` selector -- so the
    # helper call loses its `#`. R-0803-60 Wave A de-hashed 229 calls in
    # psukei-reserve.typ and this anchor went blind on all 20 of Az Yashir's ta'amim
    # verses. It FAILED loudly rather than passing quietly, which is why it was seen.
    call = re.compile(r"(?<![\w\-])#?(" + "|".join(sorted(heb_helpers, key=len, reverse=True))
                      + r")\(")
    strings = re.compile(r'"((?:[^"\\]|\\.)*)"', re.S)

    # Tripwire A: a book.typ helper that TAKES Hebrew but resolves to no face. That
    # is a hole in the map, not in the content -- this scan would silently skip it.
    book = open(BOOK, encoding="utf-8", newline="").read()

    def _body_of(text, start):
        """A helper's source, from its `#let` to the next one (or the end of the file)."""
        nxt = re.search(r"^#let ", text[start + 1:], re.M)
        return text[start:start + 1 + nxt.start()] if nxt else text[start:]

    def _metadata_only(body):
        """Does this helper take Hebrew and RENDER NONE OF IT?

        R-0831-fable-3 introduced the first helper of that shape: `reading-row-feed`
        takes a reading row's Hebrew and puts it in a feed mark, which is metadata --
        it moves no ink, in any lane, and there is no face for it to print in. Tripwire
        A asked the right question ("which face does this Hebrew print in?") and got a
        real answer it had no way to express: it doesn't.

        The suggested fix -- give the helper an explicit `font:` -- would be a lie in
        the map, and a lie in a map is worse than a hole, because the next reader
        believes it. So the shape is recognised instead, and it FAILS CLOSED: a helper
        qualifies only if every line mentioning the Hebrew parameter is a feed-mark or
        metadata line AND the body renders nothing at all. Add one `text(` or one call
        to a face helper and it is no longer metadata-only, and Tripwire A has it back.
        """
        if re.search(r"\btext\s*\(", body):
            return False
        if re.search(r"(?<![\w\-])#?(" + "|".join(sorted(faces, key=len, reverse=True))
                     + r")\(", body):
            return False
        for line in body.splitlines():
            line = line.split("//")[0]           # a comment is not code
            if not re.search(r"\bhe\b", line):
                continue
            if "feed-mark(" not in line and "metadata(" not in line:
                return False
        return True

    takes_he = [m for m in re.finditer(r"^#let ([A-Za-z][\w-]*)\(([^)]*)\)", book, re.M)
                if re.search(r"\bhe\b", m.group(2)) and m.group(1) not in faces]
    # Scan from the END of the `#let name(params)` prefix: the parameter list declares
    # the Hebrew, it does not render it, and counting it as a use makes every helper of
    # this shape un-exemptable.
    def _inert(m):
        return _metadata_only(_body_of(book, m.start())[m.end() - m.start():])

    inert = sorted(m.group(1) for m in takes_he if _inert(m))
    unmapped = sorted(m.group(1) for m in takes_he if not _inert(m))
    if inert:
        print("   OK   tofu/map — %d helper(s) take Hebrew and render none of it, so no "
              "face applies (metadata only): %s" % (len(inert), ", ".join(inert)))

    def comment_spans(txt):
        """Byte ranges covered by `//` line comments, string-aware. Needed because
        the call anchor below also matches a helper NAME MENTIONED IN PROSE -- two
        comments in this corpus say "Rendered ts()." and "via seasonal()". A phantom
        call would re-attribute the next Hebrew string to the wrong face, and since
        `ts` is the face that has everything, it would MASK a real tofu rather than
        report one. Comments are not calls."""
        spans, i, n, instr = [], 0, len(txt), False
        while i < n:
            c = txt[i]
            if instr:
                if c == "\\":
                    i += 2
                    continue
                if c == '"' or c == "\n":
                    instr = False
            elif c == '"':
                instr = True
            elif c == "/" and i + 1 < n and txt[i + 1] == "/":
                j = txt.find("\n", i)
                j = n if j < 0 else j
                spans.append((i, j))
                i = j
                continue
            i += 1
        return spans

    visible, silent, unattributed = [], [], []
    for root, _dirs, files in os.walk(CONTENT):
        for fn in sorted(files):
            if not fn.endswith(".typ"):
                continue
            fp = os.path.join(root, fn)
            txt = open(fp, encoding="utf-8", newline="").read()
            cspans = comment_spans(txt)
            calls = [(m.start(), m.group(1)) for m in call.finditer(txt)
                     if not any(a <= m.start() < b for a, b in cspans)]
            for m in strings.finditer(txt):
                arg = m.group(1)
                marks = sorted({ord(ch) for ch in arg if ord(ch) in MARKSET})
                if not marks:
                    continue
                rel0 = fp.replace(os.sep, "/")
                ln0 = txt[:m.start()].count("\n") + 1
                prev = [c for c in calls if c[0] < m.start()]
                if not prev:
                    # Tripwire B: marked Hebrew with no mapped helper before it in
                    # the file -- this scan cannot say which face renders it.
                    unattributed.append((rel0, ln0, "?", "?",
                                         sorted(marks), arg[:70]))
                    continue
                helper = prev[-1][1]
                face = faces[helper]
                missing = [cp for cp in marks if cp not in cov[face]]
                if not missing:
                    continue
                rel = fp.replace(os.sep, "/")
                line = txt[:m.start()].count("\n") + 1
                row = (rel, line, helper, face, missing, arg[:70])
                # a mark Libertinus also lacks has nowhere left to go: it boxes
                if all(cp in fallback for cp in missing):
                    silent.append(row)
                else:
                    visible.append(row)

    def show(rows, kind):
        for rel, line, helper, face, missing, arg in rows:
            print("        %s:%d  #%s -> %s  [%s]  %s"
                  % (rel, line, helper, face,
                     " ".join("U+%04X" % c for c in missing), kind))
            print("            %s" % arg)

    rc = 0
    if visible:
        print("   FAIL tofu/box — %d locus/loci print a BOX: the mark is in neither "
              "the intended face nor Libertinus" % len(visible))
        show(visible, "box")
        print("        fix: hand these to a cantillated helper (#ts / #sealnt), or")
        print("             drop the accents deliberately and log the ruling.")
        rc = 1
    else:
        print("   OK   tofu/box — no mark lands in a face that boxes it")

    if silent:
        word = "FAIL" if strict else "NOTE"
        print("   %s tofu/fallback — %d locus/loci carry a mark the Hebrew face lacks; "
              "it PRINTS, drawn from Libertinus" % (word, len(silent)))
        print("        These are NOT invisible — stripping them changes the page "
              "(verified 2026-07-30, 21 pages).")
        if strict:
            show(silent, "fallback")
            rc = rc or 1
    else:
        print("   OK   tofu/fallback — every mark is drawn by its own Hebrew face")

    if unmapped or unattributed:
        if unmapped:
            print("   FAIL tofu/map — book.typ helper(s) take Hebrew but resolve to "
                  "no known face: %s" % ", ".join(unmapped))
            print("        give the helper an explicit font: (or route it through "
                  "hb/hbt), so this scan can see which face it prints in.")
        if unattributed:
            print("   FAIL tofu/map — %d marked Hebrew string(s) with no house helper "
                  "before them; face unknown" % len(unattributed))
            show(unattributed, "unattributed")
        rc = 1
    else:
        print("   OK   tofu/map — every marked Hebrew string resolves to a known face")
    return rc


if __name__ == "__main__":
    sys.exit(main())

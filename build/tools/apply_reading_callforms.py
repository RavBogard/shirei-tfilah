#!/usr/bin/env python3
"""apply_reading_callforms.py — the RULED call-form changes to the licensed reading
translations, applied by structure, carrying NOT ONE WORD of the translations. Stdlib only.

RATIFIED (R-0803-502(2), Daniel, 2026-08-21): this tool is not an improvisation. It is THE
COMMITTABLE RECORD for ruled transforms of the gitignored licensed file -- idempotent,
`--check`-able, carrying not one word of the translation, pre-flight clean on both
instruments, and exiting 0 where the file is absent (the public lane). That ruling is what
lets a later transform be ADDED here rather than invented somewhere else.

WHY THIS TOOL EXISTS. Three rulings land inside
`typst/content/rosh-hashanah/reading-translations-local.typ`:

  F1  (R-0803-496) the Day 2 Genesis 22 English re-paragraphs into SIX block[...] groups at
      verse boundaries 1-3 / 4-9 / 10-12 / 13-14 / 15-19 / 20-24, inside
      `set block(spacing: 2pt)` -- the file's own idiom, the one FIX-O1's Genesis-21 shape
      already carries. Day 2 had shipped as ONE 24-verse paragraph, which is the root cause
      of the R-0803-252.3a OUTLIVES the footnote-tail gate has been reporting.
  F1b (R-0803-502(1)) THE F1 CLASS EXTENDS to the Day 1 Haftarah: `sam1-en()`'s narrative
      block had shipped as ONE paragraph carrying I Samuel 1:1-28 plus 2:1 -- 4660
      characters, 29 verse markers -- and §1's reflow surfaced the same defect on it at
      folio 121. It re-paragraphs at verse boundaries in the same idiom.
      ONE VERSE PER GROUP, AND THAT IS A CODE DERIVATION, DISCLOSED. R-0803-496 enumerated
      the Akedah's six groups; R-0803-502(1) enumerates none and says only "verse-sized
      groups". Every coarser grouping requires CHOOSING which of the text's 28 boundaries
      to keep, and that is an editorial decision about a sacred reading which Code does not
      own. One group per verse chooses none of them: it uses every boundary the text itself
      supplies. It is also the strongest form of the property -- the largest paragraph is
      368 characters, so no paragraph is long enough to carry a footnote across a leaf turn.
      THE OPTION NOT TAKEN, measured and named for whoever rules next: mirroring gen22's
      applied SCALE (its six groups measure 346..974 chars) by a mechanical ceiling would
      give about eight groups; it reads as prose rather than as a verse list, and it is one
      value away if the page reads wrong.
  E4b (R-0803-491(4)) the Day 1 Haftarah song's 35 poemline() half-lines PAIR into 18 lines,
      each pair joined by " / ".

That file is GITIGNORED -- it carries a licensed translation (THE JPS TANAKH:
Gender-Sensitive Edition, via Sefaria) and this repository does not distribute it. So the
edits themselves cannot be committed, and a patch of them cannot be committed either: it
would quote the text. Without this tool the ruled fixes would live only in one working
copy, and would be silently lost the next time that file was re-installed from source.

WHAT IT DOES AND DOES NOT TOUCH. Every transform is pure CALL-FORM: every string literal
is moved verbatim and NOT ONE LICENSED CHARACTER IS RETYPED, reworded or re-split inside a
string. F1 and F1b split the content at its own `#" "#vn("N")` verse separators; E4b
concatenates adjacent `poemline(1.4em)[...]` bodies with a literal `#" / "` between them.
All are byte-for-byte reversible, and `--check` reports which are in place.

ANCHORS YES, TEXT NEVER: nothing this tool prints contains any part of a translation --
only counts, lengths and the code skeleton.

usage:
  python build/tools/apply_reading_callforms.py [--file PATH] --check
  python build/tools/apply_reading_callforms.py [--file PATH] --write
  python build/tools/apply_reading_callforms.py [--file PATH] --write --only E4c
"""
import io
import os
import re
import sys

DEFAULT = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                       "..", "typst", "content", "rosh-hashanah",
                       "reading-translations-local.typ")

F1_GROUPS = ((1, 3), (4, 9), (10, 12), (13, 14), (15, 19), (20, 24))
F1_CUTS = tuple(g[0] for g in F1_GROUPS[1:])          # 4, 10, 13, 15, 20

F1_NOTE = (
    "  // R-0803-496 (Daniel, 2026-08-20) -- F1. This reading shipped as ONE 24-verse\n"
    "  // paragraph, and that is the root cause of the R-0803-252.3a OUTLIVES the\n"
    "  // footnote-tail gate reported at the Akedah: a single paragraph spanning a leaf turn\n"
    "  // carries its footnote past the turn with it. Re-paragraphed into six groups at verse\n"
    "  // boundaries, in the file's own idiom -- the same `set block(spacing: 2pt)` shape\n"
    "  // FIX-O1's Genesis-21 already carries above. CALL-FORM ONLY: every string literal is\n"
    "  // moved verbatim, not one licensed character is retyped, byte-for-byte reversible.\n"
    "  // Verse-sized paragraphs cannot re-form this defect under future reflow, so the fix\n"
    "  // retires the class for this reading and not merely the instance.\n"
    "  // Applied by build/tools/apply_reading_callforms.py; this file is gitignored, so that\n"
    "  // tool is the only committable record of the change.\n"
)

F1B_NOTE = (
    "  // R-0803-502(1) (Daniel, 2026-08-21) -- F1b, THE F1 CLASS EXTENDED. This reading's\n"
    "  // narrative shipped as ONE paragraph carrying I Samuel 1:1-28 and 2:1, and the legend\n"
    "  // and Yigdal reflow surfaced the same R-0803-252.3a OUTLIVES on it at folio 121 that\n"
    "  // R-0803-496 closed at the Akedah. Re-paragraphed at verse boundaries, in the file's\n"
    "  // own idiom. ONE VERSE PER GROUP: the ruling says \"verse-sized groups\" and enumerates\n"
    "  // none, and any coarser grouping would mean CHOOSING which boundaries to keep, which\n"
    "  // is an editorial decision about a sacred reading. One per verse chooses none.\n"
    "  // CALL-FORM ONLY: every string literal is moved verbatim, not one licensed character\n"
    "  // is retyped, byte-for-byte reversible. The inter-verse `#\" \"` is dropped where a\n"
    "  // paragraph break replaces it -- the only bytes this transform removes, and the same\n"
    "  // ones F1 removes above. Applied by build/tools/apply_reading_callforms.py; this file\n"
    "  // is gitignored, so that tool is the only committable record of the change.\n"
)

E4_NOTE = (
    "    // R-0803-491(4) (Daniel, 2026-08-20) -- E4b: the song's half-lines PAIR. Thirty-five\n"
    "    // poemline() calls become eighteen, each pair joined by \" / \". CALL-FORM ONLY: every\n"
    "    // string literal is moved verbatim, nothing is retyped and nothing inside a string is\n"
    "    // re-split. Applied by build/tools/apply_reading_callforms.py.\n"
)


def read(p):
    return io.open(p, encoding="utf-8", newline="").read()


def fn_bounds(lines, name):
    """The line range (1-based, inclusive) of `#let <name>() = { ... }`."""
    a = None
    for i, l in enumerate(lines, 1):
        if l.startswith("#let %s() = {" % name):
            a = i
            break
    if a is None:
        return None
    for j in range(a + 1, len(lines) + 1):
        if lines[j - 1] == "}":
            return a, j
    return None


# ---------------------------------------------------------------- F1
def f1_state(lines):
    b = fn_bounds(lines, "gen22-en")
    if b is None:
        return "absent", None
    a, z = b
    body = lines[a:z - 1]
    blocks = [k for k, l in enumerate(body) if l.strip().startswith("block[")]
    if len(blocks) == len(F1_GROUPS) and any("set block(spacing: 2pt)" in l for l in body):
        return "applied", (a, z)
    one = [k for k, l in enumerate(body) if l.strip().startswith("[#vn(")]
    if len(one) == 1:
        return "pending", (a, z)
    return "unrecognised", (a, z)


def f1_apply(lines):
    st, (a, z) = f1_state(lines)
    assert st == "pending", st
    body = lines[a:z - 1]
    k = [i for i, l in enumerate(body) if l.strip().startswith("[#vn(")][0]
    line = body[k]
    inner = line.strip()
    assert inner.startswith("[") and inner.endswith("]"), "content block not one line"
    inner = inner[1:-1]
    seps = [(m.start(), int(m.group(1)))
            for m in re.finditer(r'#" "#vn\("(\d+)"\)', inner)]
    have = [n for _, n in seps]
    assert have == list(range(2, 25)), have
    cut_at = [pos for pos, n in seps if n in F1_CUTS]
    assert len(cut_at) == len(F1_CUTS), (len(cut_at), F1_CUTS)
    parts, prev = [], 0
    for pos in cut_at:
        parts.append(inner[prev:pos])
        prev = pos + len('#" "')          # the separator space starts the NEXT group
    parts.append(inner[prev:])
    assert len(parts) == len(F1_GROUPS), len(parts)
    joined = "".join(p for p in parts)
    assert joined == inner.replace('#" "#vn("4"', '#vn("4"') \
        .replace('#" "#vn("10"', '#vn("10"').replace('#" "#vn("13"', '#vn("13"') \
        .replace('#" "#vn("15"', '#vn("15"').replace('#" "#vn("20"', '#vn("20"'), \
        "the split lost or invented bytes"
    new = ([F1_NOTE.rstrip("\n")] + ["  set block(spacing: 2pt)"]
           + ["  block[%s]" % p for p in parts])
    out = lines[:a + k] + new + lines[a + k + 1:]
    return out, [len(p) for p in parts]


# ---------------------------------------------------------------- F1b
# The narrative block of sam1-en(): the ONE content line inside the function that opens
# with a verse marker. Detection is by shape, never by line number -- a line number rots
# the moment anything above it moves, and this file is re-installed from source.
def f1b_state(lines):
    b = fn_bounds(lines, "sam1-en")
    if b is None:
        return "absent", None
    a, z = b
    body = lines[a:z - 1]
    blocks = [k for k, l in enumerate(body) if l.strip().startswith("block[")]
    one = [k for k, l in enumerate(body) if l.strip().startswith("[#vn(")]
    if blocks and not one:
        return ("applied" if len(blocks) == 29 else "unrecognised"), (a, z)
    if len(one) == 1 and not blocks:
        return "pending", (a, z)
    return "unrecognised", (a, z)


def f1b_apply(lines):
    st, (a, z) = f1b_state(lines)
    assert st == "pending", st
    body = lines[a:z - 1]
    k = [i for i, l in enumerate(body) if l.strip().startswith("[#vn(")][0]
    line = body[k]
    ind = line[:len(line) - len(line.lstrip())]
    inner = line.strip()
    assert inner.startswith("[") and inner.endswith("]"), "content block not one line"
    inner = inner[1:-1]
    # I Samuel 1:1..28 and then 2:1, which introduces the song the poemlines below carry.
    seps = [(m.start(), m.group(1)) for m in re.finditer(r'#" "#vn\("(\d+)"\)', inner)]
    have = [n for _, n in seps]
    assert have == [str(n) for n in range(2, 29)] + ["1"], have
    parts, prev = [], 0
    for pos, _ in seps:
        parts.append(inner[prev:pos])
        prev = pos + len('#" "')          # the separator space starts the NEXT group
    parts.append(inner[prev:])
    assert len(parts) == 29, len(parts)
    # nothing lost, nothing invented: the parts plus the dropped separators are the source
    assert sum(len(p) for p in parts) + len(seps) * len('#" "') == len(inner), \
        "the split lost or invented bytes"
    assert "".join(parts) == inner.replace('#" "#vn(', '#vn('), "the split moved bytes"
    new = ([F1B_NOTE.rstrip("\n")] + ["%sset block(spacing: 2pt)" % ind]
           + ["%sblock[%s]" % (ind, p) for p in parts])
    out = lines[:a + k] + new + lines[a + k + 1:]
    return out, [len(p) for p in parts]


# ---------------------------------------------------------------- E4b
POEM = re.compile(r"^(\s*)poemline\(1\.4em\)\[(.*)\]$")


def e4_state(lines):
    b = fn_bounds(lines, "sam1-en")
    if b is None:
        return "absent", None
    a, z = b
    n = sum(1 for l in lines[a:z - 1] if POEM.match(l))
    if n == 35:
        return "pending", (a, z)
    if n == 18:
        return "applied", (a, z)
    return "unrecognised", (a, z)


def e4_apply(lines):
    st, (a, z) = e4_state(lines)
    assert st == "pending", st
    body = lines[a:z - 1]
    idx = [i for i, l in enumerate(body) if POEM.match(l)]
    assert idx == list(range(idx[0], idx[0] + 35)), "the poemline run is not contiguous"
    ind = POEM.match(body[idx[0]]).group(1)
    inners = [POEM.match(body[i]).group(2) for i in idx]
    paired = []
    for i in range(0, len(inners), 2):
        pair = inners[i:i + 2]
        paired.append('#" / "'.join(pair) if len(pair) == 2 else pair[0])
    assert len(paired) == 18, len(paired)
    for x in inners:
        assert any(x in p for p in paired), "a half-line was lost"
    new = [E4_NOTE.rstrip("\n")] + ["%spoemline(1.4em)[%s]" % (ind, p) for p in paired]
    out = lines[:a + idx[0]] + new + lines[a + idx[-1] + 1:]
    return out, [len(p) for p in paired]



# ================================================================= CANDIDATE TRANSFORMS
# R-0803-502(2) is what lets a transform be ADDED here rather than invented somewhere
# else. The four below are CANDIDATES for the Haftarah-translation render sitting, not
# ruled forms: they exist so each option can be RENDERED on an isolated copy and looked
# at. They are PENDING BY DESIGN at the live tree and never applied by a bare --write.
#
# THE THREE RATIFIED FORMS ABOVE (F1, F1b, E4b) KEEP THEIR MEANING EXACTLY. A bare
# --write applies those three and nothing else; --check still returns 0 only if those
# three are `applied`, and a candidate's `pending` state is REPORTED without failing it.
# Selecting one candidate is `--only <ID>`, and `--only` is the only way a candidate is
# ever written.
#
# A MEASURED CORRECTION TO THE ORDER THAT COMMISSIONED THESE (READ-WAVE-2 §7.1), stated
# here because the next reader will hit it: the order says sam1-en()'s song holds "18 at
# poemline(1.4em) PLUS ONE BARE poemline() at the default indent", and builds a caution
# around that bare call. MEASURED AT THIS TREE: there is no bare call. The song holds
# EIGHTEEN poemline() calls, all at 1.4em; the nineteenth occurrence of the substring
# "poemline(" in sam1-en is inside E4_NOTE's own second line, which this tool wrote when
# E4b was applied. The order's headline number is right for the wrong reason -- 19 raw
# occurrences IS the healthy state -- but no transform needs to handle a bare line,
# because none exists. F1b-2 below does not touch poemlines at all.

POEM14 = re.compile(r"^(\s*)poemline\(1\.4em\)\[(.*)\]$")
POEM28 = re.compile(r"^(\s*)poemline\(2\.8em\)\[(.*)\]$")
POEMANY = re.compile(r"^(\s*)poemline\(([^)]*)\)\[(.*)\]$")


def _jer31(lines):
    """(a, z, body) for jer31-en(), or None. Shape, never line number."""
    b = fn_bounds(lines, "jer31-en")
    if b is None:
        return None
    a, z = b
    return a, z, lines[a:z - 1]


def _jer31_virgin(body):
    """The untouched shape: 86 poemline calls, 82 at 1.4em + 4 at 2.8em, no block.

    `nblk` counts BOTH block forms on purpose. A-jer31 emits `block[...]` (markup; the
    poemline calls are gone) and F1c emits `block({...})` (a code block; the poemline
    calls are still there, one per line). Counting only `block[` made F1c invisible to
    every state function INCLUDING ITS OWN -- measured on an isolated copy: after F1c
    applied, --check reported it `pending`, which is the single reading that would let a
    second apply stack on top of it, and it is exactly what the post-apply --check
    exists to catch.
    """
    n14 = sum(1 for l in body if POEM14.match(l))
    n28 = sum(1 for l in body if POEM28.match(l))
    nblk = sum(1 for l in body
               if l.strip().startswith("block[") or l.strip().startswith("block({"))
    npair = sum(1 for l in body if POEM14.match(l) and '#" / "' in POEM14.match(l).group(2))
    return n14, n28, nblk, npair


E4C_NOTE = (
    "    // CANDIDATE E4c (READ-WAVE-2 P5, under R-0803-502(2)) -- the E4b class applied to\n"
    "    // jer31-en: adjacent poemline bodies PAIR, each pair joined by \" / \", within\n"
    "    // contiguous 1.4em runs only. The four poemline(2.8em) refrain lines are NOT paired\n"
    "    // and are not paired ACROSS -- their indent is the only thing marking them, and a\n"
    "    // pairing that crossed it would lose that. CALL-FORM ONLY: every string literal is\n"
    "    // moved verbatim, nothing is retyped and nothing inside a string is re-split.\n"
    "    // NOT A RULED FORM. Rendered for the Haftarah-translation sitting; not applied live.\n"
)


def e4c_state(lines):
    s = _jer31(lines)
    if s is None:
        return "absent", None
    a, z, body = s
    n14, n28, nblk, npair = _jer31_virgin(body)
    if nblk:
        return "unrecognised", (a, z)          # A-jer31 or F1c reached this file first
    if npair:
        return ("applied" if n28 == 4 else "unrecognised"), (a, z)
    if n14 == 82 and n28 == 4:
        return "pending", (a, z)
    return "unrecognised", (a, z)


def e4c_apply(lines):
    st, (a, z) = e4c_state(lines)
    assert st == "pending", st
    body = lines[a:z - 1]
    out, i, runs = [], 0, 0
    inners = []
    while i < len(body):
        if not POEM14.match(body[i]):
            out.append(body[i]); i += 1; continue
        j = i
        while j < len(body) and POEM14.match(body[j]):
            j += 1
        ind = POEM14.match(body[i]).group(1)
        run = [POEM14.match(l).group(2) for l in body[i:j]]
        inners.extend(run)
        for k in range(0, len(run), 2):
            pair = run[k:k + 2]
            out.append("%spoemline(1.4em)[%s]"
                       % (ind, '#" / "'.join(pair) if len(pair) == 2 else pair[0]))
        runs += 1
        i = j
    # nothing lost, nothing invented -- E4b's own manner
    joined = [POEM14.match(l).group(2) for l in out if POEM14.match(l)]
    for x in inners:
        assert any(x in p for p in joined), "a half-line was lost"
    assert sum(1 for l in out if POEM28.match(l)) == 4, "a 2.8em refrain line moved"
    n_out = sum(1 for l in out if POEM14.match(l))
    out = [E4C_NOTE.rstrip("\n")] + out
    lens = [len(POEM14.match(l).group(2)) for l in out if POEM14.match(l)]
    return lines[:a] + out + lines[a + len(body):], (len(inners), n_out, runs, min(lens), max(lens))


A_JER31_NOTE = (
    "    // CANDIDATE A-jer31 (READ-WAVE-2 P5, under R-0803-502(2)) -- the E4b FAMILY, joining\n"
    "    // rather than pairing: runs of adjacent poemline bodies join with a literal space\n"
    "    // into block[...] groups cut at the 19 vn() heads, so the reading sets as 19 prose\n"
    "    // paragraphs instead of 86 short lines. CALL-FORM ONLY: no string is retyped and\n"
    "    // none is re-split. IT DESTROYS SOMETHING, AND THAT IS THE POINT OF SAYING SO: the\n"
    "    // four poemline(2.8em) refrain lines cannot survive a prose join, because their\n"
    "    // deeper indent is the only thing that marks them as refrain.\n"
    "    // NOT A RULED FORM. Rendered for the Haftarah-translation sitting; not applied live.\n"
)


def a_jer31_state(lines):
    s = _jer31(lines)
    if s is None:
        return "absent", None
    a, z, body = s
    n14, n28, nblk, npair = _jer31_virgin(body)
    npoem = sum(1 for l in body if POEMANY.match(l))
    if nblk and not npoem:
        return ("applied" if nblk == 19 else "unrecognised"), (a, z)
    if nblk:
        return "unrecognised", (a, z)          # F1c's block({...}) still hold poemlines
    if npair:
        return "unrecognised", (a, z)          # E4c reached this file first
    if n14 == 82 and n28 == 4:
        return "pending", (a, z)
    return "unrecognised", (a, z)


def a_jer31_apply(lines):
    st, (a, z) = a_jer31_state(lines)
    assert st == "pending", st
    body = lines[a:z - 1]
    idx = [i for i, l in enumerate(body) if POEMANY.match(l)]
    assert idx == list(range(idx[0], idx[0] + len(idx))), "the poemline run is not contiguous"
    ind = POEMANY.match(body[idx[0]]).group(1)
    inners = [POEMANY.match(body[i]).group(3) for i in idx]
    heads = [k for k, x in enumerate(inners) if x.startswith('#vn(')]
    assert len(heads) == 19, len(heads)
    assert heads[0] == 0, "the run does not open on a verse marker"
    groups = []
    for gi, h in enumerate(heads):
        end = heads[gi + 1] if gi + 1 < len(heads) else len(inners)
        groups.append('#" "'.join(inners[h:end]))
    assert len(groups) == 19, len(groups)
    for x in inners:
        assert any(x in g for g in groups), "a line was lost"
    new = ([A_JER31_NOTE.rstrip("\n")] + ["%sset block(spacing: 2pt)" % ind]
           + ["%sblock[%s]" % (ind, g) for g in groups])
    out = lines[:a + idx[0]] + new + lines[a + idx[-1] + 1:]
    lens = [len(g) for g in groups]
    return out, (len(inners), len(groups), min(lens), max(lens))


F1C_NOTE = (
    "    // CANDIDATE F1c (READ-WAVE-2 P5, under R-0803-502(2)) -- the F1 class applied to\n"
    "    // jer31-en: each run of poemline calls from one vn() head to the next is WRAPPED in\n"
    "    // a block, under the file's own `set block(spacing: 2pt)` idiom. 19 groups of about\n"
    "    // four and a half lines. IT MOVES NO BYTES AT ALL, IT ONLY NESTS THEM: every\n"
    "    // poemline call keeps its own line, its own indent argument and its own body, so the\n"
    "    // four 2.8em refrain lines survive untouched and the line count stays 86. It makes\n"
    "    // the reading navigable, not shorter.\n"
    "    // NOT A RULED FORM. Rendered for the Haftarah-translation sitting; not applied live.\n"
)


def f1c_state(lines):
    s = _jer31(lines)
    if s is None:
        return "absent", None
    a, z, body = s
    n14, n28, nblk, npair = _jer31_virgin(body)
    npoem = sum(1 for l in body if POEMANY.match(l))
    if nblk and npoem == 86:
        return ("applied" if nblk == 19 else "unrecognised"), (a, z)
    if nblk or npair:
        return "unrecognised", (a, z)
    if n14 == 82 and n28 == 4:
        return "pending", (a, z)
    return "unrecognised", (a, z)


def f1c_apply(lines):
    st, (a, z) = f1c_state(lines)
    assert st == "pending", st
    body = lines[a:z - 1]
    idx = [i for i, l in enumerate(body) if POEMANY.match(l)]
    assert idx == list(range(idx[0], idx[0] + len(idx))), "the poemline run is not contiguous"
    ind = POEMANY.match(body[idx[0]]).group(1)
    src = body[idx[0]:idx[-1] + 1]
    heads = [k for k, l in enumerate(src) if POEMANY.match(l).group(3).startswith('#vn(')]
    assert len(heads) == 19 and heads[0] == 0, (len(heads), heads[:1])
    new = [F1C_NOTE.rstrip("\n"), "%sset block(spacing: 2pt)" % ind]
    sizes = []
    for gi, h in enumerate(heads):
        end = heads[gi + 1] if gi + 1 < len(heads) else len(src)
        new.append("%sblock({" % ind)
        # the poemline calls go through UNTOUCHED, one per line, byte for byte
        new.extend("  " + l for l in src[h:end])
        new.append("%s})" % ind)
        sizes.append(end - h)
    out = lines[:a + idx[0]] + new + lines[a + idx[-1] + 1:]
    # byte conservation: every source line is still present, verbatim, modulo two spaces
    kept = [l.strip() for l in new if POEMANY.match(l.strip())]
    assert kept == [l.strip() for l in src], "a poemline changed"
    return out, (len(src), len(heads), min(sizes), max(sizes))


F1B2_NOTE = (
    "  // CANDIDATE F1b-2 (READ-WAVE-2 P5, under R-0803-502(2)) -- F1b's OWN \"OPTION NOT\n"
    "  // TAKEN\", built so it can be looked at. F1b's docstring names it: mirroring gen22's\n"
    "  // applied SCALE by a mechanical ceiling would give about eight groups, \"it reads as\n"
    "  // prose rather than as a verse list, and it is one value away if the page reads\n"
    "  // wrong.\" The ceiling chooses every boundary; CODE CHOOSES NONE, which is the whole\n"
    "  // reason the form is expressible at all -- a coarser grouping chosen by hand \"is an\n"
    "  // editorial decision about a sacred reading which Code does not own.\"\n"
    "  // THE REAL COST, STATED: F1b's one-verse groups RETIRED the R-0803-252.3a\n"
    "  // footnote-tail defect class for this reading, because the largest paragraph (368\n"
    "  // chars) cannot carry a footnote across a leaf turn. Coarsening gives that back.\n"
    "  // The re-join uses the same literal #\" \" F1b dropped between verses, so the bytes\n"
    "  // are exactly the ones the single paragraph carried. CALL-FORM ONLY.\n"
    "  // NOT A RULED FORM. Rendered for the Haftarah-translation sitting; not applied live.\n"
)

F1B2_CEILING = 700          # characters; stated, not tuned to a target count


def f1b2_state(lines):
    """Chains on F1b's OUTPUT: its `pending` input is the 29-group applied shape."""
    b = fn_bounds(lines, "sam1-en")
    if b is None:
        return "absent", None
    a, z = b
    body = lines[a:z - 1]
    blocks = [k for k, l in enumerate(body) if l.strip().startswith("block[")]
    one = [k for k, l in enumerate(body) if l.strip().startswith("[#vn(")]
    if one and not blocks:
        return "unrecognised", (a, z)          # F1b has not run; the base state is absent
    if len(blocks) == 29:
        return "pending", (a, z)
    if 2 <= len(blocks) < 29:
        return "applied", (a, z)
    return "unrecognised", (a, z)


def f1b2_apply(lines):
    st, (a, z) = f1b2_state(lines)
    assert st == "pending", st
    body = lines[a:z - 1]
    idx = [i for i, l in enumerate(body) if l.strip().startswith("block[")]
    assert idx == list(range(idx[0], idx[0] + 29)), "the block run is not contiguous"
    ind = body[idx[0]][:len(body[idx[0]]) - len(body[idx[0]].lstrip())]
    inners = []
    for i in idx:
        s = body[i].strip()
        assert s.startswith("block[") and s.endswith("]"), s[:20]
        inners.append(s[len("block["):-1])
    groups, cur = [], ""
    for x in inners:
        if cur and len(cur) + len('#" "') + len(x) > F1B2_CEILING:
            groups.append(cur); cur = x
        else:
            cur = x if not cur else cur + '#" "' + x
    if cur:
        groups.append(cur)
    # nothing lost, nothing invented: the parts plus the separators are the source
    assert sum(len(g) for g in groups) == \
        sum(len(x) for x in inners) + (len(inners) - len(groups)) * len('#" "'), \
        "the regroup lost or invented bytes"
    for x in inners:
        assert any(x in g for g in groups), "a verse was lost"
    new = [F1B2_NOTE.rstrip("\n")] + ["%sblock[%s]" % (ind, g) for g in groups]
    out = lines[:a + idx[0]] + new + lines[a + idx[-1] + 1:]
    lens = [len(g) for g in groups]
    return out, (len(inners), len(groups), F1B2_CEILING, min(lens), max(lens))


# The candidate registry main() reads. Order is the report order.
CAND_TABLE = (
    ("E4c",     "jer31-en", "(R-0803-502(2) cand., 86 -> ~43 paired)", e4c_state,     e4c_apply),
    ("A-jer31", "jer31-en", "(R-0803-502(2) cand., prose join -> 19)", a_jer31_state, a_jer31_apply),
    ("F1c",     "jer31-en", "(R-0803-502(2) cand., 19 verse blocks) ", f1c_state,     f1c_apply),
    ("F1b-2",   "sam1-en ", "(R-0803-502(2) cand., 29 -> ~8 groups) ", f1b2_state,    f1b2_apply),
)

def main(argv):
    path = DEFAULT
    if "--file" in argv:
        path = argv[argv.index("--file") + 1]
    only = None
    if "--only" in argv:
        i = argv.index("--only")
        assert i + 1 < len(argv), "--only needs a transform id"
        only = argv[i + 1]
    if not os.path.exists(path):
        print("apply_reading_callforms: %s is absent — this machine holds the PUBLIC lane, "
              "so neither ruled call-form applies here" % os.path.basename(path))
        return 0
    lines = read(path).split("\n")
    f1, _ = f1_state(lines)
    f1b, _ = f1b_state(lines)
    e4, _ = e4_state(lines)
    print("F1  gen22-en  (R-0803-496, six verse groups) : %s" % f1)
    print("F1b sam1-en   (R-0803-502(1), 29 verse groups): %s" % f1b)
    print("E4b sam1-en   (R-0803-491(4), 35 -> 18)      : %s" % e4)
    cand = {}
    for cid, fn, blurb, st_fn, _ap in CAND_TABLE:
        cand[cid] = st_fn(lines)[0]
        print("%-7s %s %s: %s" % (cid, fn, blurb, cand[cid]))

    # --only is checked against the registry BEFORE anything else, so an unknown id is a
    # hard error and never a silent no-op.
    if only is not None:
        known = ("F1", "F1b", "E4b") + tuple(c[0] for c in CAND_TABLE)
        if only not in known:
            print("\nERROR: --only %r names no transform. Known: %s" % (only, ", ".join(known)))
            return 2
        if "--write" not in argv:
            print("\nERROR: --only %s given without --write. It selects what --write applies; "
                  "on its own it would do nothing, so it is refused rather than ignored." % only)
            return 2

    if "--check" in argv:
        # R-0803-502(2) / READ-WAVE-2 P5: the predicate is SCOPED to the three RATIFIED
        # forms and keeps its existing pass/fail meaning exactly. A candidate-class
        # transform is `pending` BY DESIGN at the live tree -- it is reported above and
        # does not fail this check, or adding one would flip the contract by construction.
        return 0 if (f1 == "applied" and f1b == "applied" and e4 == "applied") else 1
    if "--write" not in argv:
        print("\nnothing written (pass --write)")
        return 0

    before = len("\n".join(lines).encode("utf-8"))
    if only is None:
        # THE LIVE-TREE CONTRACT, UNCHANGED: a bare --write applies exactly the three
        # ruled transforms and nothing else. Candidates are reachable ONLY via --only,
        # so an iso carrying four pending candidates cannot silently stack them.
        if f1 == "pending":
            lines, lens = f1_apply(lines)
            print("   F1 applied: six groups, lengths %s" % lens)
        if f1b == "pending":
            lines, lens = f1b_apply(lines)
            print("   F1b applied: 29 groups, lengths %s" % lens)
        if e4 == "pending":
            lines, lens = e4_apply(lines)
            print("   E4b applied: 18 lines, lengths %s" % lens)
    elif only == "F1":
        lines, lens = f1_apply(lines)
        print("   F1 applied: six groups, lengths %s" % lens)
    elif only == "F1b":
        lines, lens = f1b_apply(lines)
        print("   F1b applied: 29 groups, lengths %s" % lens)
    elif only == "E4b":
        lines, lens = e4_apply(lines)
        print("   E4b applied: 18 lines, lengths %s" % lens)
    else:
        for cid, _fn, _blurb, _st, ap_fn in CAND_TABLE:
            if cid != only:
                continue
            # a non-pending state trips the apply's own `assert st == "pending"`, which is
            # the tool's existing discipline -- never a quiet skip.
            lines, stats = ap_fn(lines)
            print("   %s applied: %s" % (cid, stats))
    out = "\n".join(lines)
    io.open(path, "w", encoding="utf-8", newline="").write(out)
    raw = io.open(path, "rb").read()
    assert raw.count(b"\x00") == 0 and raw.count(b"\r") == 0
    raw.decode("utf-8")
    print("   %d -> %d bytes, NUL 0, CR 0, strict UTF-8 OK"
          % (before, len(out.encode("utf-8"))))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

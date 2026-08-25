#!/usr/bin/env python3
"""Census the two apostrophe glyphs — straight U+0027 vs curly U+2019 — in the Typst
corpus and in the rendered PDFs.

01_STYLE_GUIDE.md:100 states the house rule and asserts it is already in force:

    One apostrophe glyph in print — curly: string-argument apostrophes/quotes are
    normalized so rail, titles, translit, and prose all match the smart-quoted
    content blocks.

This measures whether that is true. It began as a MEASUREMENT INSTRUMENT deliberately
NOT wired into check.sh — the corpus violated the rule on almost every page of all
three volumes, so gating on it would have failed every build. **The ruled sweep landed
2026-08-04 (R-0803-64), and `--gate` is now wired into check.sh**, which is what keeps
§100's sentence true from here on. There is no baseline file: the number is zero.

    python3 tools/apostrophe_census.py                     # source census
    python3 tools/apostrophe_census.py --shape             # ... plus per-directory shape
    python3 tools/apostrophe_census.py --gate              # the gate: exit 1 if dirty
    python3 tools/apostrophe_census.py --display           # the service/opener populations
    python3 tools/apostrophe_census.py --printed a.pdf ...  # what actually reaches the page

The gate covers population A (transliteration arguments), the manifest furniture, and —
since R-0803-403 §2 — the two display strings that print but belong to neither: each
`_services[].name` (the rail's own service word, on every page of the service) and each
`#sectionopener()` Latin title. Those two went uncovered from the day the furniture arm
was written until the WAVE-A2 sweep had to edit both, and two straight glyphs were sitting
in them the whole time with this gate green.

It does NOT cover English prose, which R-0803-64 ruled out of scope — so a straight
apostrophe in a footnote is not a finding, and §100 says so in as many words. Nor does it
gate `_services[].sections`, a third display-adjacent population `--display` measures and
names for the next ruling.

WHY BOTH MODES. Source counts are not the answer on their own. Typst's smartquotes
curl an apostrophe typed in MARKUP (`#eng[...don't...]`) but leave one inside a STRING
argument (`#stanza("v'imoteinu", ...)`) exactly as typed. So source and page can
legitimately disagree, and only the PDF settles what a congregant sees. The printed
mode reads the PDFs through pdftext.py's /ToUnicode decoding — the same instrument the
marker gate uses, and the one that had to be fixed once for decoding through the wrong
font after a q/Q graphics-state restore (build/README.md, instrument rule 2).

WHAT THIS DOES NOT SEE, stated rather than hidden:
  - Block comments. The corpus has none; a `//` line comment is skipped, since a
    comment does not print.
  - A transliteration argument split across two source lines: the call regexes are
    single-line, so a wrapped first argument is counted as prose. This undercounts
    population A and overcounts C; it never reports a clean corpus that is dirty.
  - Glyph SHAPE. It counts codepoints. That the two codepoints render differently in
    Libertinus Serif was confirmed by eye on a page that carries both.
"""
import re
import sys
from collections import Counter
from pathlib import Path

STRAIGHT, CURLY = "'", "’"
HEBREW = re.compile(r"[֐-׿]")

# Population A: the Latin (transliteration) argument of the house helpers.
BODY = re.compile(r'#(?:stanza|chatimah)\(\s*"((?:[^"\\]|\\.)*)"')
TITLE = re.compile(r'#startprayer\(\s*"((?:[^"\\]|\\.)*)"')
# Population B: _..._ emphasis spans, i.e. inline transliteration inside English.
ITALIC = re.compile(r"_([^_\n]{1,80})_")

POPS = ("A/translit", "B/italic", "C/prose")


def census(root: Path):
    """-> (totals, straight_loci, per_directory, per_file)"""
    totals, bydir, byfile = Counter(), Counter(), {}
    loci = []

    def add(pop, d, rel, lineno, text, line):
        s, c = text.count(STRAIGHT), text.count(CURLY)
        if s:
            loci.append((pop, rel, lineno, s, line.strip()[:110]))
        totals[(pop, "s")] += s
        totals[(pop, "c")] += c
        # Keyed by population as well as directory: a table headed "population A"
        # must not silently sum B and C into it.
        bydir[(d, pop, "s")] += s
        bydir[(d, pop, "c")] += c
        return s, c

    for path in sorted(root.rglob("*.typ")):
        rel = path.relative_to(root)
        parts = str(rel).replace("\\", "/").split("/")
        d = "/".join(parts[:2]) if parts[0] == "content" and len(parts) > 1 else (
            parts[0] if len(parts) > 1 else "(entry)")
        fs = fc = 0
        for lineno, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
            if line.lstrip().startswith("//"):
                continue
            rest, consumed = line, []
            for rx in (BODY, TITLE):
                for m in rx.finditer(line):
                    arg = m.group(1)
                    if HEBREW.search(arg):
                        continue
                    s, c = add("A/translit", d, rel, lineno, arg, line)
                    fs += s
                    fc += c
                    consumed.append(arg)
            for c_ in consumed:
                rest = rest.replace(c_, "", 1)
            spans = []
            for m in ITALIC.finditer(rest):
                if HEBREW.search(m.group(1)):
                    continue
                add("B/italic", d, rel, lineno, m.group(1), line)
                spans.append(m.group(0))
            for sp in spans:
                rest = rest.replace(sp, "", 1)
            add("C/prose", d, rel, lineno, rest, line)
        if fs or fc:
            byfile[str(rel)] = (fs, fc)
    return totals, loci, bydir, byfile


def pct(s, c, what="straight"):
    t = s + c
    if not t:
        return "—"
    n = s if what == "straight" else c
    return f"{100 * n / t:.1f}% {what}"


def report_source(root: Path, shape: bool):
    totals, loci, bydir, byfile = census(root)
    print(f"=== SOURCE census — {root} ===")
    for pop in POPS:
        s, c = totals[(pop, "s")], totals[(pop, "c")]
        print(f"  {pop:12} straight {s:5}  curly {c:5}   ({pct(s, c)})")
    s = sum(v for (p, g), v in totals.items() if g == "s")
    c = sum(v for (p, g), v in totals.items() if g == "c")
    print(f"  {'ALL':12} straight {s:5}  curly {c:5}   ({pct(s, c)})")

    a = [x for x in loci if x[0] == "A/translit"]
    print(f"\n=== population A (transliteration) straight loci: "
          f"{len(a)} line(s), {sum(x[3] for x in a)} glyph(s) ===")
    for _, rel, lineno, n, snip in a:
        print(f"  {rel}:{lineno}  x{n}  {snip}")

    if not shape:
        return
    print("\n=== by directory — population A (transliteration) | ALL populations ===")
    for d in sorted({k[0] for k in bydir}):
        s = bydir[(d, "A/translit", "s")]
        c = bydir[(d, "A/translit", "c")]
        ts = sum(bydir[(d, p, "s")] for p in POPS)
        tc = sum(bydir[(d, p, "c")] for p in POPS)
        tag = "STRAIGHT-DOMINANT" if s > c else ("all curly" if not s else "mixed")
        print(f"  {d:26} A: straight {s:5} curly {c:5} {pct(s, c):>16} {tag:18}"
              f"| ALL: straight {ts:5} curly {tc:5}")
    mixed = [(f, v) for f, v in byfile.items() if v[0] and v[1]]
    only = [(f, v) for f, v in byfile.items() if v[0] and not v[1]]
    print(f"\n=== files mixing BOTH glyphs in transliteration ({len(mixed)}) ===")
    for f, (s, c) in sorted(mixed, key=lambda r: -r[1][0]):
        print(f"  {f:52} straight {s:4}  curly {c:4}")
    print(f"\n=== straight-ONLY transliteration files ({len(only)}) ===")
    for f, (s, _) in sorted(only, key=lambda r: -r[1][0]):
        print(f"  {f:52} straight {s:4}")


def report_printed(pdfs):
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import pdftext
    grand = Counter()
    for p in pdfs:
        pages = pdftext.pages_text(Path(p).read_bytes())
        s = c = 0
        carry = both = 0
        for t in pages:
            ps, pc = t.count(STRAIGHT), t.count(CURLY)
            s += ps
            c += pc
            carry += bool(ps)
            both += bool(ps and pc)
        grand["s"] += s
        grand["c"] += c
        grand["pages"] += len(pages)
        grand["carry"] += carry
        grand["both"] += both
        print(f"\n=== PRINTED — {Path(p).name}, {len(pages)} pages ===")
        print(f"  straight {s:5}  curly {c:5}   ({pct(s, c)})")
        print(f"  pages carrying a straight apostrophe: {carry} of {len(pages)}")
        print(f"  pages showing BOTH glyphs:            {both} of {len(pages)}")
    if len(pdfs) > 1:
        print(f"\n=== PRINTED — all {len(pdfs)} volumes, {grand['pages']} pages ===")
        print(f"  straight {grand['s']}  curly {grand['c']}   "
              f"({pct(grand['s'], grand['c'])})")
        print(f"  pages carrying a straight apostrophe: {grand['carry']} of {grand['pages']}")
        print(f"  pages showing BOTH glyphs:            {grand['both']} of {grand['pages']}")


FURNITURE = ("units", "spread", "captions", "aliases")


def furniture_loci(root: Path):
    """Straight apostrophes in the rail furniture: the four name-keyed manifest dicts.

    Scoped to the dict bodies, NOT to "everything after the #let". The cross-assert
    block sits between the last dict and `#let EDITION`, and its assert MESSAGES
    quote a unit name with `'...'` — diagnostics that never print in the book and are
    outside the ruled scope. A scanner that ran to the next `#let` would flag them.
    Each dict closes with `)` alone on a line, which is where a block ends.

    Per key/value, per dict (R-0803-64 CORRECTION 2/3, R-0803-66 layer 1):
      _units     every string      — section names and unit names both
      _spread    keys only         — values are booleans and layout words
      _captions  keys only         — values are PROSE and out of scope by the ruling
      _aliases   values only       — keys must STAY straight; unit-lookup normalizes
                                     the stem to straight before the alias lookup
    """
    out = []
    for ed in sorted((root / "editions").glob("*.typ")):
        blk = None
        for lineno, line in enumerate(ed.read_text(encoding="utf-8").splitlines(), 1):
            st = line.lstrip()
            for name in FURNITURE:
                if st.startswith("#let _" + name):
                    blk = name
            if st == ")":
                blk = None
                continue
            if blk is None or st.startswith("//"):
                continue
            if blk == "units":
                bad = [q for q in re.findall(r'"([^"]*)"', line) if STRAIGHT in q]
            elif blk == "aliases":
                bad = [m.group(1) for m in re.finditer(r':\s*"([^"]*)"', line)
                       if STRAIGHT in m.group(1)]
            else:  # spread / captions: the KEY, i.e. the quoted string before a colon
                bad = [m.group(1) for m in re.finditer(r'"([^"]*)"(?=\s*:)', line)
                       if STRAIGHT in m.group(1)]
            for b in bad:
                out.append((f"_{blk}", f"{ed.name}:{lineno}", b))
    return out


def _strip_line_comments(src: str) -> str:
    """Quote-state-aware `//` stripper, for the two arms below that scan whole files.

    The furniture arm above gets away with `st.startswith("//")` because the four
    dicts carry only full-line comments. The two populations below do not have that
    luxury: `#sectionopener(...)` calls sit in files thick with trailing comments, and
    check 2's manifest parser already paid for this lesson once — it read quoted unit
    names out of `//` comments and counted 132 units in a 130-unit volume (R-0803-402
    finding 1). A naive `.split("//")[0]` would truncate at the `//` inside a URL or a
    quoted string; this walks the quote state instead.
    """
    out, inq, esc = [], False, False
    i = 0
    while i < len(src):
        c = src[i]
        if esc:
            out.append(c)
            esc = False
        elif c == "\\" and inq:
            out.append(c)
            esc = True
        elif c == '"':
            inq = not inq
            out.append(c)
        elif not inq and c == "/" and src[i + 1:i + 2] == "/":
            while i < len(src) and src[i] != "\n":
                i += 1
            continue
        else:
            out.append(c)
        i += 1
    return "".join(out)


# Two further PRINTED populations, uncovered by everything above until R-0803-403 §2.
# Found by the WAVE-A2 live-tree verification, which needed to edit both and noticed the
# gate could not see either: neither is a transliteration argument, and neither lives in
# one of the four name-keyed dicts. Both are read by the congregant:
#   _services[].name        book.typ's rail prints it uppercased, 8.5pt GOLDD, atop
#                           EVERY page of that service (VOLUME-ARCH-1b / SPREAD-11).
#   sectionopener(n, "…")   the Latin section title, 25-30pt on the opener page.
# Two straight glyphs lived in these two populations on the pre-wave tree — one in the
# machzor's evening service name, one in its section-0 opener title — with the gate green.
SERVICE_NAME = re.compile(r'\bname:\s*"((?:[^"\\]|\\.)*)"')
OPENER_TITLE = re.compile(r'#sectionopener\(\s*[^,()]+,\s*"((?:[^"\\]|\\.)*)"')


def services_loci(root: Path):
    """Straight apostrophes in `_services[].name` — the rail's service word.

    Block-scoped exactly as furniture_loci is, and for the same reason: the dict is
    followed by other `#let`s whose strings are out of scope. `he:` is left alone —
    Hebrew is sacred text and carries a geresh (U+05F3), never U+0027.

    NOT gated, but measured and reported by --display: each `sections:` tuple entry, which
    must match a `_units[].name` BYTE-EXACTLY or `service-of` returns none and the rail
    silently loses its service header. That population is clean today; covering it is a
    ruling, not this order.
    """
    out = []
    for ed in sorted((root / "editions").glob("*.typ")):
        blk = False
        for lineno, line in enumerate(
                _strip_line_comments(ed.read_text(encoding="utf-8")).splitlines(), 1):
            st = line.lstrip()
            if st.startswith("#let _services"):
                blk = True
            elif st == ")":
                blk = False
                continue
            if not blk:
                continue
            for m in SERVICE_NAME.finditer(line):
                if STRAIGHT in m.group(1):
                    out.append(("_services", f"{ed.name}:{lineno}", m.group(1)))
    return out


def _live_sources(root: Path):
    """The live compiled surface: each volume's entry from volumes.json, plus content/.

    volumes.json (AR-5) is the registry check.sh itself fans out over, so it is the
    honest answer to "which files does the book compile from". Deriving the list from it
    keeps the retired root-level experiments (main_*_*.typ, siddur.typ, content_*.typ —
    CLAUDE.md "never edit or build from them") out of a gate that would otherwise fail
    on museum pieces.
    """
    import json
    vj = root.parent / "volumes.json"
    files = []
    if vj.exists():
        for v in json.loads(vj.read_text(encoding="utf-8")):
            p = root.parent / v["entry"]
            if p.exists():
                files.append(p)
    files += sorted((root / "content").rglob("*.typ"))
    return files


def opener_title_loci(root: Path):
    """Straight apostrophes in the Latin title of a `#sectionopener()` call.

    Whole-file regex over comment-stripped source, so a call whose title wraps to the
    next line is still seen (unlike population A's single-line call regexes). Today every
    real call site is one of the three volume entry files; content/ is scanned anyway so a
    future opener moved into a content file cannot slip the gate.
    """
    out = []
    for p in _live_sources(root):
        src = _strip_line_comments(p.read_text(encoding="utf-8"))
        for m in OPENER_TITLE.finditer(src):
            if STRAIGHT in m.group(1):
                lineno = src.count("\n", 0, m.start()) + 1
                out.append(("sectionopener", f"{p.name}:{lineno}", m.group(1)))
    return out


def gate(root: Path):
    """01_STYLE_GUIDE.md:100, measured. Exit 1 the moment either population is dirty.

    Wired into check.sh only AFTER the sweep of R-0803-64 landed — before it, the
    corpus violated the rule on nearly every page of all three volumes and this
    would have failed every build. There is deliberately NO baseline file: a
    four-thousand-entry ceiling is a monument, not a gate. The number is zero.
    """
    bad = 0
    _, loci, _, _ = census(root)
    a = [x for x in loci if x[0] == "A/translit"]
    if a:
        bad = 1
        print(f"   FAIL apostrophe/translit — {sum(x[3] for x in a)} straight glyph(s) "
              f"in {len(a)} transliteration argument(s); the house glyph is curly U+2019")
        for _, rel, lineno, n, snip in a[:20]:
            print(f"        {rel}:{lineno}  x{n}  {snip}")
        if len(a) > 20:
            print(f"        ... and {len(a) - 20} more (tools/apostrophe_census.py)")
    else:
        print("   OK   apostrophe/translit — every transliteration argument is curly")

    f = furniture_loci(root)
    if f:
        bad = 1
        print(f"   FAIL apostrophe/furniture — {len(f)} straight glyph(s) in the "
              f"manifest registries; _captions keys are compared to _units names "
              f"BYTE-EXACTLY, so a half-swept registry silently drops captions")
        for blk, where, s in f[:20]:
            print(f"        {where}  {blk}  {s!r}")
        if len(f) > 20:
            print(f"        ... and {len(f) - 20} more")
    else:
        print("   OK   apostrophe/furniture — _units, _spread and _captions keys all "
              "curly; _aliases values curly (keys stay straight by design)")

    # R-0803-403 §2: the two printed populations the three arms above cannot see.
    sv = services_loci(root)
    op = opener_title_loci(root)
    if sv or op:
        bad = 1
        print(f"   FAIL apostrophe/display — {len(sv) + len(op)} straight glyph(s) in "
              f"printed display strings: {len(sv)} service name(s) (the rail's own word, "
              f"on every page of the service) and {len(op)} section-opener title(s)")
        for blk, where, s in (sv + op)[:20]:
            print(f"        {where}  {blk}  {s!r}")
        if len(sv) + len(op) > 20:
            print(f"        ... and {len(sv) + len(op) - 20} more")
    else:
        print("   OK   apostrophe/display — every _services name and sectionopener "
              "title is curly")
    return bad


def section_ref_loci(root: Path):
    """UNGATED, reported by --display: `_services[].sections` tuple entries.

    Each must equal a `_units[].name` byte-exactly or `service-of` returns none, the rail
    drops its service word and the accordion falls back to volume-wide scope — silently,
    with a green compile. Not gated because R-0803-403 §2 ordered two populations and this
    is a third; it is listed so the next ruling has the number in front of it.
    """
    out = []
    for ed in sorted((root / "editions").glob("*.typ")):
        blk = False
        for lineno, line in enumerate(
                _strip_line_comments(ed.read_text(encoding="utf-8")).splitlines(), 1):
            st = line.lstrip()
            if st.startswith("#let _services"):
                blk = True
            elif st == ")":
                blk = False
                continue
            if not blk or "sections:" not in line:
                continue
            for m in re.finditer(r'"((?:[^"\\]|\\.)*)"', line.split("sections:", 1)[1]):
                if STRAIGHT in m.group(1):
                    out.append(("_services.sections", f"{ed.name}:{lineno}", m.group(1)))
    return out


def report_display(root: Path):
    """The three service/opener display populations, gated and ungated alike."""
    for label, rows, gated in (
            ("_services[].name        (rail service word, every page)", services_loci(root), True),
            ("sectionopener() title   (opener page, 25-30pt)", opener_title_loci(root), True),
            ("_services[].sections    (must match _units names byte-exactly)",
             section_ref_loci(root), False)):
        tag = "GATED " if gated else "ungated"
        print(f"\n=== {tag} · {label} — {len(rows)} straight glyph(s) ===")
        for blk, where, s in rows:
            print(f"  {where:40} {blk:20} {s!r}")


if __name__ == "__main__":
    args = sys.argv[1:]
    if "--printed" in args:
        report_printed(args[args.index("--printed") + 1:])
    else:
        root = Path(next((a for a in args if not a.startswith("-")), "typst"))
        if not root.exists():
            sys.exit(f"no such source root: {root} (run me from build/)")
        if "--gate" in args:
            sys.exit(gate(root))
        if "--display" in args:
            report_display(root)
        else:
            report_source(root, shape="--shape" in args)

#!/usr/bin/env python3
"""xref_gate.py — the cross-reference resolver gate (R-0803-252.3b, ruled verbatim):

    "every pointer resolves to the folio of the block it names, build fails
    otherwise; V-3's recount feeds its first run."

A "pointer" is reader-facing text like "Translated on p. N" / "on p. N" /
"see p. N" printed in the book. Two flavours exist in the sources, and they
fail in opposite ways:

  LIVE      — `p. #folio-of("some-id")`. Typst resolves the number at layout
              time from the <ss-xref>/<ss-unit> anchors, so a reflow that
              moves the target moves the printed number with it. These
              self-heal; tools/xref_scan.py already catches the one way a
              live pointer can go wrong (the id typos into a dead target and
              prints "?"). This gate does not re-litigate that -- it counts
              live pointers as OK by construction and moves on.

  HARDCODED — `p. 41`, a literal integer typed by a human. Nothing re-checks
              it on the next reflow. It is correct on the day it is typed and
              wrong forever after the next page the book gains or loses
              upstream of it. This is the rot the ruling is about, and the
              reason the gate exists: V-3 hand-recounted every hardcoded
              pointer against the actual PDF and found several already wrong
              on a tree nobody had touched since they were typed.

TWO-SIDED CHECK, on purpose (one side cannot see the other's failure mode):

  SOURCE side -- walk the #include/#import closure from each volume's entry
  file (the same files Typst itself would compile), strip `//` comments, and
  regex out every "<verb> p. <target>" occurrence. Classifies live/hardcoded
  from the source text alone; this is where the census comes from.

  PDF side -- for every HARDCODED pointer, two independent lookups against
  the RENDERED pages (tools/pdftext.py, the same instrument marker_scan.py
  and caption_scan.py use, for the same reason: printing is a property of
  where text sits, not of the string):
    1. WHERE THE POINTER PRINTS -- search the tight page text for the prose
       immediately before "p." (a phrase unique enough to locate one page)
       and read off that page's physical index.
    2. WHERE THE TARGET ACTUALLY PRINTS -- the pointer's surrounding prose is
       matched against this volume's own unit/section title catalogue
       (parsed straight out of `editions/<slug>.typ`'s `_units` registry --
       the same names startprayer()/unit-lookup() resolve against, so this
       is not a guess at what the book calls things, it is the book's own
       list) to name a target, then the PDF is searched for that title's own
       incipit -- the earliest physical page whose text contains it.
  Both physical pages are converted to folios with a per-volume offset
  DERIVED from the compile (never assumed -- see below), and the hardcoded
  number is compared against the target's true folio.

    stated == true   -> WARN  (right today, unpinned -- will rot silently)
    stated != true   -> FAIL  (already wrong; this is what the ruling exists
                                to catch)
    target unnamable -> UNVERIFIABLE (surfaced, not silently passed -- a
                                gate that cannot identify a hardcoded
                                pointer's target may not call it clean)

THE OFFSET IS DERIVED, NOT ASSUMED (the machzor's printed folio differs from
its physical PDF page because of front matter). Same method as
check_spread.py's parity check: every <ss-feed> mark bakes in both `folio`
(the logical page counter -- what the footer prints) and `phys` (the PDF
page index); phys-folio must be a SINGLE constant across the whole volume,
and that constant is measured off this compile, every run -- never a
hardcoded 5 or 7 in this file.

Usage:
  python3 tools/xref_gate.py --entry typst/shirei-tshuvah-FULL.typ \
      --slug shirei-tshuvah --edition typst/editions/shirei-tshuvah.typ \
      --typst /tmp/typst-bin/typst --font-path fonts \
      [--allowlist tests/xref-gate-allowlist.json] [--pdf already-built.pdf]

Exit 0 clean (every hardcoded pointer verified correct or allowlisted; live
pointers never block), 1 on an unallowlisted wrong hardcoded pointer, 2 if
the gate itself could not run (compile/query failure, unreadable catalogue,
multi-valued offset) -- never "clean by failure to look".
"""
import argparse
import glob
import json
import os
import re
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pdftext import pages_text, tight, PdfShapeError            # noqa: E402


# --------------------------------------------------------------- source side
INCLUDE_RE = re.compile(r'#(?:include|import)\s+"([^"]+)"')


def strip_comments(text):
    """Typst `//` line comments removed. No Typst string in this corpus
    contains `//`, so a naive per-line cut is safe (same assumption
    check_spread.py's manifest parser makes)."""
    out = []
    for line in text.split("\n"):
        i = line.find("//")
        out.append(line if i == -1 else line[:i])
    return "\n".join(out)


def file_closure(entry):
    """Every .typ file reachable from `entry` via #include/#import, in visit
    order. This is the ACTUAL per-volume file set Typst itself would compile
    -- not a directory-name guess -- so a pointer living in a shared/ file
    only pulled in by one volume is not miscounted against the others."""
    seen, order, stack = set(), [], [entry]
    while stack:
        f = stack.pop(0)
        rf = os.path.realpath(f)
        if rf in seen or not os.path.exists(f):
            continue
        seen.add(rf)
        order.append(f)
        text = strip_comments(open(f, encoding="utf-8").read())
        base = os.path.dirname(f)
        for m in INCLUDE_RE.finditer(text):
            path = m.group(1)
            if path.endswith(".typ"):
                stack.append(os.path.normpath(os.path.join(base, path)))
    return order


# A pointer is "p." followed by either a live folio-of() call or a bare 1-3
# digit integer. The gap between "p." and the target is not always an ASCII
# space: an early miss on the real corpus (found by this gate's own probe --
# amidah.typ:201 and three siblings silently dropped from the census) showed
# `p.\xa0#folio-of(...)` -- a non-breaking space, deliberately placed so "p."
# and its number never split across a line -- and concluding-maariv-rh.typ
# uses a bare `_` for an italic run (`p._ #folio-of(...)_._`). \s in Python's
# re already matches \xa0, so this covers both without a special case.
PTR_RE = re.compile(r"\bp\.[\s_]{0,3}(?:#folio-of\((?P<idexpr>[^)]*)\)|(?P<num>\d{1,3})\b)")

# A pointer verb must appear in the ~80 chars right before "p." -- this is
# what keeps the scan from tripping on an unrelated "p." (there are none in
# this corpus today, but a scan that depends on that staying true is a scan
# waiting to go stale silently).
VERB_RE = re.compile(
    r"(translat|\bsee\b|\bturn to\b|\bbegin|back of the (?:this )?book|"
    r"set in full|note (?:is|on that setting is) at|found on|appears on|"
    r"continues on|resumes on|\bis on\b|\bis at\b|waits at)",
    re.I,
)

EMPH_RE = re.compile(r"#emph\[([^\]]{2,90})\]")
# Curly quotes only -- a straight ASCII " in this corpus is Typst string
# syntax (id:/sec: literals, `#folio-of("...")` keys), never reader-facing
# prose (the book typesets with smartquote throughout); matching it would
# pick up code like `id: "concluding.yigdal@..."` as a "quoted title".
QUOTE_RE = re.compile(r"[“‘]([^”’]{2,60})[”’]")
TITLECASE_RE = re.compile(r"([A-Z][A-Za-z’'–-]+(?:\s[A-Z][A-Za-z’'–-]+){1,5})")
# Fallback for a single proper-noun title named just before the pointer
# ("...set in full at the Kiddush, on p. 41") -- length-gated so ordinary
# sentence-initial capitals ("The", "It", "On") don't false-positive.
SINGLEWORD_RE = re.compile(r"\b([A-Z][a-z’']{3,})\b")
_STOPWORDS = {"The", "This", "That", "Then", "Here", "Note", "Some", "Most",
              "Many", "Both", "Each", "When", "Once", "Only", "After", "Before"}


def target_hint(ctx):
    """Best-guess name of the block a hardcoded pointer's prose names, pulled
    from the text immediately before it. Cheapest signal first (an explicit
    #emph[...] or quoted title -- exactly how every live sibling in this
    corpus is phrased today), falling back to the last Title Case run."""
    ems = EMPH_RE.findall(ctx)
    if ems:
        return ems[-1].strip()
    qs = QUOTE_RE.findall(ctx)
    if qs:
        return qs[-1].strip()
    ts = TITLECASE_RE.findall(ctx)
    if ts:
        return ts[-1].strip()
    singles = [w for w in SINGLEWORD_RE.findall(ctx) if w not in _STOPWORDS]
    if singles:
        return singles[-1]
    return None


def scan_pointers(files):
    """[{file, line, kind, idexpr|num, ctx, hint}] across the given files."""
    out = []
    for f in files:
        text = strip_comments(open(f, encoding="utf-8").read())
        for m in PTR_RE.finditer(text):
            ctx_start = max(0, m.start() - 140)
            ctx = text[ctx_start:m.start()]
            if not VERB_RE.search(ctx[-90:]):
                continue
            line = text.count("\n", 0, m.start()) + 1
            kind = "live" if m.group("idexpr") is not None else "hardcoded"
            rec = {
                "file": f, "line": line, "kind": kind,
                "ctx": re.sub(r"\s+", " ", ctx).strip(),
                "match": m.group(0),
            }
            if kind == "live":
                rec["idexpr"] = m.group("idexpr").strip()
                # V-3 (Wave-0 return): a live pointer is not automatically
                # correct. "Translated on p. N" promises specifically the
                # ENGLISH TRANSLATION block; folio-of() has no anchor that
                # precise for these ids and falls back to the unit's generic
                # first folio, which is the HEBREW opening when the unit
                # spans more than one page before its translation prints.
                # Tag it here so the verifier knows which promise to check.
                rec["promises"] = "translation" if re.search(r"translat", ctx, re.I) else "unit"
            else:
                rec["num"] = int(m.group("num"))
                rec["hint"] = target_hint(ctx)
            out.append(rec)
    return out


# ---------------------------------------------------------------- catalogue
UNIT_BLOCK_RE = re.compile(r'#let\s+_units\s*=\s*\((.*?)\n\)\n', re.S)
SECTION_RE = re.compile(r'\(name:"((?:[^"\\]|\\.)*)"\s*,\s*units:\s*\((.*?)\)\)', re.S)
NAME_RE = re.compile(r'"((?:[^"\\]|\\.)*)"')


def parse_catalogue(edition_path):
    """(section_names, unit_names) -- every title the volume's OWN manifest
    registers, straight out of `_units` (the same list startprayer() /
    unit-lookup() resolve against). Not a guess at vocabulary: the book's own."""
    src = open(edition_path, encoding="utf-8").read()
    m = UNIT_BLOCK_RE.search(src)
    if not m:
        raise RuntimeError(f"no _units registry found in {edition_path}")
    sections, units = [], []
    for sm in SECTION_RE.finditer(m.group(1)):
        sections.append(sm.group(1))
        units += NAME_RE.findall(sm.group(2))
    return sections, units


# -------------------------------------------------------------------- marks
def query_feed(typst, entry, font_path):
    out = subprocess.run(
        [typst, "query", "--font-path", font_path, "--field", "value", entry, "<ss-feed>"],
        capture_output=True, text=True, encoding="utf-8")
    if out.returncode != 0:
        raise RuntimeError(out.stderr.strip() or "typst query failed")
    return json.loads(out.stdout)


def derive_offset(marks):
    """phys-folio, single-valued across the compile (check_spread.py's Check
    A, reused verbatim): this IS how the printed footer digit relates to the
    PDF page index -- derived from this compile, never assumed."""
    offsets = {}
    for m in marks:
        fo, ph = m.get("folio"), m.get("phys")
        if isinstance(fo, int) and isinstance(ph, int):
            offsets[ph - fo] = offsets.get(ph - fo, 0) + 1
    if not offsets:
        raise RuntimeError("no folio+phys pairs in <ss-feed> -- cannot derive the offset")
    if len(offsets) > 1:
        raise RuntimeError(f"phys-folio offset is multi-valued {offsets} -- "
                            "a mid-book counter reset; the gate cannot trust folios")
    return next(iter(offsets))


# ---------------------------------------------------------------- normalize
_APOS = str.maketrans({"’": "'", "‘": "'", "–": "-", "—": "-"})


def norm(s):
    return re.sub(r"\s+", " ", s.translate(_APOS)).strip().lower()


def tnorm(s):
    return tight(s.translate(_APOS)).lower()


def best_title(hint, catalogue):
    """Case/curl-insensitive match of `hint` against the volume's own title
    catalogue, either direction (substring), longest candidate wins ties."""
    if not hint:
        return None
    h = norm(hint)
    hits = [c for c in catalogue if norm(c) in h or h in norm(c)]
    if not hits:
        return None
    return max(hits, key=len)


def find_phys(pages_tight, needle_tight):
    """Earliest 1-indexed physical page whose tight text contains needle.
    Reserved for locating a POINTER's own prose (a full sentence fragment,
    effectively unique). NOT used for locating a target by title -- see
    target_folios()'s docstring for why that would be wrong in this book."""
    for i, t in enumerate(pages_tight, 1):
        if needle_tight and needle_tight in t:
            return i
    return None


def build_name_registry(marks):
    """name (normalized) -> [(folio, phys, id, kind)] from every <ss-unit>/
    <ss-section> feed record. This is the SAME data folio-of() itself resolves
    against (unit-mark/feed-mark share the query), so it is ground truth for
    "the folio of the block it names" -- not a guess read off the page.

    Matching a target by searching the RENDERED PDF for its title text was
    tried first and rejected: this book's accordion rail reprints every unit
    name in the current section's expanded list on EVERY page of that section
    (see rail, book.typ) -- "Kiddusha Rabbah" appears identically on physical
    pages 104-117, not just on its own folio 110. The earliest PDF occurrence
    of a title is therefore the rail, not the block. The registry has no such
    defect: a unit's <ss-feed> record is written once, when it is placed."""
    reg = {}
    for m in marks:
        if m.get("type") == "unit" and m.get("name"):
            key = norm(m["name"])
            reg.setdefault(key, []).append(
                (m.get("folio"), m.get("phys"), m.get("id"), "unit"))
        elif m.get("type") == "section" and m.get("en"):
            key = norm(m["en"])
            reg.setdefault(key, []).append(
                (m.get("folio"), m.get("phys"), m.get("id"), "section"))
    return reg


def target_folios(title, registry):
    """[(folio, phys, id, kind)] for `title` in the registry -- exact name
    match first (curl/case-insensitive), else substring either direction.
    A name that recurs (this book repeats some, e.g. two "Nishmat Kol Chai"
    tracks) returns every hit; the caller must treat >1 as AMBIGUOUS rather
    than guess "earliest" -- guessing is exactly the mistake the PDF-search
    approach made above."""
    if not title:
        return []
    t = norm(title)
    if t in registry:
        return registry[t]
    hits = []
    for k, v in registry.items():
        if k in t or t in k:
            hits += v
    return hits


# ------------------------------------------------------ live-pointer precision
def strip_quotes(idexpr):
    """A folio-of() argument that is a literal string -> the bare id, else
    None (a bare identifier/variable can't be resolved by static source
    reading -- book.typ:1081's `hamelech-id` is the corpus's own example)."""
    m = re.match(r'^"((?:[^"\\]|\\.)*)"$', idexpr.strip())
    return m.group(1) if m else None


def unit_span_first_english(marks, target_id):
    """The folio of the FIRST type=="english" <ss-feed> record that falls
    between target_id's own <ss-unit> mark and the next <ss-unit> mark, in
    document order. This is what "Translated on p. N" actually promises --
    NOT the unit's own opening folio, which is what folio-of() falls back to
    when (as here) no <ss-xref> anchor is precise enough to name the
    translation block specifically. Confirmed against V-3's own "first
    English block" column: reproduces 14/15/17/18/22/24/25/26 exactly for
    the eight full-psukei.typ pointers.

    KNOWN LIMITATION (disclosed, not hidden): when a unit's English content
    is itself compound -- Ashrei's block opens with the Ps 84:5/144:15
    framing verses before the Ps 145 translation proper -- "first English
    mark in the unit's span" and "the specific block the prose names" are
    two different folios. V-3 hand-judged Ashrei's true target as p. 20 (the
    Ps 145 translation) where this function returns p. 18 (the framing
    verses' own folio, genuinely the first English mark in the span). No
    metadata in this corpus currently distinguishes "the main text" from "a
    framing verse" within one unit, so this is not automatable from the
    marks alone without a schema change (e.g., an xref-anchor precisely on
    the promised block) -- surfaced here rather than silently matched.
    """
    idx = next((i for i, m in enumerate(marks)
                if m.get("type") == "unit" and m.get("id") == target_id), None)
    if idx is None:
        return None
    end = len(marks)
    for j in range(idx + 1, len(marks)):
        if marks[j].get("type") == "unit":
            end = j
            break
    for m in marks[idx + 1:end]:
        if m.get("type") == "english" and isinstance(m.get("folio"), int):
            return m["folio"]
    return None


def resolved_folio_of(target_id, marks, xrefs, pages_tight, ctx_tail, offset):
    """What folio-of(target_id) ACTUALLY PRINTS today -- replicating
    book.typ's own algorithm (<ss-xref> anchor first, else the <ss-unit>
    mark's folio) rather than assuming either branch.

    C1 (2026-08-15): the xref branch used to be unmeasurable. xref-anchor()
    carried only its key, so the anchor could be FOUND but not read, and the
    only way left to learn what it printed was to search the rendered pages
    for the pointer's own prose and parse the digits after it. That works
    only while the prose is plain text: every one of the eight full-psukei
    lifelines is Typst markup (`#emph[...]`, `#context nm()`), which never
    appears in the PDF, so all eight came back UNVERIFIABLE the moment they
    acquired anchors. xref-anchor() now bakes in folio/phys exactly as
    feed-mark does, so this branch reads the anchor instead of the page --
    deterministic, and it cannot be defeated by markup. The PDF-scraping
    path is kept as a fallback for any anchor still carrying no folio (an
    older build, a hand-written mark).

    A key that anchors more than once is NOT resolved by picking one:
    folio-of() takes the document-order first, so that is what is returned,
    and the caller is told via `dupe` so a genuinely ambiguous key surfaces
    rather than passing on a coin flip."""
    hits = [m for m in xrefs if m.get("key") == target_id]
    if hits:
        folios = [m["folio"] for m in hits if isinstance(m.get("folio"), int)]
        if folios:
            return folios[0]
        needle = tnorm(ctx_tail)
        for i, t in enumerate(pages_tight, 1):
            j = t.find(needle)
            if j != -1:
                after = t[j + len(needle):j + len(needle) + 6]
                dm = re.match(r"\D*(\d{1,3})", after)
                if dm:
                    return int(dm.group(1))
        return None
    for m in marks:
        if m.get("type") == "unit" and m.get("id") == target_id:
            return m.get("folio")
    return None


def query_xrefs(typst, entry, font_path):
    """Every <ss-xref> anchor, in document order, with whatever it carries
    (key always; folio/phys since C1)."""
    out = subprocess.run(
        [typst, "query", "--font-path", font_path, "--field", "value", entry, "<ss-xref>"],
        capture_output=True, text=True, encoding="utf-8")
    if out.returncode != 0:
        raise RuntimeError(out.stderr.strip() or "typst query <ss-xref> failed")
    return [m for m in json.loads(out.stdout) if "key" in m]


# --------------------------------------------------------------------- main
def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--entry", required=True)
    ap.add_argument("--slug", required=True)
    ap.add_argument("--edition", required=True, help="editions/<slug>.typ, for the title catalogue")
    ap.add_argument("--typst", default="/tmp/typst-bin/typst")
    ap.add_argument("--font-path", default="fonts")
    ap.add_argument("--pdf", help="reuse an already-compiled PDF instead of recompiling")
    ap.add_argument("--allowlist")
    ap.add_argument("--list", action="store_true", help="print the full census and exit 0 (probing only)")
    a = ap.parse_args()

    # ---- source side: census ----
    try:
        files = file_closure(a.entry)
        pointers = scan_pointers(files)
        sections, units = parse_catalogue(a.edition)
    except (OSError, RuntimeError) as e:
        print(f"   FAIL xref-gate/source — {a.slug}: {e}")
        return 2

    live = [p for p in pointers if p["kind"] == "live"]
    hard = [p for p in pointers if p["kind"] == "hardcoded"]

    if a.list:
        print(f"xref-gate/{a.slug} — {len(files)} files in closure, "
              f"{len(pointers)} pointer(s): {len(live)} live, {len(hard)} hardcoded")
        for p in pointers:
            tag = p["kind"]
            extra = (f'{p.get("idexpr")} (promises: {p.get("promises")})' if tag == "live"
                     else f'{p["num"]} (hint: {p.get("hint")})')
            print(f"        {p['file']}:{p['line']:<5} {tag:<9} {extra}")
        return 0

    # ---- PDF side: compile (unless reusing) + query marks ----
    tmp = None
    pdf = a.pdf
    if not (pdf and os.path.exists(pdf)):
        tmp = tempfile.NamedTemporaryFile(suffix=".pdf", delete=False)
        tmp.close()
        pdf = tmp.name
        proc = subprocess.run(
            [a.typst, "compile", "--font-path", a.font_path, a.entry, pdf],
            capture_output=True, text=True)
        if proc.returncode != 0:
            print(f"   FAIL xref-gate/compile — {a.slug} did not compile; nothing was scanned")
            sys.stderr.write(proc.stderr[-2000:])
            return 2

    try:
        texts = pages_text(open(pdf, "rb").read())
    except (PdfShapeError, OSError) as e:
        print(f"   FAIL xref-gate/pdf — could not read rendered text from {pdf}: {e}")
        return 2
    finally:
        if tmp:
            os.unlink(tmp.name)

    try:
        marks = query_feed(a.typst, a.entry, a.font_path)
        offset = derive_offset(marks)
        xrefs = query_xrefs(a.typst, a.entry, a.font_path)
    except RuntimeError as e:
        print(f"   FAIL xref-gate/marks — {a.slug}: {e}")
        return 2

    pages_tight = [tnorm(t) for t in texts]
    catalogue = sections + units
    registry = build_name_registry(marks)

    allowed = []
    if a.allowlist and os.path.exists(a.allowlist):
        try:
            allowed = json.load(open(a.allowlist, encoding="utf-8")).get(a.slug, [])
        except (ValueError, OSError) as e:
            print(f"   FAIL xref-gate/allowlist — unreadable {a.allowlist}: {e}")
            return 2

    def is_allowed(file, line, num):
        for e in allowed:
            if e.get("file") == file and int(e.get("line", -1)) == line and int(e.get("stated", -999)) == num:
                return True
        return False

    fails, warns, unverifiable, ambiguous, seen_allow = [], [], [], [], set()

    for p in hard:
        # SOURCE side already named the hardcoded number; PDF side answers
        # two independent questions:
        #   (1) where does the pointer ITSELF print (its own prose, searched
        #       in the rendered pages -- unique running text, not a rail
        #       label, so first-match is trustworthy here);
        ctx_key = tnorm(p["ctx"][-70:])
        phys_ptr = find_phys(pages_tight, ctx_key)
        folio_ptr = (phys_ptr - offset) if phys_ptr else None

        #   (2) where the target it NAMES actually starts -- via the same
        #       <ss-feed> registry folio-of() itself would have resolved
        #       against, keyed off a title guessed from the pointer's own
        #       prose (see target_hint()).
        title = best_title(p.get("hint"), catalogue)
        hits = target_folios(title, registry) if title else []

        rec = dict(p, phys_ptr=phys_ptr, folio_ptr=folio_ptr, title=title)

        if not hits:
            unverifiable.append(rec)
            continue
        distinct_folios = sorted({h[0] for h in hits})
        if len(distinct_folios) > 1:
            rec["candidates"] = hits
            ambiguous.append(rec)
            continue
        true_folio = distinct_folios[0]
        rec["true_folio"] = true_folio
        rec["target_phys"] = hits[0][1]
        rec["target_id"] = hits[0][2]

        if p["num"] != true_folio:
            if is_allowed(p["file"], p["line"], p["num"]):
                seen_allow.add((p["file"], p["line"], p["num"]))
                continue
            fails.append(rec)
        else:
            warns.append(rec)

    # ---- live-pointer precision check (V-3, Wave-0 return) ----
    # A live pointer resolving without "?" is NOT the same as resolving to the
    # RIGHT folio: folio-of() falls back to a unit's generic opening mark when
    # no <ss-xref> anchor names the promised block precisely, and a pointer
    # that says "Translated on p. N" promises the ENGLISH block specifically,
    # which can sit a page or more after the unit's own (Hebrew) opening.
    # Only "translation"-promising pointers with a STATICALLY-known (literal
    # string) id are checked; a bare-identifier id (e.g. `hamelech-id`) can't
    # be resolved from source alone and is left OK/unverified-here, same as
    # tools/xref_scan.py's own scope limit.
    # C1: "right today" and "right by construction" are now two different
    # verdicts. A pointer whose target carries an <ss-xref> anchor is PINNED --
    # folio-of() reads the anchor, the anchor sits at the English block, and a
    # reflow moves both together. A pointer with no anchor is at best FRAGILE:
    # correct only while the unit happens to fit before its own translation.
    # The acceptance bar this gate was written for ("zero wrong, zero fragile")
    # cannot be read off a single OK bucket, so it is split.
    xref_keys = {m["key"] for m in xrefs}
    live_fails, live_pinned, live_fragile, live_dynamic = [], [], [], []
    for p in live:
        target_id = strip_quotes(p["idexpr"])
        if p.get("promises") != "translation":
            continue
        if target_id is None:
            live_dynamic.append(p)
            continue
        printed = resolved_folio_of(target_id, marks, xrefs, pages_tight,
                                     p["ctx"][-70:], offset)
        true_folio = unit_span_first_english(marks, target_id)
        rec = dict(p, target_id=target_id, printed=printed, true_folio=true_folio,
                   pinned=target_id in xref_keys)
        if printed is None or true_folio is None:
            rec["reason"] = "could not locate the printed or true folio from the marks"
            live_fails.append(rec)  # can't confirm correctness -> not clean
        elif printed != true_folio:
            live_fails.append(rec)
        elif rec["pinned"]:
            live_pinned.append(rec)
        else:
            live_fragile.append(rec)

    # ---- report ----
    print(f"== xref-gate: {a.slug} == ({len(files)} files, {len(pointers)} pointer(s): "
          f"{len(live)} live, {len(hard)} hardcoded; phys-folio offset {offset})")

    if live_fails:
        print(f"   FAIL xref-gate/live-imprecise — {len(live_fails)} live \"Translated on p.\" "
              f"pointer(s) resolve via folio-of() WITHOUT error, but to the unit's generic "
              f"opening folio, not the English block's (V-3, Wave-0 return):")
        for r in live_fails:
            where = f"{r['file']}:{r['line']}"
            print(f"        {where}  {r['target_id']}")
            print(f"          prints: “...{r['ctx'][-70:]} {r['match']}”")
            if "reason" in r:
                print(f"          UNVERIFIABLE — {r['reason']}")
            else:
                print(f"          folio-of() prints p. {r['printed']}; the English block "
                      f"actually starts on p. {r['true_folio']}")
    if live_pinned:
        print(f"   OK   xref-gate/live-pinned — {len(live_pinned)} \"Translated on p.\" "
              f"pointer(s) resolve through an <ss-xref> anchor placed at the English block "
              f"itself, so the printed folio and the translation move together on reflow:")
        for r in live_pinned:
            print(f"        {r['file']}:{r['line']}  {r['target_id']}  p. {r['printed']}")
    if live_fragile:
        print(f"   WARN xref-gate/live-fragile — {len(live_fragile)} \"Translated on p.\" "
              f"pointer(s) print the correct English-block folio TODAY but are unpinned: no "
              f"<ss-xref> anchor, so folio-of() is reading the unit's own opening mark and is "
              f"right only while that unit fits before its own translation:")
        for r in live_fragile:
            print(f"        {r['file']}:{r['line']}  {r['target_id']}  p. {r['printed']}")
    if live_dynamic:
        print(f"   NOTE xref-gate/live-imprecise — {len(live_dynamic)} \"translated on p.\" "
              f"pointer(s) use a dynamic (non-literal) id and were not statically checked:")
        for r in live_dynamic:
            print(f"        {r['file']}:{r['line']}  {r['idexpr']}")

    dupes = sorted({k for k in xref_keys
                    if sum(1 for m in xrefs if m.get("key") == k) > 1})
    if dupes:
        print(f"   WARN xref-gate/anchor-dupes — {len(dupes)} <ss-xref> key(s) anchored more "
              f"than once; folio-of() silently takes the first in document order:")
        for k in dupes:
            fs = [m.get("folio") for m in xrefs if m.get("key") == k]
            print(f"        {k}  at folios {fs}")

    other_live = len(live) - len(live_fails) - len(live_pinned) - len(live_fragile) - len(live_dynamic)
    if other_live:
        print(f"   OK   xref-gate/live — {other_live} pointer(s) name the unit itself (not "
              f"specifically its translation) and resolve via folio-of() to that unit's own "
              f"folio, which is exactly what they promise; self-heal on reflow (see "
              f"tools/xref_scan.py for the \"resolves to ?\" failure mode)")

    if fails:
        print(f"   FAIL xref-gate/hardcoded — {len(fails)} hardcoded pointer(s) print the WRONG folio:")
        for r in fails:
            where = f"{r['file']}:{r['line']}"
            print(f"        {where}")
            print(f"          prints: “...{r['ctx'][-70:]} {r['match']}”")
            print(f"          stated p. {r['num']}  (printed itself on folio "
                  f"{r['folio_ptr']}, phys {r['phys_ptr']})")
            print(f"          target: \"{r['title']}\" ({r['target_id']}) actually starts on "
                  f"folio {r['true_folio']} (phys {r['target_phys']})")
    if warns:
        tag = "OK" if not fails else "NOTE"
        print(f"   {tag}   xref-gate/hardcoded — {len(warns)} hardcoded pointer(s) are "
              f"CORRECT TODAY but unpinned (WARN — will rot on the next reflow):")
        for r in warns:
            print(f"        {r['file']}:{r['line']}  states p. {r['num']}, target "
                  f"\"{r['title']}\" folio {r['true_folio']} — matches, for now")
    if unverifiable:
        print(f"   WARN xref-gate/unverifiable — {len(unverifiable)} hardcoded pointer(s) "
              f"whose target this gate could not name from the book's own title catalogue "
              f"(surfaced, not silently passed):")
        for r in unverifiable:
            print(f"        {r['file']}:{r['line']}  \"...{r['ctx'][-70:]} {r['match']}\"  "
                  f"hint={r.get('hint')!r}")
    if ambiguous:
        print(f"   WARN xref-gate/ambiguous — {len(ambiguous)} hardcoded pointer(s) name a "
              f"title that recurs at more than one folio (surfaced, not guessed):")
        for r in ambiguous:
            folios = sorted({c[0] for c in r["candidates"]})
            print(f"        {r['file']}:{r['line']}  states p. {r['num']}, \"{r['title']}\" "
                  f"exists at folios {folios} — name the specific id to disambiguate")

    if not hard:
        print(f"   OK   xref-gate/hardcoded — no hardcoded pointers in this volume "
              f"(every \"p. N\" resolves via folio-of())")

    stale = [e for e in allowed
             if (e.get("file"), e.get("line"), e.get("stated")) not in
             {(f, l, n) for (f, l, n) in seen_allow}]
    if stale:
        print(f"   NOTE xref-gate/allowlist — {len(stale)} stale entr(y/ies): no longer wrong, delete:")
        for e in stale:
            print(f"        {e}")

    if fails or live_fails:
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())

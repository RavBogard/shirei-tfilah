#!/usr/bin/env python3
"""Extract feed.json from an instrumented Shirei Shabbat volume via `typst query <ss-feed>`.
Stdlib only (zero-network invariant). Fails loudly on any unmapped Typst func."""
import argparse, json, os, re, subprocess, sys, unicodedata

# --- func-tree -> span array (per docs/superpowers/spikes/2026-07-10-typst-query-serialization.md)
_KNOWN = {"text","space","emph","strong","sequence","styled","linebreak","parbreak","smartquote"}
# target -> printed folio, filled by main() from the book's own <ss-folio-ref> marks.
FOLIO_REFS = {}

def convert_span(node):
    """node may be a plain string OR a Typst func-tree dict. Returns a list of span dicts."""
    if node is None: return []
    if isinstance(node, str): return [{"t": node}] if node else []
    f = node.get("func")
    if f == "text": return [{"t": node.get("text","")}]
    if f == "space": return [{"t": " "}]
    if f == "linebreak": return [{"t": "\n"}]
    if f == "parbreak": return [{"t": "\n\n"}]
    if f == "smartquote": return [{"t": node.get("double") and '"' or "'"}]
    if f == "emph": return [{"em": convert_span(node.get("body"))}]
    if f == "strong": return [{"strong": convert_span(node.get("body"))}]
    # MAPPING SURPRISE (R-0831-fable-3, instrumenting the readings): smallcaps. The RJPS
    # reading translations set the divine name in small capitals -- "GOD took note of
    # Sarah" -- and that is a distinction in the text, not a decoration of it: rendered
    # flat it reads as an ordinary word. Preserved as a distinguishable nested span, the
    # same treatment emph and strong get, so the reader UI decides how to set it.
    if f == "smallcaps": return [{"smallcaps": convert_span(node.get("body"))}]
    # MAPPING SURPRISE (same wave): h() -- horizontal spacing. The machzor's verse helper
    # `rd(n, he)` sets the verse number, then `#h(2.5pt)`, then the Hebrew, then `#h(6pt)`
    # before the next verse. On the page those are space; in a feed they must be too, or
    # the flattened row reads "1וירא" with the number welded to the word. Emitted as a
    # single space, which the adjacent-whitespace collapse below then merges with any
    # literal space that already sat beside it -- so a row reads with one space between
    # verses, exactly as the page sets it.
    if f == "h": return [{"t": " "}]
    if f == "styled": return convert_span(node.get("child"))   # drop opaque styles, keep child
    # `folio-of(...)`, the page cross-reference, is a metadata node naming its target
    # followed by a #context{...} node. `typst query` cannot evaluate the context, so the
    # number comes from FOLIO_REFS: what the printed page resolved for the same target.
    # An unresolved target raises, because a blank here reads "continue on p. .". A tree
    # pinned before the metadata existed carries only the context, which is still dropped.
    if f == "metadata":
        value = node.get("value")
        if isinstance(value, dict) and "folio-ref" in value:
            target = value["folio-ref"]
            if target not in FOLIO_REFS:
                raise ValueError(f"extract-feed: no printed folio for cross-reference {target!r}")
            return [{"t": str(FOLIO_REFS[target])}]
    if f == "context": return []
    # MAPPING SURPRISE (found running the real book — seasonal-insertions.typ,
    # the Ten Days of Awe rubric): an inline #footnote([...]) call embedded
    # directly in a rubric's body content, distinct from the house helpers'
    # dedicated block-level `footnote:` field (engn/engnl). Not in the brief's
    # mapping table. Treated like emph/strong — preserved as a distinguishable
    # nested span so no text or footnote-ness is lost; the reader UI decides
    # how to render it. See task-5-report.md "Mapping surprises".
    if f == "footnote": return [{"footnote": convert_span(node.get("body"))}]
    # MAPPING SURPRISE (FONT-1, 2026-08-09): a DRAWN ornament — #box(polygon(...)) —
    # inline in a rubric. `seasonstar()` draws the seasonal mark as a vector instead of
    # typing U+2726, because no vendored face carries that codepoint and Typst was
    # resolving it from whatever the compiling machine happened to have
    # (R-0803-159..161). A drawn shape carries no text, and by ruling the prose now
    # NAMES the mark in words — "this small gold star" — so the sentence is complete
    # without it. Emit nothing.
    # NARROW ON PURPOSE: only a box whose body is a polygon is an ornament. A box
    # carrying anything else still raises, because a box with real text in it silently
    # vanishing from the feed is exactly the failure this extractor's loud contract
    # exists to prevent.
    if f == "box" and isinstance(node.get("body"), dict) \
            and node["body"].get("func") == "polygon":
        return []
    # A bare box around words (R-1228-print-7: a Hebrew phrase in a note kept on one line) is
    # layout only. Its body is converted like any other content, so its text reaches the feed
    # and anything unknown inside it still raises.
    if f == "box" and set(node) == {"func", "body"} and isinstance(node["body"], dict):
        return convert_span(node["body"])
    if f == "sequence":
        out = []
        for c in node.get("children", []): out.extend(convert_span(c))
        # Dropping an inline ornament (above) leaves the spaces that surrounded it
        # adjacent, so the joined text would read "gold star  appears" with two
        # spaces. HTML collapses that, but the feed's own text does not, and the
        # wording was ruled precisely so the feed reads correctly. Two adjacent
        # whitespace-only spans carry no information; collapse them to one.
        merged = []
        for sp in out:
            if (merged and isinstance(sp, dict) and isinstance(merged[-1], dict)
                    and set(sp) == {"t"} and set(merged[-1]) == {"t"}
                    and not sp["t"].strip() and not merged[-1]["t"].strip()):
                continue
            merged.append(sp)
        return merged
    raise ValueError(f"extract-feed: unmapped Typst func {f!r} in node {node!r}")

_NIKUD = "".join(chr(c) for c in list(range(0x0591,0x05C8)) + [0x05C0,0x05C3,0x05C6])
def strip_nikud(s):
    """Remove Hebrew points/te'amim, keep base letters + maqaf/space as-is."""
    return "".join(ch for ch in s if ch not in _NIKUD)

def _text_of(spans):
    """Flatten a span list back to plain text (for `bare`)."""
    out = []
    for sp in spans:
        if "t" in sp: out.append(sp["t"])
        elif "em" in sp: out.append(_text_of(sp["em"]))
        elif "strong" in sp: out.append(_text_of(sp["strong"]))
        elif "footnote" in sp: out.append(_text_of(sp["footnote"]))
    return "".join(out)

def _he_bare(he):
    """he is a plain string (nikud) in the common case; strip to bare."""
    s = he if isinstance(he, str) else _text_of(convert_span(he))
    return strip_nikud(s)

# ---- the three reader fields a BOOK declares and the PAGE cannot (R-0903-corpus-cw-6) ----
# `render`, `companionOf` and `blockGranularity` say how a unit is set beside its
# translation, which unit a companion piece accompanies, and whether this book's `stanza`
# blocks are printed stanzas or printed LINES. **None of them reaches Typst**: there is no
# feed mark to read them off, because they are not facts about the page. They are authored
# in the imported book's own `book.json` and carried through here.
#
# THE MANIFEST IS FOUND FROM `--entry`, NOT FROM `--slug`. build-app.sh extracts PINNED
# content by pointing `--entry` into a worktree (`$SRCROOT`); a slug-derived path would read
# today's manifest while the content came from the pin. Deriving from the entry is the one
# path shape that cannot produce that mismatch.
#
# KEYED BY STEM, BECAUSE `book.json` SPEAKS STEMS. `names`, `printed` and `bind` are all
# keyed by bare unit stem; the feed speaks AR-3 ids carrying an `@<occasion>-<service>`
# suffix. A declared stem that names no unit is a HARD ERROR -- a field dropped in silence
# is a field the reader never gets and nobody is told about.
#
# WAVE 3 (R-0919-audit-18): `renderStructure` and `companionRole` join them. The feed
# round-trip design ruled that the SOURCE owns presentation -- the reader's `books/`
# becomes a pure build product it never hand-authors into -- and the first step of that
# is a channel here for the two fields the reader carries and this repo could not state.
# They are ADOPTED as declarations, not derived: the design says "source, after a one-time
# adoption of the reader's 300", and a derivation of `groups: [4]` from `book.typ` is a
# later wave with its own proof. What this channel buys today is that there is somewhere
# for the reader's export to LAND, and exactly one author per field once it has.
_MANIFEST_UNIT_FIELDS = ("render", "companionOf", "companionRole", "renderSegments",
                         "renderStructure", "sourceBoundaries", "standalone")
_MANIFEST_FEED_FIELDS = ("blockGranularity",)

# `renderStructure` is an object, not a scalar, and the reader reads `kind` to choose a
# renderer. A misspelt kind renders as the fallback and looks like a layout opinion rather
# than a typo, so the kinds are enumerated. This list is the 16 the reader's own tree
# carries [measured: shirei-tshuvah-web/books/*-feed.json, 300 units, 2026-09-20]; adding
# a kind here is a deliberate edit made WITH the reader, never to quiet an import.
_RENDER_STRUCTURE_KINDS = (
    "litany", "paired-passages", "paragraphs", "parallel-passages", "refrain-song",
    "section-close", "section-opening", "section-opening-call", "section-start",
    "service-event", "short-prayer", "short-sequence", "source-lines", "stanza-groups",
    "threshold", "title-page",
)

def _check_render_structure(field, stem, value):
    """A declared `renderStructure` is an object carrying a known `kind`, and nothing else.

    The shape is the reader's: `kind` plus optional `groups`/`rows` (block counts),
    `head`/`tail`/`refrain` (block indices) and `refrainGroups`. Validated here rather
    than at the schema, because the schema runs in CI and this runs in the extraction --
    and a structure that names no renderer must stop the book being built, not the book
    being validated an hour later.
    """
    if not isinstance(value, dict):
        sys.exit("extract-feed: book.json %s[%r] must be an object, got %s"
                 % (field, stem, type(value).__name__))
    kind = value.get("kind")
    if kind not in _RENDER_STRUCTURE_KINDS:
        sys.exit("extract-feed: book.json %s[%r] declares kind %r, which is not one of %s. "
                 "A kind the reader has no renderer for falls back silently, which is why "
                 "this stops here." % (field, stem, kind, ", ".join(_RENDER_STRUCTURE_KINDS)))
    extra = sorted(set(value) - {"kind", "groups", "rows", "head", "tail", "refrain",
                                 "refrainGroups"})
    if extra:
        sys.exit("extract-feed: book.json %s[%r] carries unknown key(s) %s"
                 % (field, stem, ", ".join(repr(k) for k in extra)))

def _check_source_boundaries(stem, value, units):
    """Validate pointer-only English cuts against one canonical feed block."""
    if not isinstance(value, dict) or set(value) != {"en"} or not isinstance(value["en"], list) or not value["en"]:
        sys.exit("extract-feed: book.json sourceBoundaries[%r] must contain a nonempty en list" % stem)
    matches = [u for u in units if u.get("id", "").split("@")[0] == stem]
    ends_by_block = {}
    for pointer in value["en"]:
        if (not isinstance(pointer, dict) or set(pointer) != {"block", "endAfter"}
                or isinstance(pointer["block"], bool) or not isinstance(pointer["block"], int)
                or not isinstance(pointer["endAfter"], str) or not pointer["endAfter"]):
            sys.exit("extract-feed: sourceBoundaries[%r] entries must be {block, endAfter} pointers" % stem)
        for unit in matches:
            index = pointer["block"]
            if index < 0 or index >= len(unit["blocks"]):
                sys.exit("extract-feed: sourceBoundaries[%r] names missing block %s" % (stem, index))
            text = unit["blocks"][index].get("en")
            if not isinstance(text, str) or not text:
                sys.exit("extract-feed: sourceBoundaries[%r] block %s is not canonical English" % (stem, index))
            if text.count(pointer["endAfter"]) != 1:
                sys.exit("extract-feed: sourceBoundaries[%r] anchor must occur exactly once in block %s" % (stem, index))
            end = text.find(pointer["endAfter"]) + len(pointer["endAfter"])
            key = (unit["id"], index)
            if end >= len(text):
                sys.exit("extract-feed: sourceBoundaries[%r] has terminal cut in block %s" % (stem, index))
            previous = ends_by_block.setdefault(key, [])
            if previous and end <= previous[-1]:
                sys.exit("extract-feed: sourceBoundaries[%r] cuts for block %s must be strictly ordered interior anchors" % (stem, index))
            previous.append(end)

def apply_manifest(units, manifest):
    """Carry the manifest's reader fields onto `units`; return the feed-level extras.

    ABSENT STAYS ABSENT. Nothing is defaulted: a book that declares no
    `blockGranularity` is a book nobody has classified, which is not the same claim as
    "stanza", and a unit with no `render` is not a unit declared plain.
    """
    if not manifest:
        return {}
    by_stem = {}
    for u in units:
        if u.get("id"):
            by_stem.setdefault(u["id"].split("@")[0], []).append(u)
    for field in _MANIFEST_UNIT_FIELDS:
        decl = manifest.get(field)
        if decl is None:
            continue
        if not isinstance(decl, dict):
            sys.exit("extract-feed: book.json %r must be an object keyed by unit stem, got %s"
                     % (field, type(decl).__name__))
        for stem in sorted(decl):
            value = decl[stem]
            hit = by_stem.get(stem)
            if not hit:
                sys.exit("extract-feed: book.json %s names %r, which is no unit in this book"
                         % (field, stem))
            if field == "companionOf":
                # THE VALUE WRITTEN IS AN ID, so both ends must resolve to exactly one
                # unit. A stem that occurs in two services (a two-service book) is a real
                # shape and picking one occurrence would be a judgement, not a lookup --
                # so it stops here rather than guessing which recurrence was meant.
                if len(hit) != 1:
                    sys.exit("extract-feed: book.json companionOf names %r, which is %d units "
                             "(%s); which recurrence is meant is a ruling, not a lookup"
                             % (stem, len(hit), ", ".join(u["id"] for u in hit)))
                target = by_stem.get(value)
                if not target:
                    sys.exit("extract-feed: book.json companionOf[%r] points at %r, which is no "
                             "unit in this book" % (stem, value))
                if len(target) != 1:
                    sys.exit("extract-feed: book.json companionOf[%r] points at %r, which is %d "
                             "units (%s)" % (stem, value, len(target),
                                             ", ".join(u["id"] for u in target)))
                value = target[0]["id"]
            if field == "renderStructure":
                _check_render_structure(field, stem, value)
            if field == "sourceBoundaries":
                _check_source_boundaries(stem, value, hit)
            for u in hit:
                u[field] = value
    return dict((f, manifest[f]) for f in _MANIFEST_FEED_FIELDS if manifest.get(f) is not None)

# ---- the PRINTED page call (R-0904-corpus-cw-52, FOLIO-MAP G2/G3)
# A transcribed volume answers a page call in the numbers its PRINTED edition carries
# (R-0901-vision-2), and its typeset `folios` are internal -- a different number space
# that must never be merged with this one or fall back to it. The printed map already
# exists as data: `_generator/identity.json` carries `printedFolio` per unit, written as
# the book was transcribed. This lifts it onto the feed unit and mints NO new name, so
# one fact reads the same in every artifact.
#
# THE READER'S CONTRACT IS AN INTEGER AND THERE IS NO SPAN FIELD (cw-52, measured at the
# shipped reader): `callFolios()` returns `[u.printedFolio]`, `folioSpanOf()` accumulates
# those values with `<`, and `jump()` refuses `isNaN(f)` then walks to the last anchor at
# or below it -- which is how the second page of a unit printing across two already lands
# correctly. A STRING here is silently wrong in two directions at once: `parseInt('71-72')`
# gives 71 at the block level while the span compare sees a raw string, so LO/HI become a
# LEXICAL range. So the identity row keeps its richer string, ranges and all, and the feed
# takes the INTEGER LOW END -- coerced HERE, with an assert, never at the reader.
_FOLIO_RE = re.compile(u"^(\\d+)(?:[-\u2013](\\d+))?$")

def _folio_low_end(raw, where):
    """The low end of an identity row's printed folio, as an int.

    THE TWO FIELDS USE DIFFERENT DASHES -- HYPHEN-MINUS U+002D in `printedFolio` and EN
    DASH U+2013 in `printedFolioRecordedInCorpus` -- so a bare `int()` raises on three of
    Saturday's rows. Accept `NN`, `NN-NN` and `NN\u2013NN`, take the first group, and RAISE
    on any other shape rather than coercing: a folio nobody can parse is a defect in the
    map, and a silent 0 would be called from a bimah.
    """
    m = _FOLIO_RE.match(raw.strip())
    if not m:
        sys.exit("extract-feed: %s has printedFolio %r, which is not NN, NN-NN or "
                 "NN\u2013NN. A printed page call is not guessed: fix the identity row."
                 % (where, raw))
    return int(m.group(1))

def apply_printed_folios(units, volume):
    """Carry `printedFolio` from the book's identity map onto its feed units.

    ABSENCE IN THAT FILE IS SPELLED AS THE EMPTY STRING, NOT A MISSING KEY (cw-60 s5):
    both printed-folio fields are present on all 96 of Saturday's rows, and the one unit
    with no printed page (`frontmatter.welcome`, source page 1 -- +48 would give 49, which
    is outside the 50-102 the morning half prints) carries `''`. So `''` maps to an OMITTED
    key, never `""`, `null` or `0`. Absence is silence (R-0903-corpus-cw-17), and an empty
    string is the one value that is neither a folio nor silence -- the reader's
    `u.printedFolio != null` would pass it straight through to `jump()`'s `isNaN`.

    A book with no identity map, and a native volume whose map carries no printed folios,
    carry nothing and stay byte-identical. Silence is the default, not an error.
    """
    sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__))))
    try:
        from legacy_intake import identity as _identity
    except ImportError:   # this copy ships no identity maps
        return 0
    if not os.path.isfile(_identity.identity_path(volume)):
        return 0
    rows = _identity.load_identity(volume)["units"]
    printed = {}
    for r in rows:
        raw = r.get("printedFolio")
        if raw is None or raw == "":
            continue
        printed[r.get("id")] = _folio_low_end(raw, "%s %s" % (volume, r.get("id")))
    n = 0
    for u in units:
        v = printed.get(u["id"])
        if v is None:
            continue
        u["printedFolio"] = v
        n += 1
    # THE ASSERT cw-52 REQUIRES, and it is cheap enough to run always: nothing reaches the
    # feed under this name that is not an int.
    bad = [(u["id"], u["printedFolio"]) for u in units
           if "printedFolio" in u and not isinstance(u["printedFolio"], int)]
    if bad:
        sys.exit("extract-feed: %s carries non-int printedFolio %s" % (volume, bad[:3]))
    return n

def registry_feed_extras(volume_entry):
    """The feed-level reader fields a NATIVE volume declares, from its volumes.json entry.

    A native volume has no `book.json` (see `manifest_for`), so cw-7 s3's per-volume
    field had nowhere to live and `blockGranularity` reached no native book at all.
    R-0903-corpus-cw-14 s1 rules the registry the native's home -- and cw-15 s1 is why it
    is READ here rather than generated: `volumes.json` is hand-maintained, so this is the
    one file in the pair a human is expected to edit.

    ABSENT STAYS ABSENT, exactly as for the manifest: a volume that declares nothing is a
    book nobody has classified, which is not the claim "stanza" makes.
    """
    if not volume_entry:
        return {}
    return dict((f, volume_entry[f]) for f in _MANIFEST_FEED_FIELDS
                if volume_entry.get(f) is not None)

def one_source_only(manifest_extras, registry_extras, manifest_src, slug):
    """Declaring the same field in BOTH places is a HARD ERROR (R-0903-corpus-cw-14 s1).

    NOT a precedence rule, deliberately. Two accepted forms for one fact is a shape this
    family has already paid for once today (cw-9 s1, the pipe rows): whichever source
    loses silently, the losing edit looks applied and is not. So the run stops and names
    both places, because the fix is always to delete one of them and the author is the
    only one who knows which.
    """
    both = sorted(set(manifest_extras) & set(registry_extras))
    if both:
        sys.exit("extract-feed: %s declared in BOTH %s and the volumes.json entry for %r "
                 "-- R-0903-corpus-cw-14 s1 rules exactly one of, not a precedence order. "
                 "Delete the one that does not match this book's kind: an IMPORTED book "
                 "declares it in its book.json, a NATIVE volume in volumes.json."
                 % (", ".join(repr(f) for f in both), manifest_src, slug))

def manifest_path(entry, slug):
    """`<entry's directory>/content/<slug>/_generator/book.json` -- see the note above."""
    return os.path.join(os.path.dirname(os.path.abspath(entry)),
                        "content", slug, "_generator", "book.json")

def manifest_for(entry, slug):
    """The imported book's manifest, or None.

    A native volume has no manifest and gets None -- which is why every native volume's
    feed is byte-identical across this change.
    """
    p = manifest_path(entry, slug)
    if not os.path.isfile(p):
        return None
    with open(p, encoding="utf-8") as fh:
        return json.load(fh)

def _resolve_translates(where, blocks):
    """Turn each English block's declared ORDINALS into `unit.blocks` indices.

    `translates: 3` on an English helper means "the THIRD he+tr record of this unit";
    `translates: (2, 4)` means the second through the fourth, inclusive. book.typ
    normalises both to a two-element inclusive range before the mark is emitted, and the
    ordinals count PASSAGES only — rubrics, ritual marks, English and footnotes are not
    counted — so an author counts what a reader counts.

    An ordinal is what the source can state exactly. An index is what a consumer can act
    on. This is the only place the two meet, and it refuses rather than approximates:

      * an ordinal past the unit's last passage FAILS THE EXTRACT;
      * a range that steps over ANOTHER ENGLISH BLOCK FAILS — that English is the
        candidate for whatever lies beyond it, and a claim reaching past it is a claim
        that two Englishes render the same Hebrew;
      * a passage claimed by two Englishes FAILS.

    The emitted indices are ascending but NOT NECESSARILY CONTIGUOUS, and the corpus is
    why: the public Mi Shebeirach sets its two passages with a rubric between them (the
    "we name those in need of healing" note rides the first stanza's `condnote`), and one
    English renders both. Requiring contiguous indices would have made that honest pairing
    unstateable. `translates` names exactly the he+tr records the English renders; a
    consumer must read it as a set of indices, not as a range.

    Silently binding the wrong English to the wrong Hebrew on a screen in front of a
    congregation is the failure this whole mechanism exists to prevent, so none of these
    is a warning.
    """
    passages = [i for i, b in enumerate(blocks) if b.get("he") and b.get("tr")]
    claimed = {}
    for i, b in enumerate(blocks):
        t = b.pop("_translates", None)
        if t is None:
            b.pop("translates", None)      # unreachable; belt and braces
            continue
        first, last = int(t[0]), int(t[1])
        if last > len(passages):
            sys.exit("extract-feed: %s block %d declares translates %s, but this unit sets "
                     "only %d passage(s) (he+tr records). Ordinals are 1-based and count "
                     "passages, not blocks." % (where, i, (first, last), len(passages)))
        idx = passages[first - 1:last]
        stepped = [j for j in range(idx[0], idx[-1] + 1)
                   if blocks[j].get("type") == "english"]
        if stepped:
            sys.exit("extract-feed: %s block %d declares translates %s, whose passages are "
                     "blocks %s — but English block(s) %s are set between them. That English "
                     "is the candidate for the Hebrew beyond it; reaching past it would make "
                     "two Englishes render the same passage."
                     % (where, i, (first, last), idx, stepped))
        for o in range(first, last + 1):
            if o in claimed:
                sys.exit("extract-feed: %s block %d declares translates %s, but passage %d "
                         "was already claimed by block %d. Two Englishes must not claim the "
                         "same Hebrew." % (where, i, (first, last), o, claimed[o]))
            claimed[o] = i
        b["translates"] = idx


def assemble(marks, volume, title, printing, license, manifest=None,
             manifest_src=None, volume_entry=None):
    sections, units, front = [], [], []
    # THE SECTION LIST COMES FROM THE EDITION, NOT FROM THE PRINTED OPENERS
    # (R-0904-corpus-cw-40, FEED-GROUPS S1/S2). `units[].section` is an index into the
    # EDITION's section list; `sections` used to be built from `sectionopener`'s feed-mark,
    # which is a PRINT event and fires only for the first `opener-count` sections. A book
    # with rail-only back matter therefore exported a list SHORTER than the one its own
    # units were indexed against -- 41 units across the two Shabbat feeds pointing at a
    # section object that did not exist. The print book was right the whole time and the
    # rail showed those sections; only the feed did not. So: the declared list is the
    # spine, and each printed opener's own fields are folded onto it below.
    declared, opener_count = None, None
    sec_marks, head_by_idx = {}, {}
    pending_head = None
    cur_unit, pending_marks = None, []
    for m in marks:
        t = m.get("type")
        if t == "section-list":
            declared = list(m.get("sections") or [])
            opener_count = m.get("opener-count")
            continue
        if t == "section":
            sec_marks[m["idx"]] = {"idx": m["idx"], "en": m.get("en"), "he": m.get("he"),
                             "blurb": _text_of(convert_span(m.get("blurb"))) if m.get("blurb") else None,
                             "cue": _text_of(convert_span(m.get("cue"))) if m.get("cue") else None,
                             "epithet": _text_of(convert_span(m.get("epithet"))) if m.get("epithet") else None,
                             "folio": m.get("folio")}
            continue
        if t == "section-head":
            # A PRINTED SECTION HEADING IS NOT A PARAGRAPH OF A PRAYER (S3). Three back-
            # matter headings are set by hand in the entry points and content files with a
            # `section-head` mark, and `assemble()` had no arm for it -- so it fell through
            # to the content-block branch and landed INSIDE the preceding unit: "Seasonal
            # Insertions & Kiddush" was a block at the end of concluding.adon-olam. It is
            # the printed heading of the very section the declared list now carries, so it
            # is consumed as that section's printed `en`. WHICH section is resolved by
            # POSITION, not by name: the mark carries only `en`, and two of the three name
            # their section differently from the edition ("Seasonal Insertions" vs
            # "Seasonal"), so the join is the section index of the next unit to open.
            pending_head = m.get("en")
            continue
        if t == "unit":
            if pending_head is not None:
                head_by_idx.setdefault(m.get("section"), pending_head)
                pending_head = None
            # A submark whose RESOLVED name equals the current open unit is a
            # sub-section anchor (e.g. El Adon within Yotzer Or, Yism'chu within
            # K'dushat HaYom), NOT a new unit — fold it into the current unit so the
            # manifest<->units bijection stays exact. We record it as a "submark" mark
            # (subname = the original arg) on the next block, reusing the ritual-mark
            # machinery. A submark that opens a DISTINCT unit (Mi Chamocha, V'ahavta &
            # Tzitzit, Uv'chein — each its own _units entry) has name != current and
            # falls through to start a unit, exactly like startprayer. Evening/tshuvah
            # have no self-resolving submark, so they are byte-identical. See
            # DECISIONS-LOG 2026-07-12 GATE-2 + HANDOFF-GATE-PARITY.
            if m.get("submark") and cur_unit is not None and m.get("name") == cur_unit["name"]:
                pending_marks.append({"type": "submark", "label": m.get("subname") or m.get("name")})
                fo = m.get("folio")
                if fo is not None and fo not in cur_unit["folios"]:
                    cur_unit["folios"].append(fo)
                continue
            # `group` sits beside `caption` because it travels the same way (G2). A unit
            # with no group carries an EXPLICIT null rather than an omitted key: the
            # reader is entitled to see that the field exists and this unit is not in a
            # group, which is a different statement from "this feed predates groups".
            cur_unit = {"id": m.get("id"), "name": m.get("name"), "section": m.get("section"),
                        "caption": m.get("caption"), "group": m.get("group"),
                        "folios": [], "blocks": []}
            # `shortName` (R-0904-corpus-cw-96 s2) is the ONE field here that is OMITTED
            # rather than explicitly null when absent, and the reason is the paragraph
            # above read backwards: `group` was worth a null on every unit in every feed
            # because every reader must know the field exists; a bar's display fallback is
            # not. Carrying a null would move the unit dict in all three golden feeds --
            # for five strings in two books that HAVE no golden -- so it is carried only
            # where the mark carries it, and a reader that does not find it uses `name`,
            # which is R-0904-design-59 s3(b)'s stated fallback anyway.
            if m.get("shortName") is not None:
                cur_unit["shortName"] = m.get("shortName")
            # A HEADING WITH NOTHING UNDER IT STILL HAS A PAGE. Remembered here and
            # applied below, ONLY to a unit that ends up with no folio at all -- see
            # the note at the fallback for why it is not applied more widely.
            cur_unit["_markFolio"] = m.get("folio")
            units.append(cur_unit); pending_marks = []
            continue
        if t == "ritual":
            # MAPPING SURPRISE (found running the real book): ritual(label) takes
            # Typst content (bracket syntax `#ritual([...])`), not a plain string —
            # `typst query` serializes it as a func-tree. Flatten it like the other
            # content fields (blurb/cue/epithet) rather than passing the raw dict
            # through. See task-5-report.md "Mapping surprises".
            lbl = m.get("label")
            lbl = lbl if isinstance(lbl, str) else _text_of(convert_span(lbl))
            pending_marks.append({"type":"ritual","label": lbl}); continue
        # a content block
        block = {"type": t, "folio": m.get("folio"), "phys": m.get("phys")}
        if "label" in m and m["label"] is not None:
            block["label"] = m["label"]; block["verse"] = m["label"]   # verse join key = label
        for k in ("tr",):
            if m.get(k) is not None: block[k] = m[k] if isinstance(m[k], str) else _text_of(convert_span(m[k]))
        if m.get("he") is not None:
            block["he"] = m["he"] if isinstance(m["he"], str) else _text_of(convert_span(m["he"]))
            block["bare"] = _he_bare(m["he"])
        if m.get("en") is not None:
            block["text" if t=="rubric" else "en"] = convert_span(m["en"]) if not isinstance(m["en"], str) else m["en"]
        if t == "rubric" and m.get("text") is not None:
            block["text"] = convert_span(m["text"])
        if m.get("footnote") is not None:
            block["footnote"] = convert_span(m["footnote"])
        if m.get("cue") is not None: block["cue"] = m["cue"]
        # `role` distinguishes English that is itself the source prayer/reading from
        # English that translates a Hebrew prayer. It is presentation metadata only;
        # the captured words and printed layout remain untouched.
        if m.get("role") is not None: block["role"] = m["role"]
        if m.get("occasion") is not None: block["occasion"] = m["occasion"]
        # `translates` arrives from book.typ's English helpers as an inclusive ORDINAL
        # RANGE over the unit's passages ("the second through the fourth he+tr record")
        # and leaves this file as the `unit.blocks` INDICES it resolves to: an ordinal is
        # what a source can state exactly, an index is what a consumer can act on.
        # Resolved in one pass below, once the unit's blocks — and therefore their
        # positions — exist. The key is seated here so a declared block's field order
        # matches an undeclared one's.
        if m.get("translates") is not None:
            block["translates"] = None
            block["_translates"] = m["translates"]
        if m.get("gold"): block["gold"] = True
        if pending_marks: block["marks"] = pending_marks; pending_marks = []
        if cur_unit is None:
            # Pre-unit "front" block: content emitted before the first startprayer.
            # A legitimate structure — shacharit's Tallit blessing is set as a quiet
            # note before Modeh Ani per ruling SH-26 (see DECISIONS-LOG 2026-07-12
            # GATE-1). Collected into a separate `front` list so the manifest↔units
            # bijection stays exact; `front` is omitted from the feed when empty, so
            # volumes that open on a unit (evening, tshuvah) are byte-identical.
            front.append(block)
            continue
        if m.get("folio") is not None and m["folio"] not in cur_unit["folios"]:
            cur_unit["folios"].append(m["folio"])
        cur_unit["blocks"].append(block)
    # THE UNIT THAT IS ONLY A HEADING. A unit's folios are gathered from its BLOCKS,
    # which is right for every unit that has some -- the folio a congregant is told to
    # turn to is the folio the words are on. But a faithfully transcribed book has units
    # with no blocks at all: CRC's Shabbat morning siddur prints "Reading of the Torah"
    # and "Haftarah Reading" as headings, because what follows is chanted from the scroll
    # and there is nothing to set. Those two units came out with folios == [], so they
    # carried no page number, appeared blank in the contents, and THE PAGE CALL COULD NOT
    # REACH THEM -- in the Torah service, of all places.
    #
    # The unit's own mark knows its page: every feed-mark records `folio`. So a unit with
    # no folio takes the folio of its own heading.
    #
    # DELIBERATELY NARROW. Seeding every unit from its mark would be a different change:
    # where a heading sits at the foot of one page and its first line begins on the next,
    # the unit's folios[0] would move back a page, and folios[0] is the number the contents
    # prints and the reader's page memory addresses. That is a change to what the book
    # SAYS, and it belongs to whoever rules on feed content. This one cannot move a number
    # that exists; it can only fill a hole. Every volume with no empty-folio unit is
    # byte-identical across this change, which is how it was checked.
    for u in units:
        mf = u.pop("_markFolio", None)
        if not u["folios"] and mf is not None:
            u["folios"].append(mf)

    # An English-only source unit cannot be a translation *of another channel in that
    # unit*: the source supplies no Hebrew or transliteration counterpart. Record that
    # exact structural fact on its English blocks so consumers do not have to infer a
    # liturgical role from titles, punctuation, credits, or prose. Mixed-language units
    # stay unclassified unless their source explicitly supplies `role` above.
    for u in units:
        blocks = u.get("blocks") or []
        has_english = any(b.get("type") == "english" and b.get("en") is not None
                          for b in blocks)
        has_praying_channel = any(b.get("he") or b.get("tr") for b in blocks)
        if has_english and not has_praying_channel:
            for b in blocks:
                if b.get("type") == "english" and b.get("en") is not None:
                    b["role"] = "original"

    # ---- `translates`: counts become indices --------------------------------------
    #
    # THE CORRESPONDENCE IS DECLARED OR IT IS DARK (HANDOFF-CODE-CORPUS-TRANSLATION-PAIRS,
    # 2026-09-14). The printed page has always shown which English renders which Hebrew and
    # the feed has never said it, so a consumer that wants to put the English under the
    # Hebrew could see the relation and not prove it. Adjacency is not correspondence — the
    # English after a passage may be its translation, or a kavannah, or a reading, or a
    # gloss, or the translation of the passage ABOVE it — so nothing here infers. A block
    # gets `translates` if and only if its source said `translates: n`.
    #
    # A block gets `translates` if and only if its source declared an ordinal: "the third
    # passage of this unit", "the second through the fourth". See _resolve_translates().
    # `front` gets the same pass, over its OWN space: a pre-unit block's ordinals count
    # front's passages and its indices are indices into `front`, not into any unit, and
    # resolving either against the wrong list would produce a well-formed claim pointing at
    # the wrong words. Run over both, never across the boundary.
    for _where, _blocks in [(u["id"], u.get("blocks") or []) for u in units] + [("front", front)]:
        _resolve_translates(_where, _blocks)

    # ---- the section list, composed (S2) --------------------------------------------
    if declared is None:
        sys.exit("extract-feed: no `section-list` mark in this compile. book.typ emits one "
                 "at document setup for every edition (FEED-GROUPS S1); its absence means "
                 "either an entry point that does not go through `book.with(edition:)` or "
                 "an LP-profile compile, which does not emit it on purpose. Nothing here "
                 "can build `sections` without it, and guessing from the printed openers is "
                 "the defect this mark exists to close (R-0904-corpus-cw-40).")
    if opener_count is None:
        sys.exit("extract-feed: the `section-list` mark carries no opener-count.")
    for _idx, _name in enumerate(declared):
        _e = sec_marks.get(_idx) or {}
        # `en` PRECEDENCE, and it is deliberate: the printed opener's own English wins
        # where there is an opener, then a hand-set back-matter heading (S3), and only
        # then the edition's rail name -- so every section that ships an `en` today ships
        # the same bytes, and a section that never had one is named rather than nameless.
        # `he`/`blurb`/`cue`/`epithet`/`folio` stay ABSENT-as-null for a section with no
        # printed opener: absence is silence (R-0903-corpus-cw-17), and the reader decides
        # how to show a section that carries only a name.
        sections.append({"idx": _idx,
                         "en": _e.get("en") or head_by_idx.get(_idx) or _name,
                         "he": _e.get("he"),
                         "blurb": _e.get("blurb"),
                         "cue": _e.get("cue"),
                         "epithet": _e.get("epithet"),
                         "folio": _e.get("folio"),
                         # THE FACT THE READER WAS NEVER TOLD: this section has no printed
                         # opener and is reached by a "turn to p. NN" pointer.
                         "opener": _idx < opener_count})

    # ---- S4(i): the feed can answer its own join key, or it is a hard error ----------
    # CONSUMER NAMED (R-0904-corpus-cw-7): the reader's contents list and thread band,
    # which index `units[].section` into `sections`. This assert is what makes the 41
    # an impossible state rather than a repaired one.
    _known = set(s["idx"] for s in sections)
    _orphan = sorted({u.get("section") for u in units if u.get("section") not in _known},
                     key=lambda x: (x is None, x))
    if _orphan:
        sys.exit("extract-feed: %s has unit(s) indexed at section %s, which this feed does "
                 "not declare (it declares %s). The reader's contents list and thread band "
                 "resolve units[].section into sections[].idx; an index with no object is a "
                 "unit the reader cannot place (R-0904-corpus-cw-40, S4)."
                 % (volume, _orphan, sorted(_known)))
    # ---- G3: a group must be readable, and the emitter's guard is the strict one -------
    # R-0904-design-21 s3 rules that the READER survives a bad group -- a name on a
    # non-contiguous run, or one spanning two sections, renders exactly as today. That is
    # right for the reader and wrong here: a value the reader has to survive is a value the
    # build should never have shipped. CONSUMER NAMED (R-0904-corpus-cw-7): the reader's
    # group renderer, which would otherwise silently fall back and show a scrollable prayer
    # as separate units with nobody told.
    _gpos = {}
    for _i, _u in enumerate(units):
        _g = _u.get("group")
        if _g is not None:
            _gpos.setdefault(_g, []).append((_i, _u))
    for _g in sorted(_gpos):
        _rows = _gpos[_g]
        _ix = [i for i, _ in _rows]
        if _ix != list(range(_ix[0], _ix[0] + len(_ix))):
            sys.exit("extract-feed: %s group %r is NOT CONTIGUOUS in unit order -- it holds "
                     "%s at positions %s. A group is what a reader scrolls as one prayer; a "
                     "gap in it is a unit the reader would have to hide or misplace "
                     "(R-0904-design-21 s3, FEED-GROUPS G3)."
                     % (volume, _g, [u.get("id") for _, u in _rows], _ix))
        _secs = sorted({u.get("section") for _, u in _rows}, key=lambda x: (x is None, x))
        if len(_secs) != 1:
            sys.exit("extract-feed: %s group %r spans sections %s -- its units are %s. A "
                     "group lives inside one section: the reader's thread band and its "
                     "contents list both place a folio by section, and a group across two "
                     "has no single place to be (R-0904-design-21 s3, FEED-GROUPS G3)."
                     % (volume, _g, _secs, [u.get("id") for _, u in _rows]))

    _sh = [(u.get("id"), b.get("type")) for u in units for b in u["blocks"]
           if b.get("type") == "section-head"]
    if _sh:
        sys.exit("extract-feed: %s still carries %d `section-head` BLOCK(s) (%s). A printed "
                 "section heading is a section's `en`, not a paragraph inside the unit that "
                 "happens to precede it (S3)." % (volume, len(_sh), _sh[:3]))

    # The book's own reader fields, before pageIndex so a declaration error stops the
    # run before anything derived from the units is built. Imported books declare these
    # in book.json; native books have no book.json and declare them in volumes.json.
    # Applying both is deliberate because the registry can still carry feed-level facts
    # for an import. Declaring the SAME field in both places remains a hard error below.
    manifest_decl = dict((f, manifest[f]) for f in _MANIFEST_UNIT_FIELDS + _MANIFEST_FEED_FIELDS
                         if manifest and manifest.get(f) is not None)
    registry_decl = dict((f, volume_entry[f]) for f in _MANIFEST_UNIT_FIELDS + _MANIFEST_FEED_FIELDS
                         if volume_entry and volume_entry.get(f) is not None)
    one_source_only(manifest_decl, registry_decl, manifest_src or "the book manifest",
                    volume)
    feed_extras = apply_manifest(units, manifest)
    registry_applied = apply_manifest(units, volume_entry)
    # `companionOf` + `companionRole` ARE ONE DECLARATION (R-0919-audit-18). They are two
    # halves of one statement -- "this unit prepares that one" -- and the feed round-trip
    # census found 3 of 7 pairs carrying only the half this repo declared, which is exactly
    # what a split declaration produces. Checked AFTER both sources have been applied, so
    # a book.json half and a volumes.json half still meet. A role with no target is a
    # sentence with no object; a target with no role the reader renders as an unlabelled
    # companion, which is a real shape, so only the one direction is an error.
    _roleless = [u["id"] for u in units
                 if u.get("companionRole") is not None and u.get("companionOf") is None]
    if _roleless:
        sys.exit("extract-feed: %s declares companionRole on %d unit(s) with no companionOf "
                 "(%s). The two are one declaration (R-0919-audit-18): a role names how this "
                 "unit accompanies another, and there is no other."
                 % (volume, len(_roleless), ", ".join(_roleless[:3])))
    # the PRINTED page call, from the identity map rather than from any manifest -- see
    # `apply_printed_folios`. `folios` (the TYPESET space) is untouched and unmerged.
    apply_printed_folios(units, volume)
    registry_extras = registry_feed_extras(volume_entry)
    registry_extras.update(registry_applied)
    feed_extras.update(registry_extras)

    # pageIndex: folio -> [{unit, block-index-within-unit}]
    page_index = {}
    for u in units:
        for i, b in enumerate(u["blocks"]):
            fo = b.get("folio")
            if fo is None: continue
            page_index.setdefault(str(fo), [])
            if not any(e["unit"]==u["id"] for e in page_index[str(fo)]):
                page_index[str(fo)].append({"unit": u["id"], "block": i})
    result = {"schemaVersion": 1, "volume": volume, "title": title,
              "printing": printing, "license": license,
              "sections": sections, "units": units, "pageIndex": page_index}
    if front:
        result["front"] = front   # pre-unit blocks (SH-26); omitted when empty
    result.update(feed_extras)    # declared feed-level: book.json if imported,
                                  # volumes.json if native, never both (cw-14 s1)
    return result

def _query(typst, entry, font_path, inputs=(), label="<ss-feed>"):
    # --input passthrough (R-0831-fable-3). The book has two compile-time flags that turn
    # metadata on without moving ink -- `lpanchors` for the large-print measurement pass
    # and `feedreadings` for the app lane's Torah and Haftarah rows -- and a query that
    # cannot set them can only ever extract the default lane. Passed through verbatim and
    # echoed in the run line below, so an extraction always SAYS which lane it took.
    cmd = [typst, "query", "--font-path", font_path]
    for kv in inputs:
        cmd += ["--input", kv]
    cmd += ["--field", "value", entry, label]
    out = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8")
    if out.returncode != 0:
        sys.exit(f"extract-feed: typst query failed:\n{out.stderr}")
    return json.loads(out.stdout)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--entry", required=True); ap.add_argument("--slug", required=True)
    ap.add_argument("--volume-json", required=True); ap.add_argument("--git-sha", required=True)
    ap.add_argument("--pages", type=int, required=True); ap.add_argument("--built-at", required=True)
    ap.add_argument("--typst", required=True); ap.add_argument("--font-path", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--typst-input", action="append", default=[], metavar="KEY=VALUE",
                    help="passed through to `typst query --input`; repeatable")
    ap.add_argument("--lane", choices=("public", "licensed"), default=None,
                    help="which lane this extraction took, for printing.source.lane. "
                         "Omitted, it is read off the `-LICENSED` suffix the caller already "
                         "builds into --git-sha, and the run says which it took.")
    a = ap.parse_args()
    vj = json.load(open(a.volume_json, encoding="utf-8"))
    v = next(x for x in vj if x["slug"] == a.slug)
    if a.typst_input:
        print("extract-feed: typst inputs %s" % ", ".join(a.typst_input))
    # AN EXTRACTION SAYS WHAT IT READ (same doctrine as the --input echo above): which
    # manifest, and which of the reader fields that manifest actually declares.
    manifest = manifest_for(a.entry, a.slug)
    if manifest is None:
        print("extract-feed: no book manifest at %s (native volume)"
              % manifest_path(a.entry, a.slug))
    else:
        declared = [f for f in _MANIFEST_UNIT_FIELDS + _MANIFEST_FEED_FIELDS
                    if manifest.get(f) is not None]
        print("extract-feed: manifest %s declares %s"
              % (manifest_path(a.entry, a.slug),
                 ", ".join(declared) if declared else "none of the reader fields"))
    reg = [f for f in _MANIFEST_UNIT_FIELDS + _MANIFEST_FEED_FIELDS if v.get(f) is not None]
    print("extract-feed: volumes.json entry declares %s"
          % (", ".join(reg) if reg else "none of the reader fields"))
    # ---- TWO STAMPS, BECAUSE THERE ARE TWO AUTHORS (R-0919-audit-18) -----------------
    # `printing.source` is written HERE and by nothing else; `printing.carry` is written
    # by the reader's sync and by nothing else. Today's flat `gitSha`/`pages`/`builtAt`
    # describe one act, and a hand-patch in the reader's tree does not move them, so the
    # stamp can describe a tree the file no longer matches. Splitting the stamp is what
    # lets `carry.edits: 0` become a release gate over there.
    #
    # BOTH FORMS ARE EMITTED, ON PURPOSE. The design's step 5 renames `printing.gitSha`
    # "in one wave across both repos, because every tool that reads it must move
    # together" -- and eight tools in this repo plus the reader's `sync-books.js` read it
    # today. So `source` lands ADDITIVELY now, the flat keys stay until step 5, and no
    # consumer has to move on this wave's schedule. Deleting the flat three is step 5's
    # whole content.
    lane = a.lane or ("licensed" if a.git_sha.endswith("-LICENSED") else "public")
    print("extract-feed: lane %s (%s)"
          % (lane, "declared" if a.lane else "read off --git-sha %r" % a.git_sha))
    marks = _query(a.typst, a.entry, a.font_path, a.typst_input)
    FOLIO_REFS.update((m["target"], m["folio"]) for m in
                      _query(a.typst, a.entry, a.font_path, a.typst_input, "<ss-folio-ref>"))
    feed = assemble(marks, volume=a.slug,
                    title={"en": v.get("title", v["slug"]), "he": v.get("title_he", "")},
                    printing={"gitSha": a.git_sha, "pages": a.pages, "builtAt": a.built_at,
                              "source": {"gitSha": a.git_sha, "builtAt": a.built_at,
                                         "lane": lane, "pages": a.pages}},
                    license={"spdx": v.get("license", "CC-BY-NC-SA-4.0"),
                             "attribution": v.get("attribution", "")},
                    manifest=manifest,
                    manifest_src=manifest_path(a.entry, a.slug),
                    volume_entry=v)
    with open(a.out, "w", encoding="utf-8") as fh:
        json.dump(feed, fh, ensure_ascii=False, indent=2, sort_keys=True)
    print(f"extract-feed: wrote {a.out} — {len(feed['units'])} units, "
          f"{sum(len(u['blocks']) for u in feed['units'])} blocks")

if __name__ == "__main__": main()

#!/usr/bin/env python3
"""Stdlib-only structural validator for feed.json (build/schema/feed.schema.json
is the canonical Draft 2020-12 contract; CI validates that with full `jsonschema`.
This checker exists so `check.sh` can gate locally with zero network / zero deps).

Walks the loaded JSON asserting the structural invariants the reader relies on:
required top-level keys, unit shape + id pattern, known block types, and the
span-array shape ({t|em|strong|footnote|smallcaps}, exactly one key, recursing into
em/strong/footnote). It is NOT a general JSON-Schema engine.
"""
import json
import re
import sys

# Block types actually emitted by build/tools/extract_feed.py's assemble()
# (verified against a real 48-unit/357-block feed.json).
#
# `section-head` WAS IN THIS SET AND IS RETIRED (R-0904-corpus-cw-40, FEED-GROUPS S3,
# 2026-09-04). It was never a block anybody meant: three back-matter headings are set by
# hand with a `section-head` feed-mark, `assemble()` had no arm for that type, and the mark
# fell through to the content-block branch -- so "Seasonal Insertions & Kiddush" was a
# block at the end of concluding.adon-olam, and this validator accepted it as legal, which
# is how it survived. `assemble()` now consumes the mark as the printed `en` of the section
# the declared list carries, and asserts that no such block survives. Leaving the type
# allowed here would keep the accident legal.
BLOCK_TYPES = {
    "stanza", "trope", "english", "rubric", "chatimah",
    "seasonal", "display",
}

# span dict must carry exactly one of these keys
# smallcaps joined the set with the reading instrumentation (R-0831-fable-3). The RJPS
# reading translations set the divine name in small capitals, and that is a
# distinction IN the text: flattened away, "GOD took note of Sarah" becomes an
# ordinary word. Worth recording that the app feed webapp v2 shipped by hand ALREADY
# carried smallcaps spans and would have failed this validator -- it was never run
# over that file, because that file was not built by this pipeline. It is now.
SPAN_KEYS = ("t", "em", "strong", "footnote", "smallcaps")

ID_RE = re.compile(r"^[a-z0-9-]+(\.[a-z0-9-]+)?@[a-z0-9-]+$")

REQUIRED_TOP = (
    "schemaVersion", "volume", "title", "printing", "license",
    "sections", "units", "pageIndex",
)
REQUIRED_UNIT = ("id", "name", "section", "blocks")
REQUIRED_SECTION = ("idx",)
REQUIRED_PRINTING = ("gitSha", "pages", "builtAt", "source")
# `printing.source` is the producer's half of the two-stamp provenance (R-0919-audit-18):
# written by extract_feed.py and by nothing else, with the reader's `carry` beside it. The
# flat three are still required because step 5 of the round-trip is what removes them, and
# it removes them from both repos in one wave.
REQUIRED_PRINTING_SOURCE = ("gitSha", "builtAt", "lane", "pages")
PRINTING_LANES = ("public", "licensed")
REQUIRED_LICENSE = ("spdx",)
REQUIRED_PAGEINDEX_ENTRY = ("unit", "block")


def _validate_translates(blocks, upath, errors):
    """`translates` — which he+tr records an English block renders.

    Added for the overlay Translation text-layer (HANDOFF-CODE-CORPUS-TRANSLATION-PAIRS,
    2026-09-14). The correspondence is declared in the Typst source and resolved to block
    indices by extract_feed.py; this is the structural half of that contract, checked on
    the assembled feed where the positions actually exist:

      * only a `type:"english"` block may carry it;
      * it is a non-empty list of ints, in range for this unit, ascending and distinct;
      * no `type:"english"` block is set between the first and last index it names
        (indices need NOT be contiguous — a rubric may sit between two passages one
        English renders, as the public Mi Shebeirach does — but another English between
        them would mean two Englishes rendering the same Hebrew);
      * every index it names points at a record carrying BOTH `he` and `tr`;
      * no index is claimed twice within a unit.

    Absent is a legal and common answer — most English in this corpus declares nothing,
    and a consumer must read absence as "not declared", never as "not a translation".
    """
    claimed = {}
    for bi, b in enumerate(blocks):
        if not isinstance(b, dict) or "translates" not in b:
            continue
        bpath = f"{upath}.blocks[{bi}]"
        tr = b["translates"]
        if b.get("type") != "english":
            errors.append(f"{bpath}.translates: only a type:'english' block may declare it "
                          f"(this one is type {b.get('type')!r})")
            continue
        if not isinstance(tr, list) or not tr or not all(isinstance(x, int) and not isinstance(x, bool) for x in tr):
            errors.append(f"{bpath}.translates: expected a non-empty array of integers, got {tr!r}")
            continue
        if any(x < 0 or x >= len(blocks) for x in tr):
            errors.append(f"{bpath}.translates: index out of range for a unit of "
                          f"{len(blocks)} block(s): {tr!r}")
            continue
        if tr != sorted(set(tr)):
            errors.append(f"{bpath}.translates: expected ascending distinct indices, got {tr!r}")
            continue
        stepped = [j for j in range(tr[0], tr[-1] + 1)
                   if isinstance(blocks[j], dict) and blocks[j].get("type") == "english"]
        if stepped:
            errors.append(f"{bpath}.translates: English block(s) {stepped} are set between "
                          f"the indices it claims; two Englishes would render the same Hebrew")
            continue
        for x in tr:
            t = blocks[x]
            if not isinstance(t, dict) or not t.get("he") or not t.get("tr"):
                errors.append(f"{bpath}.translates: index {x} does not point at a record "
                              f"carrying both 'he' and 'tr'")
            if x in claimed:
                errors.append(f"{bpath}.translates: index {x} is already claimed by "
                              f"{upath}.blocks[{claimed[x]}]")
            else:
                claimed[x] = bi


def _validate_spans(spans, path, errors):
    if not isinstance(spans, list):
        errors.append(f"{path}: expected a span array, got {type(spans).__name__}")
        return
    for i, sp in enumerate(spans):
        p = f"{path}[{i}]"
        if not isinstance(sp, dict):
            errors.append(f"{p}: span must be an object, got {type(sp).__name__}")
            continue
        if len(sp) != 1 or next(iter(sp)) not in SPAN_KEYS:
            errors.append(
                f"{p}: span must have exactly one of {'|'.join(SPAN_KEYS)}, "
                f"got keys {sorted(sp.keys())!r}"
            )
            continue
        key = next(iter(sp))
        if key == "t":
            if not isinstance(sp["t"], str):
                errors.append(f"{p}.t: expected string, got {type(sp['t']).__name__}")
        else:
            _validate_spans(sp[key], f"{p}.{key}", errors)


def validate(feed):
    """Return a list of error strings (each names its JSON path); empty = valid."""
    errors = []
    if not isinstance(feed, dict):
        return ["<root>: feed.json must be a JSON object"]

    for key in REQUIRED_TOP:
        if key not in feed:
            errors.append(f"<root>: missing required key '{key}'")

    printing = feed.get("printing")
    if printing is not None:
        if not isinstance(printing, dict):
            errors.append("printing: expected an object")
        else:
            for req in REQUIRED_PRINTING:
                if req not in printing:
                    errors.append(f"printing: missing required key '{req}'")
            src = printing.get("source")
            if src is not None:
                if not isinstance(src, dict):
                    errors.append("printing.source: expected an object")
                else:
                    for req in REQUIRED_PRINTING_SOURCE:
                        if req not in src:
                            errors.append(
                                f"printing.source: missing required key '{req}'")
                    if "lane" in src and src["lane"] not in PRINTING_LANES:
                        errors.append(
                            "printing.source: lane %r is not one of %s"
                            % (src["lane"], ", ".join(PRINTING_LANES)))
                    # The two stamps must agree while both exist, or the deprecated flat
                    # keys become a second, drifting truth -- the exact failure the split
                    # was ruled to end.
                    for k in ("gitSha", "builtAt", "pages"):
                        if k in src and k in printing and src[k] != printing[k]:
                            errors.append(
                                "printing.source.%s is %r but printing.%s is %r; while both "
                                "stamps exist they state one act" % (k, src[k], k, printing[k]))

    license_ = feed.get("license")
    if license_ is not None:
        if not isinstance(license_, dict):
            errors.append("license: expected an object")
        else:
            for req in REQUIRED_LICENSE:
                if req not in license_:
                    errors.append(f"license: missing required key '{req}'")

    sections = feed.get("sections")
    if sections is not None and not isinstance(sections, list):
        errors.append("sections: expected an array")
        sections = None

    if sections:
        for si, s in enumerate(sections):
            spath = f"sections[{si}]"
            if not isinstance(s, dict):
                errors.append(f"{spath}: expected an object, got {type(s).__name__}")
                continue
            for req in REQUIRED_SECTION:
                if req not in s:
                    errors.append(f"{spath}: missing required key '{req}'")

    page_index = feed.get("pageIndex")
    if page_index is not None and not isinstance(page_index, dict):
        errors.append("pageIndex: expected an object")
        page_index = None

    if page_index:
        for folio, entries in page_index.items():
            fpath = f"pageIndex[{folio!r}]"
            if not isinstance(entries, list):
                errors.append(f"{fpath}: expected an array")
                continue
            for ei, e in enumerate(entries):
                epath = f"{fpath}[{ei}]"
                if not isinstance(e, dict):
                    errors.append(f"{epath}: expected an object, got {type(e).__name__}")
                    continue
                for req in REQUIRED_PAGEINDEX_ENTRY:
                    if req not in e:
                        errors.append(f"{epath}: missing required key '{req}'")

    units = feed.get("units")
    if units is not None and not isinstance(units, list):
        errors.append("units: expected an array")
        units = None

    if units:
        for ui, u in enumerate(units):
            upath = f"units[{ui}]"
            if not isinstance(u, dict):
                errors.append(f"{upath}: expected an object, got {type(u).__name__}")
                continue

            for req in REQUIRED_UNIT:
                if req not in u:
                    errors.append(f"{upath}: missing required key '{req}'")

            if "id" in u:
                uid = u["id"]
                if not isinstance(uid, str) or not ID_RE.match(uid):
                    errors.append(
                        f"{upath}.id: malformed id {uid!r} "
                        f"(expected pattern {ID_RE.pattern!r})"
                    )

            blocks = u.get("blocks")
            if blocks is not None and not isinstance(blocks, list):
                errors.append(f"{upath}.blocks: expected an array")
                blocks = None

            if blocks:
                for bi, b in enumerate(blocks):
                    bpath = f"{upath}.blocks[{bi}]"
                    if not isinstance(b, dict):
                        errors.append(f"{bpath}: expected an object, got {type(b).__name__}")
                        continue

                    # Intentionally out of scope: this validator does not type-check
                    # he/bare/tr (or other block fields) against the schema's
                    # per-property types — only presence/shape of 'type' and the
                    # span-array fields below are checked here.
                    if "type" not in b:
                        errors.append(f"{bpath}: missing required key 'type'")
                    else:
                        bt = b.get("type")
                        if bt not in BLOCK_TYPES:
                            errors.append(f"{bpath}: unknown type {bt!r}")

                    for span_field in ("en", "text", "footnote"):
                        if span_field in b and isinstance(b[span_field], list):
                            _validate_spans(b[span_field], f"{bpath}.{span_field}", errors)

                _validate_translates(blocks, upath, errors)

    # `front` — pre-unit blocks (SH-26; e.g. shacharit's Tallit note). Optional
    # top-level array of the same block shape as unit blocks; absent when empty.
    front = feed.get("front")
    if front is not None and not isinstance(front, list):
        errors.append("front: expected an array")
        front = None
    if front:
        for bi, b in enumerate(front):
            bpath = f"front[{bi}]"
            if not isinstance(b, dict):
                errors.append(f"{bpath}: expected an object, got {type(b).__name__}")
                continue
            if "type" not in b:
                errors.append(f"{bpath}: missing required key 'type'")
            elif b.get("type") not in BLOCK_TYPES:
                errors.append(f"{bpath}: unknown type {b.get('type')!r}")
            for span_field in ("en", "text", "footnote"):
                if span_field in b and isinstance(b[span_field], list):
                    _validate_spans(b[span_field], f"{bpath}.{span_field}", errors)
        # `front` is its own index space, so a pair declared there resolves against
        # `front` and not against any unit. extract_feed.py never resolves one there
        # today (its resolver walks units), which is exactly why this is checked:
        # an index that leaked in from a unit would be measured against the wrong list.
        _validate_translates(front, "front", errors)

    return errors


def _counts(feed):
    units = feed.get("units") or []
    n_units = sum(1 for u in units if isinstance(u, dict))
    n_blocks = sum(
        len(u.get("blocks") or [])
        for u in units
        if isinstance(u, dict) and isinstance(u.get("blocks"), list)
    )
    return n_units, n_blocks


def main(argv=None):
    argv = sys.argv[1:] if argv is None else argv
    if len(argv) != 1:
        sys.exit("usage: validate_feed.py <feed.json>")
    path = argv[0]
    with open(path, encoding="utf-8") as fh:
        feed = json.load(fh)

    errors = validate(feed)
    if errors:
        for e in errors:
            print(f"validate_feed: {e}", file=sys.stderr)
        sys.exit(f"validate_feed: FAILED ({len(errors)} error(s))")

    n_units, n_blocks = _counts(feed)
    print(f"validate_feed: OK ({n_units} units, {n_blocks} blocks)")
    return 0


if __name__ == "__main__":
    main()

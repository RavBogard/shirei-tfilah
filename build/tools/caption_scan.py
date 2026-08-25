#!/usr/bin/env python3
"""caption_scan.py — reconcile liturgy-map/CAPTIONS.md against every wired _captions dict.

WHY THIS EXISTS. The house rule is "CAPTIONS.md first, then the manifest dict, and
nowhere else" — the markdown file is the source of truth and each edition manifest's
`_captions` dict is derived from it. Nothing enforced that. The failure mode is not
a broken build: it is a caption that says something the book no longer does, which
prints in the margin of a real service and which no compile can notice.

Three concrete ways it has gone wrong:

  * R-0803-08 (2026-08-03) neutralized three machzor captions. Doing it correctly
    required REMOVING one from the machzor's "inherited verbatim from the Shacharit
    volume" list, because the two volumes now legitimately diverge. That list is
    PROSE with a self-declared count — nothing checked either, and it went stale the
    moment the wave landed. Only a human reader would have caught it.
  * A Shacharit caption row named `Sh'ma (Procession Call)` while both dicts keyed
    it `Sh'ma · Procession Call`. The file had confessed the slip in its own prose
    for weeks. Being recorded is not the same as being caught.
  * The inherited-list byte-identity check below is the only thing standing between
    an innocent edit to a Shacharit caption row and a SILENT machzor desync.

WHAT IT CHECKS, per volume in build/volumes.json:
  (a) undocumented  — a dict key with no CAPTIONS.md row and not covered by an
                      "inherited verbatim" list
  (b) orphaned      — a CAPTIONS.md row in that volume's section with no dict key
  (c) divergent     — a documented row whose text differs from the wired value
  (d) inherited     — a name listed as inherited-verbatim whose machzor dict value
                      is NOT byte-identical to the Shacharit value, plus each
                      list's self-declared count against the names it lists
  (e) nested-row    — a TABLE ROW physically nested inside an "Inherited verbatim"
                      span. Such a row used to be consumed and silently dropped
                      (see parse_captions_md); it is now reported with its locus.

KEY COMPARISON IS APOSTROPHE-SENSITIVE. Unlike `startprayer` title resolution,
caption dict keys distinguish U+2019 from U+0027 — `The Sh'ma` and `The Sh’ma` are
two different keys, deliberately (CAPTIONS.md documents the discipline). Folding
them here would hide real misses.

TEXT comparison ignores only what markdown adds and the dict cannot carry: the
wrapping `*...*` emphasis, the `*(inherited)*`-style role markers in a row's name,
and trailing editorial annotations in parentheses. It does NOT fold quote or
apostrophe characters in the caption TEXT — a curly-vs-straight difference in what
prints is a real difference.

Exit 0 clean or fully allowlisted, 1 on a finding, 2 if the inputs can't be read.

  python3 tools/caption_scan.py                       # all volumes
  python3 tools/caption_scan.py --slug shirei-tshuvah # one volume
  python3 tools/caption_scan.py --list                # dump what was parsed
"""
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
BUILD = os.path.dirname(HERE)
REPO = os.path.dirname(BUILD)
CAPTIONS_MD = os.path.join(REPO, "liturgy-map", "CAPTIONS.md")
VOLUMES = os.path.join(BUILD, "volumes.json")
ALLOWLIST = os.path.join(BUILD, "tests", "caption-allowlist.json")

# Which CAPTIONS.md top-level heading owns which volume. The evening book's
# captions live in the file's opening sections, which carry no volume heading of
# their own -- everything before the first "# Shirei ..." banner is evening.
VOLUME_HEADINGS = {
    "shabbat-shacharit": "Shirei Shabbat · Shacharit",
    "shirei-tshuvah": "Shirei Tshuvah · Rosh Hashanah",
}

_ROW = re.compile(r"^\|\s*(?P<name>[^|]+?)\s*\|\s*(?P<text>.+?)\s*\|\s*$")
# A role marker after the unit name: *(inherited from ...)*, *(shared-include)*,
# *(Ma'ariv · Concluding)*, **«revised»** ... all annotation, not part of the key.
_ROLE = re.compile(r"\s*(\*+\(.*?\)\*+|\*+«.*?»\*+|\(.*?\))\s*$")


class CaptionScanError(RuntimeError):
    pass


def _read(path):
    try:
        with open(path, encoding="utf-8") as fh:
            return fh.read()
    except OSError as exc:
        raise CaptionScanError(f"cannot read {path}: {exc}")


# A text cell that is ONLY a role marker -- `*(inherited)*` -- is a reference row:
# it says "this caption is recorded elsewhere", not "this is the caption".
_REFERENCE_ONLY = re.compile(r"^\*+\([^)]*\)\*+$")


def strip_emphasis(text):
    """Drop the markdown emphasis the dict cannot carry, and the annotations.

    Real shapes in this file, each of which produced a false positive on the first
    run of this scanner:
      `*(reuse evening)* *Text*`  -- a LEADING role marker inside the text cell
      `*A ladder ... spelling* amen.`  -- emphasis over part of the cell, not all
      `*Text* (NOT gold -- ...)`   -- a trailing editorial annotation
    """
    t = text.strip()
    # leading role marker inside the text cell: *(reuse evening)*, *(inherited)*
    t = re.sub(r"^\*+\([^)]*\)\*+\s*", "", t).strip()
    # trailing editorial annotation the dict never holds
    t = re.sub(r"\s*\((?:NOT gold|gold)\b[^)]*\)\s*$", "", t).strip()
    # emphasis can wrap the whole cell or only part of it; no caption in this file
    # legitimately contains an asterisk, so dropping them all is safe and exact.
    return t.replace("*", "").strip()


def _is_name_run(line):
    """Is this line a `A · B · C` unit-name run rather than explanatory prose?

    Structural, not positional. A blank-line rule was tried first and was wrong:
    the first inherited list is TWO labelled runs separated by a blank line
    ("*Morning front...:*" then "*P'sukei D'Zimra:*"), and stopping at the blank
    silently dropped 18 of its 28 names -- while a `**bold**` test alone would let
    any future unbolded prose paragraph containing a "·" be read as unit names.

    A real run is nothing but short separator-joined names: no sentence
    punctuation, no parentheses, nothing long enough to be a clause.
    """
    body = re.sub(r"^\*[^*]*:\*\s*", "", line.strip())  # drop "*P'sukei D'Zimra:*"
    body = body.replace("*", "").strip().rstrip(".")
    # A run WRAPS across physical lines and each wrapped line ends on the separator,
    # so a trailing (or leading) "·" is normal and must not disqualify the line.
    body = body.strip("·").strip()
    if "·" not in body:
        return False
    for frag in body.split("·"):
        f = frag.strip()
        if not f or len(f) > 40:
            return False
        if re.search(r"[.;,()\[\]:]", f):
            return False
    return True


def resolve_names(runs, keys):
    """Split `A · B · C` runs into names, re-joining names that contain a dot.

    `Sh'ma · Procession Call` is ONE unit whose own name contains the separator, so
    a naive split invents two units that do not exist. Fragments are re-joined
    greedily whenever the joined form is a real dict key and the fragment is not.
    """
    names = []
    for run in runs:
        frags = [f.strip().rstrip(".").strip() for f in run.split("·")]
        frags = [f for f in frags if f]
        i = 0
        while i < len(frags):
            f = frags[i]
            if f not in keys and i + 1 < len(frags):
                joined = f + " · " + frags[i + 1]
                if joined in keys:
                    names.append(joined)
                    i += 2
                    continue
            names.append(f)
            i += 1
    return names


def parse_captions_md(text):
    """{volume_slug: {name: caption_text}} plus the inherited-verbatim lists.

    Returns (rows, reference_only, inherited, declared, nested) where `inherited` is a list of
    (declared_count, [names]) for each "Inherited verbatim" block found in the
    machzor section, and `declared` is {slug: {names}} for rows that declare their OWN
    inheritance in the row -- either a `*(inherited from ...)*` marker beside the unit
    name or a text cell that is nothing but `*(inherited)*`.

    `declared` exists because the two mechanisms were not equally enforced, and the gap
    was found by an order driving straight through it (HANDOFF-MACHZOR-LEXICON, edit 8,
    2026-08-03). A name inside an "Inherited verbatim" LIST was checked for byte-identity
    across the two dicts; a row saying `| Yigdal *(inherited from the Shacharit volume)* |`
    was not, because _ROLE stripped that marker off and threw it away. So changing the
    machzor's Yigdal caption alone passed the gate green while leaving CAPTIONS.md
    asserting inheritance about a row that no longer inherited -- and the two volumes
    printing different captions for the same unit. Both mechanisms are the same claim and
    are now enforced the same way.

    `nested` is [(lineno, slug, name)] for TABLE ROWS found inside an "Inherited
    verbatim" span. R-0803-497(2), 2026-08-20: the in_inherited branch below consumes
    every line it sees and `continue`s it, so such a row was never offered to _ROW --
    a SILENT DROP in the one gate whose entire stated purpose is catching silent
    caption desync. The cost was measured, not theorized: the machzor-only table sat
    one heading short of its own section, its `Psalm 121` row invisible, and the
    reconcile ran GREEN over a dict carrying a superseded caption. Re-wiring the dict
    alone would have left that finding byte-identical (the four-state proof in
    HANDOFF-CODE-MISHKAN-FIXTURES-RETURN-2026-08-20.md, §1.3). A row here is now an
    error with a locus. Table HEADER and separator rows are excluded by the same test
    the main loop uses -- they are punctuation, not claims.
    """
    rows = {"shabbat-maariv": {}, "shabbat-shacharit": {}, "shirei-tshuvah": {}}
    reference_only = {"shabbat-maariv": set(), "shabbat-shacharit": set(),
                      "shirei-tshuvah": set()}
    declared = {"shabbat-maariv": set(), "shabbat-shacharit": set(),
                "shirei-tshuvah": set()}
    inherited = []
    nested = []
    cur = "shabbat-maariv"
    in_inherited = False
    pending = None  # [declared_count, [raw runs]] being accumulated

    for lineno, line in enumerate(text.splitlines(), 1):
        if line.startswith("# "):
            head = line[2:].strip()
            cur = "shabbat-maariv"
            for slug, needle in VOLUME_HEADINGS.items():
                if needle in head:
                    cur = slug
            in_inherited = False

        if line.startswith("#"):
            # any heading closes an inherited block
            if in_inherited and pending is not None:
                inherited.append(pending)
                pending = None
            in_inherited = "Inherited verbatim" in line
            if in_inherited:
                pending = [None, []]
            continue

        if in_inherited:
            m = re.search(r"These\s+(\d+)\s+machzor captions", line)
            if m and pending is not None:
                pending[0] = int(m.group(1))
            stripped = line.strip()
            if pending is not None and _is_name_run(stripped):
                body = re.sub(r"^\*[^*]*:\*\s*", "", stripped)  # "*P'sukei D'Zimra:*"
                pending[1].append(body.replace("*", "").strip())
                continue
            # R-0803-497(2): a table row nested here is an ERROR, not a silence.
            nm = _ROW.match(line)
            if nm:
                caught = nm.group("name").strip()
                caught = _ROLE.sub("", caught).strip()
                if caught and caught not in ("Unit", "---") \
                        and not set(caught) <= set("-: "):
                    nested.append((lineno, cur, caught))
            continue

        m = _ROW.match(line)
        if not m:
            continue
        name = m.group("name").strip()
        text_cell = m.group("text")
        if name in ("Unit", "---") or set(name) <= set("-: "):
            continue
        if "|" in text_cell and text_cell.count("|") > 0:
            text_cell = text_cell.split("|")[0]
        role = _ROLE.search(name)                # captured BEFORE it is discarded
        name = _ROLE.sub("", name).strip()
        if not name:
            continue
        if role and re.search(r"inherit", role.group(0), re.I):
            declared[cur].add(name)
        if _REFERENCE_ONLY.match(text_cell.strip()):
            # `| Ein Kamocha | *(inherited)* |` — documented BY REFERENCE. The name
            # is covered; there is no text here to compare against the dict.
            reference_only[cur].add(name)
            if re.search(r"inherit", text_cell, re.I):
                declared[cur].add(name)
            continue
        rows[cur][name] = strip_emphasis(text_cell)

    if in_inherited and pending is not None:
        inherited.append(pending)
    return rows, reference_only, inherited, declared, nested


def parse_dict(manifest_text):
    """The manifest's `captions:` dict as {key: value}, apostrophes preserved."""
    i = manifest_text.find("#let _captions")
    if i < 0:
        raise CaptionScanError("no `#let _captions` in the manifest")
    depth = 0
    start = None
    for j in range(i, len(manifest_text)):
        c = manifest_text[j]
        if c == "(":
            depth += 1
            if depth == 1:
                start = j + 1
        elif c == ")":
            depth -= 1
            if depth == 0:
                body = manifest_text[start:j]
                break
    else:
        raise CaptionScanError("unbalanced parens in _captions")

    out = {}
    # "key": "value with \" escapes",   -- one entry per match, comments skipped
    for m in re.finditer(r'"((?:[^"\\]|\\.)*)"\s*:\s*"((?:[^"\\]|\\.)*)"', body):
        key = m.group(1).replace('\\"', '"')
        val = m.group(2).replace('\\"', '"')
        out[key] = val
    return out


def load_allowlist():
    if not os.path.exists(ALLOWLIST):
        return {}
    data = json.loads(_read(ALLOWLIST))
    return {k: v for k, v in data.items() if not k.startswith("_")}


def scan(only_slug=None, dump=False):
    vols = json.loads(_read(VOLUMES))
    rows, reference_only, inherited_raw, declared, nested = \
        parse_captions_md(_read(CAPTIONS_MD))
    allow = load_allowlist()

    dicts = {}
    for v in vols:
        slug = v["slug"]
        manifest = os.path.join(BUILD, "typst", "editions", f"{slug}.typ")
        if not os.path.exists(manifest):
            # AR-1: a volume may name its manifest differently from its slug.
            cands = [p for p in os.listdir(os.path.join(BUILD, "typst", "editions"))
                     if p.endswith(".typ")]
            raise CaptionScanError(
                f"no manifest for {slug} (looked for {manifest}; have {cands})")
        dicts[slug] = parse_dict(_read(manifest))

    # Unit names can themselves contain the "·" separator, so the inherited runs are
    # only resolvable once the dict keys are known.
    known = set(dicts.get("shabbat-shacharit", {})) | set(dicts.get("shirei-tshuvah", {}))
    inherited = [(count, resolve_names(runs, known)) for count, runs in inherited_raw]

    if dump:
        for slug in dicts:
            print(f"-- {slug}: {len(dicts[slug])} dict keys, "
                  f"{len(rows.get(slug, {}))} documented rows")
        for n, (count, names) in enumerate(inherited, 1):
            print(f"-- inherited list {n}: declares {count}, lists {len(names)}")
        print(f"-- rows nested inside an inherited span: {len(nested)}"
              + ("".join(f"\n   CAPTIONS.md:{ln} [{sl}] {nm}" for ln, sl, nm in nested)))
        return 0

    findings = []
    allowlisted = 0

    # (e) R-0803-497(2). Reported FIRST, because a nested row means the file's own
    # structure hid a claim from every check below it -- the finding you are not
    # seeing is the one that matters. Deliberately NOT allowlistable: this is a
    # malformed source file, not a documented divergence between two true things.
    for lineno, slug, name in nested:
        if only_slug and slug != only_slug:
            continue
        findings.append((slug, "nested-row",
                         f'table row "{name}" is nested INSIDE an "Inherited '
                         f'verbatim" span (CAPTIONS.md:{lineno}) — the parser cannot '
                         f"reach it, so this row's caption is checked by nothing.\n"
                         f"        Give the row's table its own heading, so the "
                         f"inherited span closes before it."))

    for v in vols:
        slug = v["slug"]
        if only_slug and slug != only_slug:
            continue
        d = dicts[slug]
        doc = rows.get(slug, {})
        covered = set(doc) | reference_only.get(slug, set())
        if slug == "shirei-tshuvah":
            for _count, names in inherited:
                covered |= set(names)

        for key in sorted(d):
            if key in covered:
                continue
            if allow.get(f"{slug}:undocumented:{key}"):
                allowlisted += 1
                continue
            findings.append((slug, "undocumented",
                             f'dict key "{key}" has no CAPTIONS.md row'))

        for name in sorted(set(doc) | reference_only.get(slug, set())):
            if name in d:
                continue
            if allow.get(f"{slug}:orphaned:{name}"):
                allowlisted += 1
                continue
            findings.append((slug, "orphaned",
                             f'CAPTIONS.md row "{name}" has no dict key'))

        for name in sorted(doc):
            if name not in d:
                continue
            if doc[name] == d[name]:
                continue
            if allow.get(f"{slug}:divergent:{name}"):
                allowlisted += 1
                continue
            findings.append((slug, "divergent",
                             f'"{name}" differs\n        CAPTIONS.md: {doc[name]}\n'
                             f'        dict       : {d[name]}'))

    # (d) the inherited lists: self-count, and byte-identity across the two dicts
    if not only_slug or only_slug == "shirei-tshuvah":
        mz = dicts.get("shirei-tshuvah", {})
        sh = dicts.get("shabbat-shacharit", {})
        for n, (count, names) in enumerate(inherited, 1):
            if count is not None and count != len(names):
                findings.append(("shirei-tshuvah", "inherited-count",
                                 f"list {n} declares {count} captions but lists "
                                 f"{len(names)}"))
            for nm in names:
                if nm not in mz or nm not in sh:
                    where = "machzor" if nm not in mz else "Shacharit"
                    findings.append(("shirei-tshuvah", "inherited-missing",
                                     f'"{nm}" is listed as inherited but has no '
                                     f"{where} dict entry"))
                elif mz[nm] != sh[nm]:
                    if allow.get(f"inherited-divergent:{nm}"):
                        allowlisted += 1
                        continue
                    findings.append(("shirei-tshuvah", "inherited-divergent",
                                     f'"{nm}" is listed as inherited verbatim but '
                                     f"the two dicts DIVERGE\n        machzor  : "
                                     f"{mz[nm]}\n        Shacharit: {sh[nm]}"))

        # (d2) rows that declare their OWN inheritance -- `*(inherited from the
        # Shacharit volume)*` beside the name, or a `*(inherited)*` text cell. Same
        # claim as a name in a list above, so the same byte-identity requirement and
        # the same allowlist key. Until 2026-08-03 only the lists were enforced, and
        # an order changing the machzor's Yigdal caption alone went green.
        listed = {nm for _c, names in inherited for nm in names}
        unpaired = []
        for nm in sorted(declared.get("shirei-tshuvah", ())):
            if nm in listed:
                continue                                  # already checked above
            if nm not in mz or nm not in sh:
                # Not a defect on its face: several are registry-only units that carry
                # no caption in either dict. Counted and reported rather than skipped,
                # so the gate never claims coverage it does not have.
                unpaired.append(nm)
                continue
            if mz[nm] != sh[nm]:
                if allow.get(f"inherited-divergent:{nm}"):
                    allowlisted += 1
                    continue
                findings.append(("shirei-tshuvah", "inherited-divergent",
                                 f'"{nm}" declares itself inherited from the Shacharit '
                                 f"volume, but the two dicts DIVERGE\n        machzor  : "
                                 f"{mz[nm]}\n        Shacharit: {sh[nm]}\n"
                                 f"        Either move BOTH volumes, or stop calling it "
                                 f"inherited in CAPTIONS.md (the R-0803-08 pattern: make "
                                 f"the row machzor-owned, with the reason written down)."))
        if unpaired:
            print(f"   NOTE caption/inherited — {len(unpaired)} row(s) declare "
                  f"inheritance but have no caption in both dicts, so byte-identity "
                  f"could not be checked: {', '.join(unpaired)}")

    scope = only_slug or "all volumes"
    if not findings:
        extra = f", {allowlisted} allowlisted" if allowlisted else ""
        print(f"   OK   caption/reconcile — CAPTIONS.md and every wired dict agree "
              f"({scope}{extra})")
        return 0

    print(f"   FAIL caption/reconcile — {len(findings)} finding(s) ({scope}):")
    for slug, kind, msg in findings:
        print(f"        [{slug}] {kind}: {msg}")
    print("        CAPTIONS.md is the source of truth: fix it FIRST, then re-wire "
          "the dict.")
    print(f"        A deliberate, documented exception goes in {ALLOWLIST}.")
    return 1


if __name__ == "__main__":
    args = sys.argv[1:]
    slug = None
    if "--slug" in args:
        slug = args[args.index("--slug") + 1]
    try:
        sys.exit(scan(only_slug=slug, dump="--list" in args))
    except CaptionScanError as exc:
        print(f"   FAIL caption/reconcile — {exc}")
        sys.exit(2)

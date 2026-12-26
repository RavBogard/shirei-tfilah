#!/usr/bin/env python3
"""Feed gate CHECKS 2-8 -- manifest bijection, ids, layers, pagination, verse pairing,
Hebrew coverage, licensing. Part of check.sh's `feed` section, run once per volume that
has a golden fixture, after CHECK 1 has extracted the feed:

    python3 tools/gate/feed_checks.py <feed.json> <manifest.typ> <layer-policy.json>
        <golden.json> <pageAllowance> <folioAllowlist> <licence-fingerprint> <miId>

cwd = build/ (CHECK 2 reads tests/check2-exemptions.json relative to it). Empty strings
are passed for an absent allowance, allowlist or miId. Prints the `OK`/`FAIL n/<check>`
lines exactly as the inline heredoc did and exits 1 if any check failed; check.sh then
sets `fail`. Moved out of check.sh unchanged by AUDIT W11 (2026-11-17): every other
document that cites "check.sh CHECK 2" / "CHECK 7's he_cp" / "feed check 8" means the
code below. CHECKS 1, 9 and 10 are still inline in check.sh.
"""
import json, re, sys
feed_p, manifest_p, policy_p, golden_p, allowance_s, allowlist_s, fingerprint, mi_id = sys.argv[1:9]
feed   = json.load(open(feed_p, encoding="utf-8"))
policy = json.load(open(policy_p, encoding="utf-8"))
golden = json.load(open(golden_p, encoding="utf-8"))
manifest_src = open(manifest_p, encoding="utf-8").read()
units    = feed.get("units") or []
sections = feed.get("sections") or []
rc = 0
def ok(n, msg):   print(f"   OK   {n} — {msg}")
def bad(n, msg):
    global rc; rc = 1; print(f"   FAIL {n} — {msg}")

# ---- parse the manifest unit registry (ordered) + opener-count ----
# R-0803-402 wave, measured 2026-08-16: this parse used to run on the RAW manifest
# source, and a manifest is a commented document. Every quoted string inside a `//`
# comment was read as a unit name -- so the machzor's registry parsed as 132 units
# where the book prints 130: `"Kaddish Shalem"` out of the R-0803-204 note in the
# Concluding section ("Kaddish Shalem" removed -- moved to The Amidah) and
# `"Blessing After the Torah"` out of the R-0803-247 note in The Torah Service. Both
# phantoms then shifted every downstream position, which is why check 2's per-section
# id-prefix arm reported 'Awakening' holding shofar ids. Comments come out first;
# quote state is tracked so a `//` inside a string (a URL in a caption) survives.
def strip_comments(src):
    out = []
    for line in src.split("\n"):
        q, i, cut = False, 0, None
        while i < len(line):
            c = line[i]
            if c == '"' and (i == 0 or line[i-1] != "\\"): q = not q
            elif not q and c == "/" and i + 1 < len(line) and line[i+1] == "/":
                cut = i; break
            i += 1
        out.append(line if cut is None else line[:cut])
    return "\n".join(out)

manifest_src = strip_comments(manifest_src)
mblock = re.search(r'#let _units=\((.*?)\n\)\n', manifest_src, re.S)
m_sections = []   # [(section_name, [unit,...]), ...]
if mblock:
    for sm in re.finditer(r'\(name:"([^"]*)",\s*units:\((.*?)\)\)', mblock.group(1), re.S):
        m_sections.append((sm.group(1), re.findall(r'"([^"]*)"', sm.group(2))))
m_flat  = [u for _, us in m_sections for u in us]
oc_m    = re.search(r'opener-count:\s*(\d+)', manifest_src)
opener_count = int(oc_m.group(1)) if oc_m else 4
# section index per unit position (which manifest section each unit belongs to)
sec_of, i = [], 0
for si, (_, us) in enumerate(m_sections):
    for _ in us: sec_of.append(si)

# ---- the optional `services` layer (VOLUME-ARCH-1b), and section -> service ----
# R-0803-382(2): several of check 2's invariants are per-SERVICE, not per-volume, so the
# check needs the same section->service map book.typ derives. Same algorithm as
# book.typ's service-map (R-0803-402): POSITIONAL, forward cursor, so the k-th section of
# a repeated display name pairs with the k-th service that claims it -- a name lookup
# cannot, which is the whole reason the "Ma'ariv · " prefixes existed. A section no
# service claims maps to None; no services layer at all maps every section to None, which
# collapses every per-service test below to the per-volume test it is today.
m_services = []
sblock = re.search(r'#let _services=\((.*?)\n\)\n', manifest_src, re.S)
if sblock:
    for sm in re.finditer(r'\(name:"([^"]*)"[^)]*?sections:\((.*?)\)\)', sblock.group(1), re.S):
        m_services.append((sm.group(1), re.findall(r'"([^"]*)"', sm.group(2))))
svc_of_sec = [None] * len(m_sections)
svc_errs = []
if m_services:
    _names = [n.replace("’", "'") for n, _ in m_sections]
    cur = 0
    for si, (sname, secs) in enumerate(m_services):
        for want in secs:
            w = want.replace("’", "'")
            found = next((k for k in range(cur, len(_names))
                          if _names[k] == w and svc_of_sec[k] is None), None)
            if found is None:
                found = next((k for k in range(len(_names))
                              if _names[k] == w and svc_of_sec[k] is None), None)
            if found is None:
                svc_errs.append(f"service {sname!r} lists section {want!r}, absent from the registry")
                continue
            svc_of_sec[found] = si
            cur = found + 1

def slug(s):
    s = s.lower().replace("'", "").replace("’", "")
    return re.sub(r"[ ·&—–-]+", "-", s).strip("-")

# ================= CHECK 2: manifest bijection =================
n = "2/bijection"
if not m_flat:
    bad(n, f"could not parse unit registry from {manifest_p}")
else:
    feed_names = [u.get("name") for u in units]
    errs = []
    errs.extend(svc_errs)
    if len(units) != len(m_flat):
        errs.append(f"feed has {len(units)} units, manifest declares {len(m_flat)}")
    # R-0803-382(1): openers-have-sections, ONE direction. The old assertion was
    # equality, and equality holds only where every registry section is also a movement
    # opener. Both multi-section volumes deliberately break that: the evening declares 5
    # sections behind 4 openers (the back matter is rail-only by design) and the machzor
    # opens all 15 of its sections while declaring opener-count 6. So the direction that
    # is actually an invariant is that no declared opener is missing its section mark --
    # a volume may open MORE sections than the opener grid lists, never fewer -- plus
    # every mark naming a section the registry contains, which is the "have sections"
    # half made literal.
    if len(sections) < opener_count:
        errs.append(f"feed section-mark count {len(sections)} < opener-count {opener_count} "
                    f"— an opener declared with no section mark")
    _bad_idx = [s.get("idx") for s in sections
                if not isinstance(s.get("idx"), int) or not (0 <= s["idx"] < len(m_sections))]
    if _bad_idx:
        errs.append(f"section mark(s) naming no registry section: idx {_bad_idx}")
    if feed_names != m_flat:
        for idx, (fn, mn) in enumerate(zip(feed_names, m_flat)):
            if fn != mn:
                errs.append(f"unit #{idx}: feed {fn!r} != manifest {mn!r}"); break
        else:
            errs.append("feed/manifest unit lists differ in length past the common prefix")
    # also assert each unit-slug == slug(name) (AR-3 slug consistency)
    # R-0803-383: ALIAS-AWARE, not exemption-listed. A display title may legitimately
    # differ from the stable id it resolves to -- that is exactly what the manifest's
    # ALIASES exists for, and each row was ruled when it landed -- so a mismatch PASSES
    # where ALIASES records the pairing (some alias key slugs to this unit's id-slug and
    # names this unit). A mismatch NOT recorded there is a real finding and returns with
    # the pair. The manifest is the single source; there is no list kept here.
    #
    # R-0803-407 (P1, 2026-08-17): two classes are EXEMPT by that order, named one by one
    # in tests/check2-exemptions.json with the ruling that retires each. An exemption is
    # not silence — the finding still prints, prefixed EXEMPT, and the OK line says how
    # many are outstanding, so a class parked for a ruling cannot quietly become the
    # permanent state. Both remedies (a stem rule; an id rename) are Daniel's.
    _ex = {}
    try:
        with open("tests/check2-exemptions.json", encoding="utf-8") as _fh:
            _ex = json.load(_fh)
    except FileNotFoundError:
        pass
    _ex_ids = set((_ex.get("unrecorded_alias") or {}).get("ids") or [])
    _ex_pref = set((_ex.get("prefix_collision") or {}).get("sections") or [])
    _slug = feed.get("volume") or ""
    exempted = []
    _aliases = {}
    _ablock = re.search(r'#let _aliases=\((.*?)\n\)\n', manifest_src, re.S)
    if _ablock:
        for am in re.finditer(r'"([^"]*)":\s*"([^"]*)"', _ablock.group(1)):
            _aliases[am.group(1)] = am.group(2)
    # R-0803-444(7), THE COMPARE-THE-STEM RULE. The id stem may match the display name's
    # STEM -- everything before the first "·" -- which is the rule unit-lookup has always
    # resolved by (book.typ: `en.split("·").at(0)`, trimmed, lowercased, curly apostrophe
    # normalized). A name of the shape "Hayom Harat Olam · Malchuyot" carries the refrain's
    # own slug in its id ON PURPOSE (R-0803-134 appended the shofar section to make three
    # display names distinct), so slugging the WHOLE name manufactured three findings out of
    # one convention the resolver already honours.
    #
    # EITHER FORM PASSES, and that is deliberate. Read as a REPLACEMENT -- stem only -- the
    # rule clears the three HHO ids and immediately breaks four units that were fine:
    # torah.torah-reading-day-1@rh1 and its three siblings put the WHOLE name in the id
    # ("Torah Reading · Day 1" -> torah-reading-day-1), which is the other legitimate
    # convention. Measured, not predicted: with the strict form in place check 2 failed on
    # exactly those four. Since R-444(7)'s stated effect is to CLEAR a class, not to move
    # the failure to a different class, the check accepts the stem or the full name and
    # still catches a stem that matches neither -- proven both directions when this landed
    # (a one-letter perturbation of an HHO id stem failed the check by name).
    def _stem(nm):
        return nm.split("·")[0].strip()
    for u in units:
        uid = u.get("id") or ""
        m = re.match(r'^[^.]+\.(.+)@', uid)
        _ok = {slug(u["name"]), slug(_stem(u["name"]))} if u.get("name") else set()
        if m and u.get("name") and m.group(1) not in _ok:
            recorded = [k for k, v in _aliases.items()
                        if v == u["name"] and m.group(1) in (slug(k), slug(_stem(k)))]
            if not recorded:
                msg = (f"{uid}: unit-slug {m.group(1)!r} is neither slug(name) "
                       f"{slug(u['name'])!r} nor slug(name stem) "
                       f"{slug(_stem(u['name']))!r}, and no ALIASES row records the pair")
                (exempted if uid in _ex_ids else errs).append(msg)
    # per-section id-prefix consistency: units in the same manifest section share one
    # prefix; prefixes are distinct across sections OF THE SAME SERVICE.
    #
    # R-0803-382(2): distinctness is a per-SERVICE invariant. Five services in one volume
    # legitimately reuse a stem -- `concluding` belongs to the machzor's Ma'ariv AND its
    # morning -- and the @occasion-service suffix is what keeps the full ids unique (AR-3
    # / VOLUME-ARCH-1). Reading it per-volume made a correct multi-service manifest
    # unparseable in principle.
    #
    # Section membership now comes from each unit's OWN resolved section index, which the
    # feed carries because book.typ put it there -- not from zipping the feed against the
    # manifest by position. The positional map was only ever as good as the two lists
    # being the same length, and on 2026-08-16 they were not (see strip_comments above).
    seen, _mixed = {}, {}
    for u in units:
        pref = (u.get("id") or "").split(".")[0]
        si = u.get("section")
        if not isinstance(si, int) or not (0 <= si < len(m_sections)): continue
        if si in seen and seen[si] != pref:
            # one line per section, naming the first offending id: a nine-unit section
            # otherwise repeats the same sentence eight times and buries the rest
            _mixed.setdefault(si, (seen[si], pref, u.get("id")))
        seen.setdefault(si, pref)
    for si, (a, b, uid) in sorted(_mixed.items()):
        msg = (f"section #{si} ({m_sections[si][0]!r}) has mixed id-prefixes "
               f"{a!r} / {b!r} (first divergence: {uid})")
        (exempted if (f"{_slug}:{a}" in _ex_pref or f"{_slug}:{b}" in _ex_pref)
         else errs).append(msg)
    _bysvc = {}
    for si, pref in seen.items():
        _bysvc.setdefault((svc_of_sec[si] if si < len(svc_of_sec) else None, pref), []).append(si)
    for (svci, pref), sis in sorted(_bysvc.items(), key=lambda kv: (str(kv[0][0]), kv[0][1])):
        if len(sis) > 1:
            _where = "the volume" if svci is None else f"service #{svci} ({m_services[svci][0]!r})"
            msg = (f"id-prefix {pref!r} not distinct within {_where}: sections "
                   + ", ".join(f"#{i} ({m_sections[i][0]!r})" for i in sis))
            (exempted if f"{_slug}:{pref}" in _ex_pref else errs).append(msg)
    for msg in exempted:
        print(f"        EXEMPT (R-0803-407, tests/check2-exemptions.json): {msg}")
    if errs: bad(n, "; ".join(errs))
    else:
        _note = (f", {len(exempted)} exempt finding(s) awaiting a ruling"
                 if exempted else "")
        ok(n, f"{len(units)} units ↔ manifest 1:1 in order, "
              f"{len(sections)} section marks{_note}")

# ================= CHECK 3: ids well-formed, unique =================
n = "3/ids"
ID_RE = re.compile(r"^[a-z0-9-]+(\.[a-z0-9-]+)?@[a-z0-9-]+$")
ids = [u.get("id") for u in units]
errs = []
for uid in ids:
    if not uid: errs.append("empty/missing id")
    elif not ID_RE.match(uid): errs.append(f"malformed id {uid!r}")
dupes = sorted({x for x in ids if x and ids.count(x) > 1})
if dupes: errs.append(f"duplicate ids: {dupes}")
if errs: bad(n, "; ".join(errs[:5]))
else:    ok(n, f"{len(ids)} ids non-empty, unique, AR-3-shaped")

# ================= CHECK 4: layer completeness =================
n = "4/layers"
default = policy.get("default", {"he": True, "en": True, "tr": True})
exc = policy.get("exceptions", {})
def has_he(b): return bool(b.get("he")) or bool(b.get("bare"))
def has_en(b): return bool(b.get("en")) or bool(b.get("text"))
def has_tr(b): return bool(b.get("tr"))
errs = []
for u in units:
    req = dict(default); req.update({k: v for k, v in exc.get(u.get("id"), {}).items() if k in ("he", "en", "tr")})
    present = {"he": any(has_he(b) for b in u["blocks"]),
              "en": any(has_en(b) for b in u["blocks"]),
              "tr": any(has_tr(b) for b in u["blocks"])}
    for layer in ("he", "en", "tr"):
        if req.get(layer) and not present[layer]:
            errs.append(f"{u.get('id')} missing required {layer}")
if errs: bad(n, "; ".join(errs))
else:    ok(n, f"all units satisfy layer policy ({len(exc)} declared exception(s))")

# ================= CHECK 5: pagination sanity =================
n = "5/pagination"
# R-0803-379: this was `int(allowance_s)` and it crashed the whole check block with a
# bare traceback -- "invalid literal for int() with base 10: ''" -- the moment a SECOND
# volume entered the feed pipeline, because only the evening had a `feed.pageAllowance`
# in volumes.json. Checks 6-10 for that volume vanished from the report with it. The
# allowance is measured per-volume data (how many physical pages carry no folio: the
# front matter plus the colophon), so there is no safe default -- but a missing value
# must FAIL loudly and let the remaining checks run, not abort them.
allowance = int(allowance_s) if allowance_s.strip() else None
allowlist = {int(x) for x in allowlist_s.split(",") if x.strip()}
errs = []
if allowance is None:
    errs.append("no feed.pageAllowance in volumes.json — measure it "
                "(pages minus the highest printed folio) and record it there")
allf = []
prev_first = 0
for u in units:
    ufs = [b.get("folio") for b in u["blocks"] if b.get("folio") is not None]
    for x in ufs:
        allf.append(x)
        if not isinstance(x, int) or x < 1:
            errs.append(f"{u.get('id')} has folio {x!r} (<1)")
    if ufs:
        if ufs[0] < prev_first:
            errs.append(f"{u.get('id')} first folio {ufs[0]} < previous {prev_first} (not monotonic)")
        prev_first = ufs[0]
if allf:
    mx = max(allf)
    total = (feed.get("printing") or {}).get("pages")
    if isinstance(total, int) and allowance is not None and mx != total - allowance:
        errs.append(f"max folio {mx} != pages({total}) - allowance({allowance}) = {total-allowance}")
    sec_folios = {s.get("folio") for s in sections if s.get("folio") is not None}
    front_folios = {b.get("folio") for b in (feed.get("front") or []) if b.get("folio") is not None}
    claimed = set(allf) | sec_folios | allowlist | front_folios
    gaps = [p for p in range(1, mx + 1) if p not in claimed]
    if gaps: errs.append(f"unclaimed folios in [1..{mx}]: {gaps}")
else:
    errs.append("no folios found on any block")
if errs: bad(n, "; ".join(errs))
else:    ok(n, f"folios≥1, monotonic, max={mx}=pages-{allowance}, no unclaimed gaps")

# ================= CHECK 6: verse pairing =================
n = "6/verse-pairing"
def count_paired(units_):
    paired_ = 0; errs_ = []
    for u in units_:
        src = {b.get("verse") for b in u["blocks"] if b["type"] in ("stanza", "trope") and b.get("verse") is not None}
        for b in u["blocks"]:
            if b["type"] == "english" and b.get("verse") is not None:
                if b["verse"] in src: paired_ += 1
                else: errs_.append(f"{u.get('id')}: english verse {b['verse']!r} has no stanza/trope match")
    return paired_, errs_
errs, paired = count_paired(units)[1], count_paired(units)[0]
gold_paired = count_paired(golden.get("units") or [])[0]
if errs:
    bad(n, "; ".join(errs))
elif paired < gold_paired:
    bad(n, f"paired {paired} (golden {gold_paired}) — verse-paired english blocks dropped below golden")
else:
    ok(n, f"paired: {paired} (golden {gold_paired}) — verse-keyed english block(s) all pair within their unit")

# ================= CHECK 7: Hebrew coverage vs golden =================
n = "7/coverage"
def he_cp(o):
    if isinstance(o, str):
        return sum(1 for ch in o if 0x0590 <= ord(ch) <= 0x05FF or 0xFB1D <= ord(ch) <= 0xFB4F)
    if isinstance(o, dict): return sum(he_cp(v) for v in o.values())
    if isinstance(o, list): return sum(he_cp(v) for v in o)
    return 0
cur, gold = he_cp(feed), he_cp(golden)
if gold == 0:
    bad(n, "golden has 0 Hebrew codepoints (fixture problem)")
else:
    delta = abs(cur - gold) / gold
    if delta > 0.005:
        bad(n, f"Hebrew codepoints {cur} vs golden {gold} = {delta*100:.3f}% (> 0.5% — a block may have dropped)")
    else:
        ok(n, f"Hebrew codepoints {cur} within {delta*100:.3f}% of golden {gold}")

# ================= CHECK 8: licensing (placeholder present, no licensed text) =================
n = "8/licensing"
MI_ID = mi_id
if not MI_ID:
    ok(n, "no Mi Shebeirach unit declared for this volume (no miId in volumes.json feed) — licensing check skipped")
    mu = None
else:
    mu = next((u for u in units if u.get("id") == MI_ID), None)
if MI_ID and mu is None:
    bad(n, f"Mi Shebeirach unit {MI_ID} absent from feed")
elif mu is not None:
    def harvest(o, acc):
        if isinstance(o, str): acc.append(o)
        elif isinstance(o, dict):
            for v in o.values(): harvest(v, acc)
        elif isinstance(o, list):
            for v in o: harvest(v, acc)
    acc = []; harvest(mu, acc); blob = " ".join(acc)
    # Apostrophe-insensitive, and ONLY the apostrophe. R-0803-64's sweep turned the
    # placeholder's "r'fuat" into "r’fuat" and this hard-coded straight glyph stopped
    # matching -- failing the LICENSING guarantee for a reason with nothing to do with
    # licensing. Folding both sides is stronger than re-typing the literal: the next
    # glyph ruling cannot blind it either. The two glyphs are spelled by codepoint so
    # that neither this file nor an editor's smart quotes can garble them.
    fold = lambda s: s.replace(chr(0x2019), chr(0x27))
    if fold(fingerprint) in fold(blob):
        ok(n, "Mi Shebeirach present as the public placeholder (classical-formula phrase found)")
    else:
        bad(n, f"placeholder fingerprint {fingerprint!r} NOT found in Mi Shebeirach unit — licensed/altered text?")

sys.exit(rc)

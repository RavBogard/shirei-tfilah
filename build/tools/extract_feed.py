#!/usr/bin/env python3
"""Extract feed.json from an instrumented Shirei Shabbat volume via `typst query <ss-feed>`.
Stdlib only (zero-network invariant). Fails loudly on any unmapped Typst func."""
import argparse, json, re, subprocess, sys, unicodedata

# --- func-tree -> span array (per docs/superpowers/spikes/2026-07-10-typst-query-serialization.md)
_KNOWN = {"text","space","emph","strong","sequence","styled","linebreak","parbreak","smartquote"}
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
    if f == "styled": return convert_span(node.get("child"))   # drop opaque styles, keep child
    # MAPPING SURPRISE (found extracting shabbat-shacharit): a #context{...} node —
    # `typst query` cannot serialize its body (it is unevaluated at query time), so it
    # arrives opaque: {'func': 'context'} with no children. The only source of these in
    # feed'd content is `folio-of(...)` (the PRINT-ONLY page cross-reference) embedded
    # in a `rubric([… see p. #folio-of(…)])`. The web feed has no print folios, so the
    # page number is meaningless there — we drop the node (emit nothing). Print output
    # is unaffected (this is extractor-only). The surrounding rubric prose survives; the
    # dangling "see p." wording is a feed-copy question surfaced to Daniel, not a bug.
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

def assemble(marks, volume, title, printing, license):
    sections, units, front = [], [], []
    cur_unit, pending_marks = None, []
    for m in marks:
        t = m.get("type")
        if t == "section":
            sections.append({"idx": m["idx"], "en": m.get("en"), "he": m.get("he"),
                             "blurb": _text_of(convert_span(m.get("blurb"))) if m.get("blurb") else None,
                             "cue": _text_of(convert_span(m.get("cue"))) if m.get("cue") else None,
                             "epithet": _text_of(convert_span(m.get("epithet"))) if m.get("epithet") else None,
                             "folio": m.get("folio")})
            continue
        if t == "unit":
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
            cur_unit = {"id": m.get("id"), "name": m.get("name"), "section": m.get("section"),
                        "caption": m.get("caption"), "folios": [], "blocks": []}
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
        if m.get("occasion") is not None: block["occasion"] = m["occasion"]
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
    return result

def _query(typst, entry, font_path):
    out = subprocess.run([typst, "query", "--font-path", font_path, "--field", "value", entry, "<ss-feed>"],
                         capture_output=True, text=True, encoding="utf-8")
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
    a = ap.parse_args()
    vj = json.load(open(a.volume_json, encoding="utf-8"))
    v = next(x for x in vj if x["slug"] == a.slug)
    marks = _query(a.typst, a.entry, a.font_path)
    feed = assemble(marks, volume=a.slug,
                    title={"en": v.get("title", v["slug"]), "he": v.get("title_he", "")},
                    printing={"gitSha": a.git_sha, "pages": a.pages, "builtAt": a.built_at},
                    license={"spdx": v.get("license", "CC-BY-NC-SA-4.0"),
                             "attribution": v.get("attribution", "")})
    with open(a.out, "w", encoding="utf-8") as fh:
        json.dump(feed, fh, ensure_ascii=False, indent=2, sort_keys=True)
    print(f"extract-feed: wrote {a.out} — {len(feed['units'])} units, "
          f"{sum(len(u['blocks']) for u in feed['units'])} blocks")

if __name__ == "__main__": main()

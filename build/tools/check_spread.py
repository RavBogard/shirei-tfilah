#!/usr/bin/env python3
"""Spread-integrity gate (HANDOFF-SPREAD-INTEGRITY Wave 2, SPREAD-1).

For a volume, cross-check the manifest's per-unit `spread` flag against the
book's actual pagination (the <ss-feed> marks, which bake `phys` = physical PDF
page and `folio` = logical folio into every block). Stdlib only; zero network.

Checks:
  A. parity premise — the front-matter offset (phys - folio) is single-valued
     across all content blocks (page-counter integrity). Reported, not judged
     on its value: pagebreak(to:"even") targets an even PHYSICAL page and inserts
     a blank leaf to reach it (verified 2026-07-11), so verso == even physical in
     EVERY volume regardless of front-matter length. An odd offset (tshuvah=5)
     only means folio numbers are odd on a verso — cosmetic. A *multi-valued*
     offset means a mid-book counter reset desynced folio<->physical — fail.
  B. exhaustiveness — every unit present in the feed has an explicit `spread`
     entry in the manifest (a missing unit fails loudly; SPREAD-1).
  C. spread:true units — must START on an even physical page (verso) AND span
     <= 2 physical pages (one open facing spread). Sacred text is never edited to
     fit; a violation is surfaced for compaction (Stop-and-ask #2), never padded.
  D. "flow" units — explicitly skipped; the count is reported.
  E. spread:"scene" units (SPREAD-9, the three shofar soundings) — must START on
     an even physical page (verso opener) with NO span cap (the verse chain runs
     uncut). PLUS the turn-at-the-blast: each scene's closing blessing must sit on
     the LEFT (odd physical) page so the very next leaf-turn lands on the shofar
     blast — asserted as: the unit immediately following the scene in reading order
     (Hayom Harat Olam) starts at scene.last_phys + 1 (its even landing page). If a
     blank leaf was inserted (blessing fell on the right/even page), that gap fails
     the check and is surfaced for compaction — never padded.
  H. spread:"rise" units (SPREAD-10, standing = fresh page) — must START on an even
     physical page (verso) with NO span cap and no turn: the congregation rises, and
     turning the leaf to a fresh page is the same gesture. (Applying it to a print-
     locked volume can insert a blank leaf — that is a per-unit stop-and-ask decision,
     never a blind flag-flip.)
  F. spread:"open" units (Un'taneh Tokef, Hineni) — designed multi-page openers
     that open on a verso and run uncut like a scene, but have NO shofar blast /
     Hayom Harat Olam after them, so Check E's turn relation does not apply. The
     gate asserts the verso start and an UPPER span bound (<= 4 physical pages —
     a designed opener, not an unbounded run), and SURFACES the one parity defect
     that wastes paper: an odd-span open unit (ends on an even/RIGHT page) whose
     following unit is verso-pinned (true/"scene"/"open") — that combination
     strands a blank leaf. Even spans (2 or 4pp) end on an odd/LEFT page, so the
     next verso-pinned unit opens clean. Never auto-padded; a violation is surfaced.

Exit 0 if every check passes, 1 otherwise.
"""
import argparse, json, re, subprocess, sys

def query_feed(typst, entry, font_path):
    out = subprocess.run(
        [typst, "query", "--font-path", font_path, "--field", "value", entry, "<ss-feed>"],
        capture_output=True, text=True, encoding="utf-8")
    if out.returncode != 0:
        sys.exit(f"check-spread: typst query failed:\n{out.stderr}")
    return json.loads(out.stdout)

def parse_spread(manifest_src):
    """Extract the `#let _spread=( ... )` dict as {name: True|False|"flow"|"scene"}."""
    m = re.search(r'#let\s+_spread\s*=\s*\((.*?)\n\)\n', manifest_src, re.S)
    if not m:
        return None
    body = m.group(1)
    out = {}
    for km in re.finditer(r'"((?:[^"\\]|\\.)*)"\s*:\s*(true|false|"flow"|"scene"|"open"|"rise")', body):
        key = km.group(1)
        raw = km.group(2)
        out[key] = {"true": True, "false": False, '"flow"': "flow",
                    '"scene"': "scene", '"open"': "open", '"rise"': "rise"}[raw]
    return out

def parse_service_sizes(manifest_src):
    """`[(service name, how many sections it claims)]` in declared order, or None.

    Only the machzor and Legacy Beit Mitzvah declare `_services`; the other three
    volumes are one service each and correctly get None.

    Sizes, not names. `_services[].sections` names the section REGISTRY, while the
    feed's section mark carries the DISPLAY name, and in the machzor they differ:
    the mark prints "Erev Rosh<nbsp>Hashanah" where the row claims "Candle Lighting",
    and "Rosh<nbsp>Hashanah Afternoon" where the row claims "Mincha". Pairing by name
    needs a second parse of `_units` and breaks again the next time a display name is
    edited. The mark's `idx` is its position in that same registry in document order,
    and each service's sections are contiguous there by construction, so the cumulative
    count is the whole partition — and check G asserts the counts sum to the number of
    section marks rather than guessing when they do not.
    """
    m = re.search(r"#let\s+_services\s*=\s*\(\n(.*?)\n\)\n", manifest_src, re.S)
    if not m:
        return None
    body = "\n".join(ln for ln in m.group(1).split("\n")
                     if not ln.lstrip().startswith("//"))
    rows = []
    for r in re.finditer(r'name\s*:\s*"((?:[^"\\]|\\.)*)"(.*?)sections\s*:\s*\(([^)]*)\)',
                         body, re.S):
        rows.append((r.group(1), len(re.findall(r'"(?:[^"\\]|\\.)*"', r.group(3)))))
    return rows or None

def units_from_marks(marks):
    units, cur, sec, nsec = [], None, None, 0
    for m in marks:
        t = m.get("type")
        if t == "section":
            sec = m.get("idx")
            nsec += 1
            continue
        if t == "unit":
            cur = {"name": m.get("name"), "id": m.get("id"), "sec": sec, "blocks": []}
            units.append(cur)
            continue
        if t == "ritual" or cur is None:
            continue
        cur["blocks"].append((m.get("folio"), m.get("phys")))
    return units, nsec

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--entry", required=True)
    ap.add_argument("--slug", required=True)
    ap.add_argument("--manifest", required=True)
    ap.add_argument("--typst", required=True)
    ap.add_argument("--font-path", required=True)
    a = ap.parse_args()

    spread = parse_spread(open(a.manifest, encoding="utf-8").read())
    if spread is None:
        print(f"   FAIL spread/manifest — no _spread dict in {a.manifest}")
        return 1
    marks = query_feed(a.typst, a.entry, a.font_path)
    units, n_sections = units_from_marks(marks)
    service_sizes = parse_service_sizes(open(a.manifest, encoding="utf-8").read())

    rc = 0
    def ok(tag, msg):  print(f"   OK   {tag} — {msg}")
    def bad(tag, msg):
        nonlocal rc; rc = 1; print(f"   FAIL {tag} — {msg}")

    # ---- A. parity premise: single-valued front-matter offset ----
    offsets = {}
    for u in units:
        for fo, ph in u["blocks"]:
            if fo is not None and ph is not None:
                offsets[ph - fo] = offsets.get(ph - fo, 0) + 1
    if not offsets:
        bad("A/parity", "no folio+phys marks found (feed empty or uninstrumented)")
    elif len(offsets) > 1:
        bad("A/parity", f"phys-folio offset is multi-valued {dict(sorted(offsets.items()))} "
                        "— a mid-book page-counter reset desynced folio<->physical")
    else:
        off = next(iter(offsets))
        verso = "even physical == verso; even folios coincide with verso" if off % 2 == 0 \
                else "verso is even physical (self-healed by pagebreak(to:\"even\")); folio numbers are odd on a verso"
        ok("A/parity", f"offset (phys-folio) = {off} constant over {offsets[off]} blocks — {verso}")

    # ---- B. exhaustiveness: every feed unit has a spread entry ----
    missing = sorted({u["name"] for u in units if u["name"] not in spread})
    if missing:
        bad("B/exhaustive", f"units in feed with no manifest _spread entry: {missing}")
    else:
        ok("B/exhaustive", f"all {len(units)} feed units carry an explicit spread flag")

    # ---- C. spread:true units: verso start + span <= 2 physical pages ----
    flagged = [u for u in units if spread.get(u["name"]) is True]
    violations = []
    for u in flagged:
        phys = sorted({p for _, p in u["blocks"] if p is not None})
        if not phys:
            violations.append(f"{u['name']}: no physical pages recorded (cannot verify)")
            continue
        start, end = phys[0], phys[-1]
        span = end - start + 1
        problems = []
        if start % 2 != 0:
            problems.append(f"starts on physical p{start} (RECTO/odd; must open on a verso/even page)")
        if end - start > 1:
            problems.append(f"spans {span} physical pages {phys} (must be <= 2 — one open spread)")
        if problems:
            violations.append(f"{u['name']}: " + "; ".join(problems))
    if not flagged:
        ok("C/spread", "no units flagged spread:true (nothing to enforce)")
    elif violations:
        bad("C/spread", f"{len(violations)}/{len(flagged)} flagged unit(s) violate spread-integrity:")
        for v in violations:
            print(f"          - {v}")
        print("          (fix by COMPACTION — grouping/density — never by padding, shrinking type, "
              "or editing sacred text; Stop-and-ask #2)")
    else:
        good = ", ".join(f"{u['name']}@p{sorted({p for _, p in u['blocks'] if p is not None})[0]}"
                         for u in flagged)
        ok("C/spread", f"all {len(flagged)} flagged unit(s) open on a verso and hold one spread: {good}")

    # ---- D. flow units reported ----
    flow = sorted(k for k, v in spread.items() if v == "flow")
    ok("D/flow", f"{len(flow)} unit(s) marked \"flow\" (spread deliberately not enforced)"
                 + (f": {flow}" if flow else ""))

    # ---- E. scene units (SPREAD-9): verso opener, uncut, turn-at-the-blast ----
    # Parity (empirically verified 2026-07-14 by rendering the machzor spread): in this
    # right-bound (binding:right) codex an ODD physical page is the LEFT page of a spread
    # and an EVEN physical page is the RIGHT page; reading RTL, the leaf-turn falls AFTER
    # the odd/left page. So the turn lands "at the blast" iff the scene's closing blessing
    # sits on an odd/left page and Hayom Harat Olam (the next unit) opens on the next even
    # page — i.e. next.start == scene.last + 1. Uses feed reading order, so the three
    # same-named Hayom Harat Olam refrains are paired to the right sounding each time.
    # R-0803-327 (Daniel, 2026-08-15): the ONE named exception to the verso-open rule.
    # Malchuyot is 4pp against Zichronot's and Shofarot's 3pp, so no common start parity
    # can land all three Hayom Harat Olam refrains alike (proved in planning/GRETURN-STUDY.md,
    # option A, both directions). Flipping only Malchuyot's own start equalizes all three at
    # zero page cost; the price is that this one scene opens recto. Named per unit, never
    # per volume: the other two scenes still fail loudly if they ever leave the verso.
    SCENE_RECTO_OK = {"Malchuyot"}
    scenes = [(i, u) for i, u in enumerate(units) if spread.get(u["name"]) == "scene"]
    e_problems, e_good = [], []
    for i, u in scenes:
        phys = sorted({p for _, p in u["blocks"] if p is not None})
        if not phys:
            e_problems.append(f"{u['name']}: no physical pages recorded (cannot verify)")
            continue
        start, last = phys[0], phys[-1]
        probs = []
        if start % 2 != 0 and u["name"] not in SCENE_RECTO_OK:
            probs.append(f"opens on p{start} (RECTO/odd; a scene must open on a verso/even page)")
        if i + 1 >= len(units):
            probs.append("is the last unit — no following blast page to turn to")
        else:
            nxt = units[i + 1]
            nxt_phys = sorted({p for _, p in nxt["blocks"] if p is not None})
            if not nxt_phys:
                probs.append(f"following unit '{nxt['name']}' has no physical pages (cannot verify turn)")
            elif nxt_phys[0] != last + 1:
                side = "LEFT/odd" if last % 2 else "RIGHT/even"
                probs.append(
                    f"closing blessing on p{last} ({side}); '{nxt['name']}' opens on "
                    f"p{nxt_phys[0]} — gap of {nxt_phys[0] - last} leaf/leaves; the turn must fall "
                    f"AT the blast (blessing on the LEFT/odd page, landing on the next even page)")
        if probs:
            e_problems.append(f"{u['name']}: " + "; ".join(probs))
        else:
            e_good.append(f"{u['name']}@p{start}–{last} → {units[i+1]['name']}@p{last+1}")
    if not scenes:
        ok("E/scene", "no units flagged spread:\"scene\" (nothing to enforce)")
    elif e_problems:
        bad("E/scene", f"{len(e_problems)}/{len(scenes)} scene(s) break the turn-at-the-blast:")
        for v in e_problems:
            print(f"          - {v}")
        print("          (fix by COMPACTION of the scene body — density, not words; never pad, "
              "shrink type, or edit sacred text; Stop-and-ask #3)")
    else:
        ok("E/scene", f"all {len(scenes)} scene(s) open verso (or take a ruled recto exception: "
           f"{', '.join(sorted(SCENE_RECTO_OK))}) + turn at the blast: " + ", ".join(e_good))

    # ---- F. open units (SPREAD-9 "open"): verso opener, uncut but BOUNDED, no turn ----
    # Designed multi-page openers with no blast after them (Un'taneh Tokef, Hineni).
    # Assert: verso start + span <= OPEN_MAX_PP. Then surface the one paper-wasting
    # defect: an odd span (ends on an even/RIGHT page) followed by a verso-pinned unit
    # strands a blank leaf — extend to an even span (ends odd/LEFT) so the next unit
    # opens clean. Never auto-padded; the human compacts or makes a deliberate call.
    OPEN_MAX_PP = 4
    # R-0803-298 (Daniel, 2026-08-15): the narrowest yield the ruling allows. Un'taneh
    # Tokef's who-shall-live display (R-0803-243.1) takes that one passage out of the
    # transliteration grid — one clause a line, Latin verso and Hebrew recto — which is
    # 5pp by design and costs the volume nothing. A per-unit cap keeps the 2-4pp law
    # intact for every other open scene; a volume-wide raise was explicitly refused.
    OPEN_MAX_BY_UNIT = {"Un’taneh Tokef": 5}
    opens = [(i, u) for i, u in enumerate(units) if spread.get(u["name"]) == "open"]
    f_problems, f_good = [], []
    for i, u in opens:
        phys = sorted({p for _, p in u["blocks"] if p is not None})
        if not phys:
            f_problems.append(f"{u['name']}: no physical pages recorded (cannot verify)")
            continue
        start, last = phys[0], phys[-1]
        span = last - start + 1
        probs = []
        if start % 2 != 0:
            probs.append(f"opens on p{start} (RECTO/odd; an open scene must open on a verso/even page)")
        cap = OPEN_MAX_BY_UNIT.get(u["name"], OPEN_MAX_PP)
        if span > cap:
            probs.append(f"spans {span} physical pages {phys} (must be <= {cap}; a designed "
                         "opener is 2-4pp, not an unbounded run — compact, or take a per-unit "
                         "exception in OPEN_MAX_BY_UNIT deliberately and by ruling)")
        if last % 2 == 0 and i + 1 < len(units):
            nxt = units[i + 1]
            if spread.get(nxt["name"]) in (True, "scene", "open"):
                nxt_phys = sorted({p for _, p in nxt["blocks"] if p is not None})
                if nxt_phys and nxt_phys[0] - last > 1:
                    probs.append(
                        f"ends on p{last} (RIGHT/even, odd {span}pp span); next unit "
                        f"'{nxt['name']}' is verso-pinned and opens on p{nxt_phys[0]} — a blank leaf "
                        f"at p{last+1} is stranded. Extend to an even span (ends LEFT/odd) so "
                        f"'{nxt['name']}' opens clean on the following verso")
        if probs:
            f_problems.append(f"{u['name']}: " + "; ".join(probs))
        else:
            f_good.append(f"{u['name']}@p{start}-{last} ({span}pp)")
    if not opens:
        ok("F/open", "no units flagged spread:\"open\" (nothing to enforce)")
    elif f_problems:
        bad("F/open", f"{len(f_problems)}/{len(opens)} open scene(s) violate spread-integrity:")
        for v in f_problems:
            print(f"          - {v}")
        print("          (fix by COMPACTION or a deliberate page-count decision — never pad, "
              "shrink type, or edit sacred text; Stop-and-ask #3)")
    else:
        ok("F/open", f"all {len(opens)} open scene(s) open verso within their cap "
           f"({OPEN_MAX_PP}pp; {len(OPEN_MAX_BY_UNIT)} ruled exception(s)): " + ", ".join(f_good))

    # ---- G. RETURN: verbatim-recurring units render identically ----
    # A unit that recurs (same AR-3 id STEM, the part before '@', more than once) —
    # e.g. Hayom Harat Olam after each of the three shofar soundings — should render
    # IDENTICALLY at each occurrence, so arriving the Nth time feels like returning to
    # a known room. A layout drift in one of several identical refrains is invisible to
    # the eye across 20 pages; the gate reads it exhaustively. This is a pure invariant
    # CHECK (not a layout directive): auto-detected from the feed's per-occurrence ids,
    # zero new manifest surface, no page change. Congruence is a structural signature —
    # equal span, equal start-parity, equal block-count (an honest proxy; Typst 0.13
    # cannot compare rendered pixels, consistent with the gate's philosophy).
    #
    # A RECURRENCE IS WITHIN ONE SERVICE, and that qualification is not a loophole — it is
    # what "returning to a known room" means. The premise is a refrain: Hayom Harat Olam
    # printed again after each of the three soundings, in one morning, to one room. The
    # same prayer set in a DIFFERENT service of the same volume is not a return; it is a
    # different service, and the two are allowed to differ because the book differs.
    #
    # Measured, on the first volume that tested it: Legacy Beit Mitzvah prints a Shabbat
    # morning Beit Mitzvah service and a Shabbat evening one, so 31 stems occur twice —
    # and the differences are the book's own. Its p12 sets Mi Chamocha with Shira
    # Chadasha and its p41 with Malchut'cha ra-u; the evening's Mourner's Kaddish carries
    # one block more than the morning's. Compared across the two, this check demanded that
    # a book stop printing what it prints.
    #
    # WHICH SERVICE A UNIT IS IN IS NOT IN ITS ID. The obvious reading of AR-3 —
    # `<section>.<unit>@<occasion-service>` — holds for Beit Mitzvah (@bm-shacharit /
    # @bm-maariv) and fails for the machzor, whose three Hayom Harat Olam carry
    # @malchuyot / @zichronot / @shofarot: the SOUNDING, not the service. Keying on the
    # suffix therefore dropped this family's only real refrain out of comparison and
    # reported it as "another service" — the exact opposite of true, printed in green.
    # So service comes from the SECTION the unit prints in, partitioned by the
    # manifest's `_services` section counts (see parse_service_sizes). Measured after
    # this change: Beit Mitzvah 31 → 0 compared groups, and the machzor still reports
    # shofar.hayom-harat-olam ×3 in Rosh Hashanah Morning, congruent at span=1/even/4
    # blocks, folios 124·128·132.
    svc_of, svc_note = {}, ""
    if service_sizes:
        total = sum(n for _, n in service_sizes)
        if total != n_sections:
            # Never guess a partition. If the manifest and the book disagree about how
            # many sections there are, that disagreement IS the finding.
            bad("G/return", f"{a.slug}: _services claims {total} section(s) "
                            f"({' + '.join(str(n) for _, n in service_sizes)}) but the feed "
                            f"prints {n_sections} section mark(s) — the service partition "
                            f"cannot be trusted, so no recurrence was compared")
            service_sizes = None
        else:
            i = 0
            for name, n in service_sizes:
                for _ in range(n):
                    svc_of[i] = name
                    i += 1
            svc_note = (f" · {len(service_sizes)} service(s) resolved from the section "
                        f"registry, so a recurrence is within one of them")
    stems = {}
    for u in units:
        uid = u.get("id")
        if uid:
            stem = uid.split("@")[0]
            svc = svc_of.get(u.get("sec"), "") if service_sizes else ""
            stems.setdefault((stem, svc), []).append(u)
    returns = {("%s [%s]" % k if k[1] else k[0]): us
               for k, us in stems.items() if len(us) > 1}
    # Counted rather than dropped: a stem that appears in more than one service is not
    # compared, and saying nothing about it is how a check quietly stops covering things.
    _bystem = {}
    for (stem, svc) in stems:
        _bystem.setdefault(stem, set()).add(svc)
    _multi = sorted(s for s, svcs in _bystem.items() if len(svcs) > 1)
    g_bad, g_good = [], []
    for stem, us in sorted(returns.items()):
        sigs = []
        for u in us:
            ph = sorted({p for _, p in u["blocks"] if p is not None})
            span = (ph[-1] - ph[0] + 1) if ph else 0
            parity = "even" if (ph and ph[0] % 2 == 0) else ("odd" if ph else "?")
            sigs.append({"id": u.get("id"), "span": span, "parity": parity, "blocks": len(u["blocks"])})
        base = (sigs[0]["span"], sigs[0]["parity"], sigs[0]["blocks"])
        if any((s["span"], s["parity"], s["blocks"]) != base for s in sigs):
            detail = "; ".join(f"{s['id']}: span={s['span']} {s['parity']} blocks={s['blocks']}" for s in sigs)
            g_bad.append(f"{stem} ×{len(us)} DRIFTED — {detail}")
        else:
            g_good.append(f"{stem} ×{len(us)} (span={base[0]}, {base[1]}, {base[2]} blocks)")
    _xs = ("" if not _multi else
           f" · {len(_multi)} stem(s) set in more than one service, NOT compared "
           f"(a different service is not a return): " + ", ".join(_multi[:6])
           + ("…" if len(_multi) > 6 else ""))
    if not returns:
        ok("G/return", "no verbatim-recurring units within a service (no repeated AR-3 "
                       "id stem under one service)" + svc_note + _xs)
    elif g_bad:
        bad("G/return", f"{len(g_bad)} recurring unit(s) drifted across occurrences:")
        for v in g_bad:
            print(f"          - {v}")
        print("          (a recurring unit must render identically each time — fix the divergent "
              "occurrence by layout, never by editing sacred text)")
    else:
        ok("G/return", f"all {len(returns)} recurring unit(s) render identically: "
                       + ", ".join(g_good) + svc_note + _xs)

    # ---- H. RISE units (SPREAD-10): verso start, no cap, no turn ----
    rises = [u for u in units if spread.get(u["name"]) == "rise"]
    h_bad, h_good = [], []
    for u in rises:
        phys = sorted({p for _, p in u["blocks"] if p is not None})
        if not phys:
            h_bad.append(f"{u['name']}: no physical pages recorded (cannot verify)")
        elif phys[0] % 2 != 0:
            h_bad.append(f"{u['name']}: opens on p{phys[0]} (RECTO/odd; a RISE unit must open "
                         "on a verso/even page so turning the leaf and rising are one gesture)")
        else:
            h_good.append(f"{u['name']}@p{phys[0]}")
    if not rises:
        ok("H/rise", "no units flagged spread:\"rise\" (nothing to enforce)")
    elif h_bad:
        bad("H/rise", f"{len(h_bad)}/{len(rises)} rise unit(s) do not open on a verso:")
        for v in h_bad:
            print(f"          - {v}")
        print("          (a print-locked volume flags RISE per-unit via stop-and-ask, never a blind flip)")
    else:
        ok("H/rise", f"all {len(rises)} rise unit(s) open on a verso: " + ", ".join(h_good))

    return rc

if __name__ == "__main__":
    sys.exit(main())

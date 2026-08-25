#!/usr/bin/env python3
"""Xref gate — a printed cross-reference that promises a page the book does not have.

Why this exists (R-0802-4/R-0802-5, 2026-08-02). The SHIPPED Shabbat-morning siddur
printed "see p. ?" five times. Nothing in the gate could see it: the Hebrew was
correct, the compile was clean, the page counts held, the spread gate was green. Two
of those five pages had been READ on the render during an earlier wave and the defect
still got through — because a lone "?" inside a seasonmark looks like punctuation, not
like a book losing track of itself.

The mechanism: `folio-of()` (typst/book.typ) resolves a target against the <ss-xref>
anchors and then the <ss-unit> AR-3 ids, and when neither matches it falls back to a
literal "?" — silently. Two of the five were plain id typos, fixed the same day. Three
are an unruled liturgical question (the Shabbat-morning volume includes no
seasonal-insertions.typ, so it references ids belonging to a different book); see
planning/NOTE-XREF-UNRESOLVED.md.

HOW IT DETECTS, and why not the cheap way. The obvious scan is to render the text and
grep for "see p. ?". That works today only because every current call site happens to
be preceded by "see p." — it would miss a folio-of() phrased any other way, and it
could not say WHICH id failed. So book.typ's fallback branch also emits an invisible
<ss-xref-missing> metadata mark naming the unresolved target, with folio/phys baked
into the value (typst query returns no locations on 0.13.1 — same trick as feed-mark).
This scan queries that mark. It names its loci, for the same reason the tofu scan was
made to name its loci.

PROVED BY PROBE, not by reasoning (the 2e451ed lesson — the first tofu scan called a
visible mark silent). Against the content tree at 47118ed this scan reports exactly
the five known loci and FAILS on the two that are not allowlisted; after those two id
typos were fixed it reports the three allowlisted ones and passes. A scan that reports
zero on 47118ed is broken. Re-prove it if you change the marker.

GRADING (Daniel, 2026-08-02, resolving HANDOFF-XREF-AND-PAGES W4's stop-and-ask).
Strict, with a dated allowlist — not warn-only. Any unresolved cross-reference fails
the build unless tests/xref-allowlist.json names it under this volume's slug, and each
allowlist entry carries the ruling and the open question that put it there. So a new
typo fails from today, while the three open seasonal references stay visible debt that
gets deleted the moment the seasonal question is ruled. The precedent for an
allowlisted exception is volumes.json's folioAllowlist.

A STALE entry — one whose target now resolves — is reported loudly but is NOT fatal.
Failing the build on someone having FIXED the book is the wrong incentive; the property
worth protecting is that a red xref gate always means a real broken promise on a page.

Usage:  python3 tools/xref_scan.py --entry <typ> --slug <slug> \
            --typst /tmp/typst-bin/typst --font-path fonts \
            [--allowlist tests/xref-allowlist.json]
        (run from build/)
Exit 0 clean or fully allowlisted, 1 on an unresolved reference that is not
allowlisted, 2 if the query or the allowlist itself cannot be read (a broken gate is
not a clean book).
"""
import argparse
import json
import subprocess
import sys

LABEL = "<ss-xref-missing>"


def query(typst, entry, font_path):
    """Every <ss-xref-missing> mark in the rendered volume, as dicts."""
    out = subprocess.run(
        [typst, "query", "--font-path", font_path, "--field", "value", entry, LABEL],
        capture_output=True, text=True, encoding="utf-8")
    if out.returncode != 0:
        raise RuntimeError(out.stderr.strip() or "typst query returned %d" % out.returncode)
    return json.loads(out.stdout)


def load_allowlist(path, slug):
    """(targets, entry) for this slug. Absent file or absent slug -> nothing exempt."""
    if not path:
        return set(), {}
    with open(path, encoding="utf-8") as fh:
        data = json.load(fh)
    entry = data.get(slug) or {}
    return set(entry.get("targets", [])), entry


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--entry", required=True)
    ap.add_argument("--slug", required=True)
    ap.add_argument("--typst", required=True)
    ap.add_argument("--font-path", required=True)
    ap.add_argument("--allowlist", default=None)
    a = ap.parse_args()

    try:
        allowed, entry = load_allowlist(a.allowlist, a.slug)
    except Exception as exc:                                      # noqa: BLE001
        print("   FAIL xref/allowlist — cannot read %s: %s" % (a.allowlist, exc))
        return 2
    try:
        marks = query(a.typst, a.entry, a.font_path)
    except Exception as exc:                                      # noqa: BLE001
        # A gate that cannot run is not a clean book. Never downgrade this to a warning:
        # a silent query failure would report "no unresolved references" forever.
        print("   FAIL xref/query — could not query %s in %s: %s" % (LABEL, a.entry, exc))
        return 2

    # Deterministic order, by where the reader meets it.
    marks.sort(key=lambda m: (m.get("phys", 0), str(m.get("target", ""))))
    seen = {str(m.get("target", "")) for m in marks}
    bad = [m for m in marks if str(m.get("target", "")) not in allowed]
    ok_listed = [m for m in marks if str(m.get("target", "")) in allowed]

    rc = 0
    if bad:
        print("   FAIL xref — %d cross-reference(s) print \"?\" instead of a page number "
              "and are NOT allowlisted:" % len(bad))
        for m in bad:
            print("        folio %-4s (phys %-4s) -> %s"
                  % (m.get("folio", "?"), m.get("phys", "?"), m.get("target", "?")))
        print("        Either the target id is wrong (fix the folio-of call, or the")
        print("        startprayer/xref-anchor it should point at), or the reference is")
        print("        an open liturgical question — in which case it needs a RULING in")
        print("        liturgy-map/DECISIONS-LOG.md before it may be allowlisted.")
        rc = 1
    elif ok_listed:
        print("   OK   xref — %d unresolved, all %d in the dated allowlist (%s, %s; see %s)"
              % (len(ok_listed), len(ok_listed), entry.get("ruling", "?"),
                 entry.get("dated", "?"), entry.get("open-question", "?")))
        for m in ok_listed:
            print("        folio %-4s (phys %-4s) -> %s"
                  % (m.get("folio", "?"), m.get("phys", "?"), m.get("target", "?")))
    else:
        print("   OK   xref — every folio-of() cross-reference resolves")

    # The allowlist must not outlive its reason. A target that now resolves is debt
    # already paid — say so imperatively, but do not fail a build for a fix.
    stale = sorted(allowed - seen)
    if stale:
        print("   NOTE xref/allowlist — %d stale entry/entries: the target now resolves."
              % len(stale))
        for t in stale:
            print("        DELETE from %s [%s].targets: %s" % (a.allowlist, a.slug, t))
    return rc


if __name__ == "__main__":
    sys.exit(main())

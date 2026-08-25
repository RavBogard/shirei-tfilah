#!/usr/bin/env python3
"""content_gate.py — MEMO-2 content assertions for one volume.

    python3 build/tools/content_gate.py --slug S --feed <feed.json> \
        --floors tests/content-floor.json --required tests/required-units.json
    python3 build/tools/content_gate.py ... --update     # re-record the floor

Three assertions:

  units      — the feed's unit count must not fall below the recorded floor
  hebrew     — the feed's Hebrew codepoint count must not fall below the floor
  required   — every AR-3 id in required-units.json must be present in the feed

WHY A FLOOR AND NOT A GOLDEN. The shipped Shabbat book is golden-locked: CHECK 7
compares it to a fixture with a +/-0.5% tolerance, which is right for a frozen book.
The machzor and Shacharit are still being drafted — every legitimate wave ADDS Hebrew,
so an equality golden would fail on every honest commit and get routinely overridden,
which is worse than no check. A floor catches the failure that actually matters (text
silently disappearing: a dropped #include, a botched surgical edit, a mis-wired
manifest) while letting growth through, and records growth in the output so a wave's
size is visible. Raise the floor deliberately with --update after a verified wave.

The Hebrew measure is deliberately identical to check.sh CHECK 7's `he_cp`, so the
numbers are comparable between the two gates.
"""
import argparse
import json
import sys


def he_cp(o):
    if isinstance(o, str):
        return sum(1 for ch in o if 0x0590 <= ord(ch) <= 0x05FF or 0xFB1D <= ord(ch) <= 0xFB4F)
    if isinstance(o, dict):
        return sum(he_cp(v) for v in o.values())
    if isinstance(o, list):
        return sum(he_cp(v) for v in o)
    return 0


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--slug", required=True)
    ap.add_argument("--feed", required=True)
    ap.add_argument("--floors", required=True)
    ap.add_argument("--required", required=True)
    ap.add_argument("--update", action="store_true", help="re-record this volume's floor")
    args = ap.parse_args()

    feed = json.load(open(args.feed, encoding="utf-8"))
    floors = json.load(open(args.floors, encoding="utf-8"))
    required = json.load(open(args.required, encoding="utf-8"))

    units = feed.get("units") or []
    cur = {"units": len(units), "hebrewCodepoints": he_cp(feed)}

    if args.update:
        floors.setdefault(args.slug, {}).update(cur)
        with open(args.floors, "w", encoding="utf-8", newline="\n") as fh:
            json.dump(floors, fh, indent=2, ensure_ascii=False)
            fh.write("\n")
        print("   floor updated: %s units=%d hebrew=%d"
              % (args.slug, cur["units"], cur["hebrewCodepoints"]))
        return 0

    fail = 0
    floor = floors.get(args.slug)
    if floor is None:
        print("   FAIL content/floor — no floor recorded for %s (run with --update)" % args.slug)
        return 1

    for key, label in (("units", "units"), ("hebrewCodepoints", "hebrew")):
        want, got = floor.get(key, 0), cur[key]
        if got < want:
            print("   FAIL content/%s — %d, below the recorded floor %d (%d lost) — text "
                  "disappeared: check for a dropped #include or a bad surgical edit"
                  % (label, got, want, want - got))
            fail = 1
        elif got > want:
            print("   OK   content/%s — %d (floor %d, +%d since the floor was recorded)"
                  % (label, got, want, got - want))
        else:
            print("   OK   content/%s — %d, at the floor" % (label, got))

    want_ids = required.get(args.slug) or []
    have = {u.get("id") for u in units}
    missing = [i for i in want_ids if i not in have]
    if not want_ids:
        print("   SKIP content/required — no required-unit spine declared for %s" % args.slug)
    elif missing:
        print("   FAIL content/required — %d of %d required unit(s) absent from the feed:"
              % (len(missing), len(want_ids)))
        for i in missing:
            print("            missing: %s" % i)
        fail = 1
    else:
        print("   OK   content/required — all %d required unit id(s) present" % len(want_ids))

    return fail


if __name__ == "__main__":
    sys.exit(main())

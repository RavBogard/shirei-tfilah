#!/usr/bin/env python3
"""Normalize an extracted web-reader feed to its golden fixture's exact key set and
byte formatting -- and summarize how a candidate differs from a golden.

    normalize_feed.py <golden> <raw> <out> [--strict-keys]
    normalize_feed.py --summary <golden> <candidate>

WHY THIS IS A SHARED TOOL, NOT INLINE PYTHON IN EACH CALLER. Two places need the
SAME normalization, byte for byte:

  * `tools/regold-feed.sh`  writes a new golden from an isolated-copy extraction.
  * `check.sh` feed CHECK 10 (R-0803-115) compares today's extraction against the
    committed golden at BYTE level.

If those two normalizations ever disagree by a single space, the gate fails on a
tree that is in fact perfectly clean, and the only way to make it pass is to
re-baseline -- i.e. the drift the check exists to catch would be laundered by the
check itself. One implementation, two callers, no drift.

WHAT NORMALIZATION MEANS HERE
  1. Keep exactly the fixture's top-level key set, in the fixture's order-independent
     sorted output. A raw feed missing a fixture key is an error (exit 3): the
     extractor stopped emitting something the fixture measures. A raw feed carrying
     an EXTRA top-level key is a schema growth that the golden has not absorbed --
     reported always, and an error under --strict-keys (exit 4), because a silently
     dropped key is exactly the invisible drift R-0803-115 was ruled about.
  2. Pin `printing.gitSha` and `printing.builtAt` to the string "GOLDEN". These two
     fields change on every commit and every run; they are the ONLY fields the
     byte-level check is blind to, by construction. Everything else -- including
     `printing.pages` -- is compared. A page-count change therefore requires a
     deliberate re-baseline, which is the intent.
  3. Emit `json.dumps(indent=2, sort_keys=True, ensure_ascii=False)` with NO trailing
     newline, as UTF-8. That is the committed fixtures' exact formatting; anything
     else shows up as a whole-file diff.
"""
import json
import sys


def load(path):
    with open(path, encoding="utf-8") as fh:
        return json.load(fh)


def normalize(golden, raw):
    """-> (normalized dict, missing fixture keys, extra raw keys)."""
    missing = [k for k in golden if k not in raw]
    extra = [k for k in raw if k not in golden]
    out = {k: raw[k] for k in golden if k in raw}
    if isinstance(out.get("printing"), dict):
        out["printing"] = dict(out["printing"])
        for k in ("builtAt", "gitSha"):
            if k in out["printing"]:
                out["printing"][k] = "GOLDEN"
    return out, sorted(missing), sorted(extra)


def dumps(obj):
    """The committed fixtures' exact byte formatting."""
    return json.dumps(obj, indent=2, sort_keys=True, ensure_ascii=False)


def summarize(golden, candidate, out=sys.stdout):
    """Human-readable account of what moved: top-level keys, then per-unit key names.

    This is what makes a byte-level failure actionable. `diff` on a 285 KB
    single-line-per-field fixture buries the answer; this says "16 units differ, 15
    of them only in `name`" in three lines.
    """
    same = [k for k in golden if k != "units" and golden.get(k) == candidate.get(k)]
    diff = [k for k in golden if k != "units" and golden.get(k) != candidate.get(k)]
    print(f"  top-level unchanged: {', '.join(same) or '(none)'}", file=out)
    print(f"  top-level CHANGED:   {', '.join(diff) or '(none)'}", file=out)
    gu, cu = golden.get("units") or [], candidate.get("units") or []
    print(f"  units: {len(gu)} -> {len(cu)}", file=out)
    if len(gu) != len(cu):
        print("  unit COUNT changed — per-unit comparison skipped", file=out)
        return
    changed = [(a.get("id"), sorted(k for k in set(a) | set(b) if a.get(k) != b.get(k)))
               for a, b in zip(gu, cu) if a != b]
    print(f"  units differing: {len(changed)}", file=out)
    for uid, keys in changed:
        print(f"    {uid}  keys={keys}", file=out)


def main(argv):
    if "--summary" in argv:
        args = [a for a in argv if a != "--summary"]
        if len(args) != 2:
            sys.exit("usage: normalize_feed.py --summary <golden> <candidate>")
        summarize(load(args[0]), load(args[1]))
        return 0

    strict = "--strict-keys" in argv
    args = [a for a in argv if a != "--strict-keys"]
    if len(args) != 3:
        sys.exit("usage: normalize_feed.py <golden> <raw> <out> [--strict-keys]")
    golden_p, raw_p, out_p = args
    out, missing, extra = normalize(load(golden_p), load(raw_p))
    if missing:
        print(f"normalize_feed: extracted feed lacks fixture key(s): {missing}", file=sys.stderr)
        return 3
    if extra:
        msg = (f"normalize_feed: extracted feed has top-level key(s) the golden does not: "
               f"{extra} — the fixture must absorb them deliberately (regold-feed.sh)")
        if strict:
            print(msg, file=sys.stderr)
            return 4
        print(msg, file=sys.stderr)
    with open(out_p, "w", encoding="utf-8", newline="\n") as fh:
        fh.write(dumps(out))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

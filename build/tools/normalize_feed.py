#!/usr/bin/env python3
"""Normalize an extracted web-reader feed to its golden fixture's exact key set and
byte formatting -- and summarize how a candidate differs from a golden.

    normalize_feed.py <golden> <raw> <out> [--strict-keys] [--absorb <key>]...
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

     A key NAMED by `--absorb` is the one exception: it is kept in the output and not
     reported, so a fixture can take on a new top-level field deliberately. BY NAME,
     never by category (R-0903-corpus-cw-21 §4) -- `--absorb blockGranularity` admits
     that field and nothing else, and a stowaway riding beside it is still refused.
     Absorption belongs to the WRITER (`regold-feed.sh`) and never to the checker:
     `check.sh` passes `--strict-keys` with no absorb list, because a checker that can
     be told to expect a key is a checker that has stopped measuring it. The proof
     that the absorption was intended is the one-line diff it produces, which is also
     the licensing control -- a re-gold that moved anything else shows up there.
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


def normalize(golden, raw, absorb=()):
    """-> (normalized dict, missing fixture keys, extra raw keys).

    `absorb` names top-level keys the fixture is deliberately taking on: they survive
    into the output and are not reported as extra. Naming a key the raw feed does not
    carry is a no-op, not an error -- an absorb list is permission, not a requirement.
    """
    absorb = set(absorb)
    missing = [k for k in golden if k not in raw]
    extra = [k for k in raw if k not in golden and k not in absorb]
    out = {k: raw[k] for k in golden if k in raw}
    for k in raw:
        if k in absorb and k not in out:
            out[k] = raw[k]
    if isinstance(out.get("printing"), dict):
        out["printing"] = dict(out["printing"])
        for k in ("builtAt", "gitSha"):
            if k in out["printing"]:
                out["printing"][k] = "GOLDEN"
        # `printing.source` carries the SAME two run-varying fields one level down
        # (R-0919-audit-18's producer stamp). Pinned here for the same reason and to the
        # same string: left alone, every run's real sha and timestamp sit inside the
        # nested object and check 10 fails on a perfectly clean tree, which is the one
        # outcome the shared-normalization note above exists to prevent. `lane` and
        # `pages` are NOT pinned — those are compared, exactly as `printing.pages` is.
        src = out["printing"].get("source")
        if isinstance(src, dict):
            src = dict(src)
            for k in ("builtAt", "gitSha"):
                if k in src:
                    src[k] = "GOLDEN"
            out["printing"]["source"] = src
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
    # THE KEY LIST IS THE UNION, NOT THE GOLDEN'S (R-0903-corpus-cw-32 s3, FOLIO-MAP G8).
    # Built from the golden alone, an ADDED top-level key was structurally invisible: it
    # appears in neither list, so `top-level CHANGED: (none)` printed on all three
    # fixtures during B9 even where a key had been added -- the one report B9 s4 asked
    # for and this tool could not produce. Sorted, because a union of two dicts has no
    # meaningful insertion order.
    keys = sorted((set(golden) | set(candidate)) - {"units"})
    same = [k for k in keys if golden.get(k) == candidate.get(k)]
    diff = [k for k in keys if golden.get(k) != candidate.get(k)]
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
    absorb, args, i = [], [], 0
    rest = [a for a in argv if a != "--strict-keys"]
    while i < len(rest):
        if rest[i] == "--absorb":
            if i + 1 >= len(rest):
                sys.exit("normalize_feed: --absorb needs a key name")
            absorb.append(rest[i + 1])
            i += 2
            continue
        args.append(rest[i])
        i += 1
    if len(args) != 3:
        sys.exit("usage: normalize_feed.py <golden> <raw> <out> [--strict-keys] "
                 "[--absorb <key>]...")
    golden_p, raw_p, out_p = args
    out, missing, extra = normalize(load(golden_p), load(raw_p), absorb)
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

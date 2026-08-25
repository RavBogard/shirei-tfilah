#!/usr/bin/env python3
"""Verify a closed work order against the numbers the ORDER states.

The two-surface protocol (R-0803-20) says a closed order carries its own expected
outcome and Code verifies against it rather than discovering it: *"a measured result
that differs from the order's stated expectation is the order being wrong -- stop,
apply nothing, return it to Cowork."* Until now that comparison was done by eye,
which is the one step in the ritual with no instrument behind it. This is the
instrument: the expectation goes in as an argument, and the exit code is the verdict.

    # before applying the edits -- fans out over volumes.json, reuses any baseline
    # whose provenance already matches the working tree
    python3 tools/verify_order.py record colophon-pre

    # after applying, and after `bash check.sh`
    python3 tools/verify_order.py record colophon-post
    python3 tools/verify_order.py verify colophon-pre colophon-post \
        --expect "shabbat-maariv=72:identical" \
        --expect "shabbat-shacharit=134:1,99,+134" \
        --expect "shirei-tshuvah=272:1,157,+272"

Expectation grammar, one per volume, mirroring how the handoffs already write it:

    <slug>=<pages>:identical      page count holds and NOT ONE page may differ
    <slug>=<pages>:1,99           pages 1 and 99 changed, exactly those
    <slug>=<pages>:1,157,+272     ... and page 272 is new
    <slug>=<pages>:12,-40         ... and page 40 is gone

`<pages>` is the volume's page count AFTER the wave. Expectations may also live in a
file, one per line (`# ` comments allowed), via `--expect-file <path>`.

Exit 0 only when every named volume matches its expectation exactly, in both
directions -- a page that changed and should not have, and a page that should have
changed and did not, are both failures. Anything unexpected is reported as a
MISMATCH, which per R-0803-20 means the order is wrong and nothing should be
committed.

A volume present in volumes.json but absent from the expectations is reported as
UNSTATED and fails: an order that says nothing about a volume has not been verified
against it, and silence is how the print-locked evening would slip.
"""
import json
import re
import subprocess
import sys
from pathlib import Path

BUILD = Path(__file__).resolve().parent.parent
RDIFF = BUILD / ".rdiff"


def volumes():
    return json.loads((BUILD / "volumes.json").read_text(encoding="utf-8"))


def load_sha(label):
    f = RDIFF / f"{label}.sha"
    if not f.exists():
        sys.exit(f"verify_order: no such baseline: build/.rdiff/{label}.sha")
    out = {}
    for line in f.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        parts = line.split(None, 1)
        if len(parts) != 2:
            continue
        m = re.search(r"p-(\d+)\.png", parts[1])
        if m:
            out[int(m.group(1))] = parts[0]
    return out


def do_record(prefix):
    """Record a 150ppi baseline per volume, skipping any that is already current."""
    rc = 0
    for v in volumes():
        slug, entry = v["slug"], v["entry"]
        label = f"{prefix}-{slug}"
        p = subprocess.run(["bash", str(BUILD / "tools" / "render-diff.sh"),
                            "--provenance", label], cwd=BUILD,
                           capture_output=True, text=True)
        if p.returncode == 0:
            print(f"  REUSE  {label} — provenance matches the working tree, not re-rendered")
            continue
        r = subprocess.run(["bash", str(BUILD / "tools" / "render-diff.sh"), label, entry],
                           cwd=BUILD)
        rc |= r.returncode
    return rc


def parse_expect(s):
    if "=" not in s or ":" not in s.split("=", 1)[1]:
        sys.exit(f"verify_order: bad expectation {s!r} — want <slug>=<pages>:<changed|identical>")
    slug, rhs = s.split("=", 1)
    pages_s, spec = rhs.split(":", 1)
    try:
        pages = int(pages_s)
    except ValueError:
        sys.exit(f"verify_order: bad page count in {s!r}")
    changed, added, dropped = set(), set(), set()
    if spec.strip() != "identical":
        for tok in spec.split(","):
            tok = tok.strip()
            if not tok:
                continue
            try:
                if tok.startswith("+"):
                    added.add(int(tok[1:]))
                elif tok.startswith("-"):
                    dropped.add(int(tok[1:]))
                else:
                    changed.add(int(tok))
            except ValueError:
                sys.exit(f"verify_order: bad page token {tok!r} in {s!r}")
    return slug.strip(), pages, changed, added, dropped


def fmt(ns):
    return ", ".join(str(n) for n in sorted(ns)) if ns else "(none)"


def do_verify(pre, post, expects):
    exp = {}
    for e in expects:
        slug, pages, ch, ad, dr = parse_expect(e)
        exp[slug] = (pages, ch, ad, dr)

    all_slugs = [v["slug"] for v in volumes()]

    # Pre-flight every baseline before printing anything, so a missing file is one
    # clean message instead of a half-written report interleaved with a traceback.
    missing = [f".rdiff/{p}-{s}.sha" for s in all_slugs if s in exp
               for p in (pre, post) if not (RDIFF / f"{p}-{s}.sha").exists()]
    if missing:
        sys.exit("verify_order: missing baseline(s) — record them first:\n  "
                 + "\n  ".join("build/" + m for m in sorted(missing)))

    failures = []
    print(f"=== verify {pre} -> {post} ===")
    for slug in all_slugs:
        if slug not in exp:
            print(f"\n  {slug}: UNSTATED — the order says nothing about this volume")
            failures.append(f"{slug}: no expectation stated")
            continue
        pages, e_ch, e_ad, e_dr = exp[slug]
        A, B = load_sha(f"{pre}-{slug}"), load_sha(f"{post}-{slug}")
        g_ch = {p for p in set(A) & set(B) if A[p] != B[p]}
        g_ad = set(B) - set(A)
        g_dr = set(A) - set(B)
        lock = "  [PRINT-LOCKED]" if slug == "shabbat-maariv" else ""
        print(f"\n  {slug}{lock}")
        print(f"    pages     expected {pages:4}   got {len(B):4}"
              f"   (was {len(A)})")
        bad = []
        if len(B) != pages:
            bad.append(f"page count {len(B)} != stated {pages}")
        for name, got, want in (("changed", g_ch, e_ch),
                                ("added", g_ad, e_ad),
                                ("dropped", g_dr, e_dr)):
            extra, missing = got - want, want - got
            mark = "OK  " if not (extra or missing) else "FAIL"
            print(f"    {mark} {name:8} expected {fmt(want)}")
            print(f"         {'':8} got      {fmt(got)}")
            if extra:
                print(f"         {'':8} UNEXPECTED: {fmt(extra)}")
                bad.append(f"{name} unexpectedly: {fmt(extra)}")
            if missing:
                print(f"         {'':8} EXPECTED BUT ABSENT: {fmt(missing)}")
                bad.append(f"{name} expected but absent: {fmt(missing)}")
        if not bad and not e_ch and not e_ad and not e_dr:
            print("    => PIXEL-IDENTICAL, as stated")
        elif not bad:
            print("    => matches the order exactly")
        else:
            for b in bad:
                failures.append(f"{slug}: {b}")

    print("\n" + "=" * 66)
    if failures:
        print(f"MISMATCH — {len(failures)} finding(s):")
        for f in failures:
            print(f"  - {f}")
        print("\nPer R-0803-20 a mismatch is the ORDER being wrong, not a judgement call:")
        print("stop, apply nothing further, and return it to Cowork with what was observed.")
        return 1
    print("VERIFIED — every volume matches the order's stated outcome exactly.")
    return 0


if __name__ == "__main__":
    argv = sys.argv[1:]
    if not argv:
        print(__doc__)
        sys.exit(2)
    cmd = argv[0]
    if cmd == "record":
        if len(argv) != 2:
            sys.exit("usage: verify_order.py record <label-prefix>")
        sys.exit(do_record(argv[1]))
    if cmd == "verify":
        if len(argv) < 3:
            sys.exit("usage: verify_order.py verify <pre-prefix> <post-prefix> --expect ...")
        pre, post, rest = argv[1], argv[2], argv[3:]
        expects = []
        i = 0
        while i < len(rest):
            if rest[i] == "--expect":
                expects.append(rest[i + 1]); i += 2
            elif rest[i] == "--expect-file":
                for line in Path(rest[i + 1]).read_text(encoding="utf-8").splitlines():
                    line = line.strip()
                    if line and not line.startswith("#"):
                        expects.append(line)
                i += 2
            else:
                sys.exit(f"verify_order: unknown argument {rest[i]!r}")
        if not expects:
            sys.exit("verify_order: no expectations given — nothing to verify against")
        sys.exit(do_verify(pre, post, expects))
    sys.exit(f"verify_order: unknown command {cmd!r} (want: record | verify)")

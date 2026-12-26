#!/usr/bin/env python3
"""services/byte-match -- _services[].sections must agree with _units, byte for byte
(R-0803-407 P2c). Part of check.sh's `resolver` section, run once per volume:

    python3 tools/gate/services_bytematch.py typst/editions/<slug>.typ <slug>

cwd = build/. Prints the section's OK/FAIL lines exactly as the inline heredoc did; exit 1 on
a finding. Moved out of check.sh unchanged by AUDIT W11 (2026-11-17); the WHY that sat above
the heredoc there follows.

Both directions, and they are different hazards.

FORWARD (a service names a section the registry does not have): book.typ already fails
LOUDLY on this -- service-map asserts -- so it cannot ship. What it cannot catch is
APOSTROPHE DRIFT, because service-map folds U+2019 to "'" on both sides before matching,
exactly as this gate's own parser did. A curly/straight divergence therefore resolves
today and is invisible in every report, which means the manifest is free to say the same
section name two different ways and stay green. This asserts the un-folded bytes, so the
two spellings converge and can never quietly diverge again.

REVERSE (a registry section no service claims): nothing anywhere catches this, and it is
the silent one. service-of returns none for such a section, and every page of it loses
its service word from the rail -- no error, no warning, just a rail that says less than
it should. Measured 2026-08-17: the machzor claims all 15 of its sections exactly once,
so 0 is the true baseline and not an accident of tolerance. Volumes with no services
layer at all (the evening, the morning book) are vacuously fine and say so.
"""
import re, sys
from collections import Counter
path, slug = sys.argv[1], sys.argv[2]
raw = open(path, encoding="utf-8").read()
# line comments only -- the same crude strip the rest of this gate uses; a "//" inside a
# quoted string would be mangled, and none of these manifests has one (asserted below by
# the counts coming out non-zero for the volume that has services).
src = "\n".join(l if l.find("//") < 0 else l[:l.find("//")] for l in raw.splitlines())
ub = re.search(r'#let _units=\((.*?)\n\)\n', src, re.S)
sec = re.findall(r'\(name:"([^"]*)"', ub.group(1)) if ub else []
sb = re.search(r'#let _services=\((.*?)\n\)\n', src, re.S)
if not sb:
    print(f"   OK   services/byte-match — {slug}: no services layer ({len(sec)} section(s)); "
          f"every section maps to the volume, which is what a single-service book means")
    raise SystemExit(0)
entries, errs = [], []
for sm in re.finditer(r'\(name:"([^"]*)"[^)]*?sections:\((.*?)\)\)', sb.group(1), re.S):
    for want in re.findall(r'"([^"]*)"', sm.group(2)):
        entries.append((sm.group(1), want))
        if want not in sec:
            near = [n for n in sec if n.replace("’", "'") == want.replace("’", "'")]
            errs.append(f"service {sm.group(1)!r} lists {want!r} — "
                        + (f"the registry spells it {near[0]!r} (apostrophe drift: this "
                           f"resolves today only because service-map folds U+2019, and it "
                           f"must not depend on that)" if near
                           else "no section of that name in the registry"))
claimed = Counter(w for _s, w in entries)
have = Counter(sec)
unclaimed = sorted({n for n in sec if claimed[n] < have[n]})
if unclaimed:
    errs.append(f"section(s) claimed by no service: {unclaimed} — service-of() returns none "
                f"for these and their pages lose the service word from the rail, silently")
over = sorted({w for w in claimed if claimed[w] > have[w]})
if over:
    errs.append(f"section name(s) claimed more often than the registry has them: {over}")
if errs:
    print(f"   FAIL services/byte-match — {slug}:")
    for e in errs:
        print(f"          - {e}")
    raise SystemExit(1)
print(f"   OK   services/byte-match — {slug}: {len(entries)} service→section entry(ies) "
      f"match a _units name byte-exactly, all {len(sec)} section(s) claimed exactly once")

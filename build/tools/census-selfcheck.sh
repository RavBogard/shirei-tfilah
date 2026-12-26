#!/usr/bin/env bash
# census.py self-check, ordered by HANDOFF-CENSUS-TOOL-2026-08-04 §3: three answers
# already recorded in DECISIONS-LOG.md. If the tool disagrees with the log, one of the
# two is wrong and it matters which -- so this prints everything and asserts nothing.
#
# VERDICT, 2026-08-04 (Code). The tool agrees with the LOG on all three. The ORDER's
# restatement of two of them is wrong, in two different ways:
#
#  1. `l'Adonai -> 33 printing loci, 16 evening + 17 morning` is STALE, not incorrect.
#     R-0803-29 did find 33, and R-0803-05/-29 then RULED them swept to `la'Adonai`
#     (every one of the 33 contradicted its own Hebrew: the lamed carries patach at all
#     53 loci, never shva). The sweep has since landed. `l'Adonai` now prints NOWHERE;
#     the single remaining match is the research path in a `//` comment at
#     shacharit/kiddush.typ:14 -- which is precisely the locus R-0803-49 identified as
#     a comment rather than a printing line. The live term is `la'Adonai`.
#
#  2. `sin -> 4, not 200` mis-cites R-0803-31, which records **sin/sins (14)**. The
#     `(4)` in that ruling belongs to *kneel*. Today `sin` alone is 3 raw / 0 printing
#     -- all three are the Hebrew LETTER sin, discussed in comments about sin-dots --
#     and `sins` is 10 raw / 7 printing. R-0803-31's actual census-discipline claim,
#     that a pattern without a trailing boundary returns ~200, is reproduced below.
#
#  3. `--hebrew tz'va'ot -> 15 epithet loci` matches EXACTLY.
cd "$(dirname "$0")/.."          # -> build/

run() { echo "############ census.py $*"; python3 tools/census.py "$@"; echo; }

echo "#################### 1 · the apostrophe/Name census (R-0803-29, R-0803-49)"
run "l'Adonai" --all --loci        # expect 0 printing, 1 in a comment
run "la'Adonai"                    # expect ~55 printing -- the swept-to form

echo "#################### 2 · the boundary census (R-0803-31)"
run "sin" --all --loci             # expect 3 raw / 0 printing, all sin-DOT comments
run "sins"                         # expect 10 raw / 7 printing
run "kneel"                        # expect 4 -- the figure the order mistook for sin
echo "---- and the trap itself: boundaries OFF is how 200 happened"
python3 tools/census.py "sin" --substring --all | sed -n '1,12p'
echo

echo "#################### 3 · the Hebrew-side census (R-0803-46, R-0803-54)"
run --hebrew "צְבָאוֹת"             # expect exactly 15

#!/usr/bin/env bash
# export-scan.sh — MEMO-3 forbidden-path scan for the curated public sync.
#
# Asserts that a commit-ish/tree-ish contains NO private-lane path and none of the
# private content markers, so it is safe to publish to the PUBLIC repo.
#
#   bash build/tools/export-scan.sh <commit-ish|tree-ish>    # default: HEAD
#
# Exit 0 = clean (safe to publish).  Exit 1 = forbidden content found (refuse).
# Exit 2 = usage/plumbing error.
#
# This scans the OBJECT, not the working tree: the public sync is a curated
# object-plumbing build, so the thing that must be clean is the tree being pushed.
# Ruling: liturgy-map/DECISIONS-LOG.md [MEMO-TRIAGE] 2026-07-24 — MEMO-3, MEMO-7.

set -uo pipefail

TARGET="${1:-HEAD}"

git rev-parse --verify --quiet "$TARGET" >/dev/null || {
  echo "export-scan: not a valid object: $TARGET" >&2
  exit 2
}

# ---- forbidden paths ---------------------------------------------------------
# Private lanes (Cowork + consultant + archive), every work order, every dated
# session/process doc, the Codex brief, the licensed Mi Shebeirach setting, and
# agent/tool state directories.
FORBIDDEN_PATHS='^(planning|critiques|research|worklog|design-lab|proofs|publish-kit|\.agents|\.claude|\.coord)/'
FORBIDDEN_PATHS+='|(^|/)HANDOFF-[^/]*\.md$'
FORBIDDEN_PATHS+='|(^|/)STATUS\.md$'
FORBIDDEN_PATHS+='|SESSION-STATUS'
FORBIDDEN_PATHS+='|(^|/)RUN-[^/]*-PROMPT\.md$'
FORBIDDEN_PATHS+='|(^|/)(RESUME|RUN)-[^/]*\.md$'
FORBIDDEN_PATHS+='|(^|/)REVISION-PLAN-[^/]*\.md$'
FORBIDDEN_PATHS+='|(^|/)AGENTS\.md$'
FORBIDDEN_PATHS+='|(^|/)StartHere\.md$'
FORBIDDEN_PATHS+='|(^|/)(00_PROJECT_BRIEF|02_CONTENT_PLAN|03_MARGIN_SYSTEM_PLAN)\.md$'
FORBIDDEN_PATHS+='|(^|/)(PROJECT_PLAN|KICKOFF_PROMPT|DROP_IN_KICKOFF|EDITIONS-ARCHITECTURE)\.md$'
FORBIDDEN_PATHS+='|mi-shebeirach-local\.typ$'
FORBIDDEN_PATHS+='|(^|/)mi-shebeirach\.typ$'
FORBIDDEN_PATHS+='|(^|/)_comparanda(/|$)'

# Secret-shaped filenames (belt and braces; nothing like this should be tracked).
FORBIDDEN_SECRETS='(^|/)\.env|(^|/)[^/]*(token|secret|credential|\.pem|\.key)[^/]*$'

# ---- private content markers ------------------------------------------------
# CLAUDE.md ships, but its two-surface protocol section explicitly must not.
# These strings are the section's own markers.
# Kept narrow on purpose: the liturgy-map/ why-record DOES ship and discusses the
# protocol, so only the section's own unique headers count as a leak.
#
# `_comparanda` is the RC-5 comparand folder — licensed material that lives OUTSIDE
# every working tree on purpose. Naming its path in a shipping file publishes the
# location of licensed material, which RC-5 forbids. Found in liturgy-map/DECISIONS-LOG.md
# (RC-5's own section) on 2026-07-27 and redacted; this marker keeps it from returning.
# Deliberately the folder name and NOT the bare word "comparand": liturgy-map/ ships and
# legitimately discusses "the comparand" and the `rev-comparand` seat, so a bare-word rule
# would fail the scan on correct prose.
MARKERS=(
  'The two-surface protocol'
  'Private-repo section — do not port'
  'This section never ships'
  '_comparanda'
)

fail=0

paths="$(git ls-tree -r --name-only "$TARGET")" || exit 2

hits="$(printf '%s\n' "$paths" | grep -E "$FORBIDDEN_PATHS" || true)"
if [ -n "$hits" ]; then
  echo "export-scan: FORBIDDEN PRIVATE PATHS in $TARGET:" >&2
  printf '  %s\n' $hits >&2
  fail=1
fi

secrets="$(printf '%s\n' "$paths" | grep -iE "$FORBIDDEN_SECRETS" || true)"
if [ -n "$secrets" ]; then
  echo "export-scan: SECRET-SHAPED PATHS in $TARGET:" >&2
  printf '  %s\n' $secrets >&2
  fail=1
fi

for m in "${MARKERS[@]}"; do
  found="$(git grep -l --fixed-strings -e "$m" "$TARGET" -- '*.md' 2>/dev/null || true)"
  if [ -n "$found" ]; then
    echo "export-scan: PRIVATE CONTENT MARKER \"$m\" in:" >&2
    printf '%s\n' "$found" | sed 's/^/  /' >&2
    fail=1
  fi
done

if [ "$fail" -ne 0 ]; then
  echo "" >&2
  echo "export-scan: REFUSING — $TARGET is not safe to publish." >&2
  echo "The public sync is curated: build the export tree deliberately, then re-scan." >&2
  exit 1
fi

echo "export-scan: clean — $TARGET carries no private lane, secret-shaped path, or private marker."
exit 0

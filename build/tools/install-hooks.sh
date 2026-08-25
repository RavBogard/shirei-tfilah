#!/usr/bin/env bash
# install-hooks.sh — point this clone at the versioned hooks (MEMO-3).
#
#   bash build/tools/install-hooks.sh
#
# core.hooksPath is per-clone LOCAL config, so a fresh clone starts unguarded.
# Run this once per clone/worktree. It also sets push.default=nothing so a bare
# `git push` can never guess a remote and refspec for you.

set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

git config core.hooksPath build/tools/hooks
git config push.default nothing
chmod +x build/tools/hooks/* build/tools/export-scan.sh 2>/dev/null || true

echo "hooks:        $(git config --get core.hooksPath)"
echo "push.default: $(git config --get push.default)"
echo "installed. Verify with:  git push --dry-run --force <public-remote> main   (must be REFUSED)"

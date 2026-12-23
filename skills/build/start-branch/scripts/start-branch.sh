#!/usr/bin/env bash
# Create a fresh branch off an up-to-date default branch.
#
# Usage: start-branch.sh [--prefix <prefix>] "short description of the work"
# Example: start-branch.sh --prefix fix "broken date on invoices" -> fix/broken-date-on-invoices

set -euo pipefail

PREFIX="feat"
if [ "${1:-}" = "--prefix" ]; then
    PREFIX="${2:?Missing value for --prefix}"
    shift 2
fi

DESCRIPTION="${1:?Usage: start-branch.sh [--prefix <prefix>] \"short description\"}"

SLUG=$(printf '%s' "$DESCRIPTION" |
    tr '[:upper:]' '[:lower:]' |
    sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//' |
    cut -c1-50 |
    sed -E 's/-+$//')

[ -n "$SLUG" ] || { echo "Could not build a branch name from: $DESCRIPTION" >&2; exit 1; }

BRANCH="$PREFIX/$SLUG"

if [ -n "$(git status --porcelain)" ]; then
    echo "Working tree is not clean. Commit, stash or ask before switching branches." >&2
    git status --short >&2
    exit 1
fi

if git show-ref --verify --quiet "refs/heads/$BRANCH"; then
    echo "Branch $BRANCH already exists. Switch to it or pick another description." >&2
    exit 1
fi

DEFAULT_BRANCH=$(git symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null | sed 's|^origin/||' || true)
DEFAULT_BRANCH="${DEFAULT_BRANCH:-main}"

if git remote get-url origin >/dev/null 2>&1; then
    git fetch --quiet origin "$DEFAULT_BRANCH"
    git switch --quiet "$DEFAULT_BRANCH"
    git merge --quiet --ff-only "origin/$DEFAULT_BRANCH"
else
    echo "No origin remote: branching from local $DEFAULT_BRANCH as is." >&2
    git switch --quiet "$DEFAULT_BRANCH"
fi

git switch --quiet --create "$BRANCH"

cat <<EOF
On $BRANCH (from an up-to-date $DEFAULT_BRANCH).

Guardrails:
  - Small, reviewable commits. Nothing lands on $DEFAULT_BRANCH directly.
  - Generated files are regenerated, never edited by hand.
  - Spec first: if there's no PRD or plan for this, that's the first file.
EOF

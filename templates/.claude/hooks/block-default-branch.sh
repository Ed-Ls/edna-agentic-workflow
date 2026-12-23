#!/usr/bin/env bash
# PreToolUse hook: deny `git commit` / `git push` while on the default branch.
# Reads the tool call as JSON on stdin; answers with a deny decision, or nothing.

set -euo pipefail

COMMAND=$(jq -r '.tool_input.command // empty')

printf '%s' "$COMMAND" | grep -qE '(^|[;&|[:space:]])git[[:space:]]+([^;&|]*[[:space:]])?(commit|push)([[:space:]]|$)' || exit 0

BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || true)
DEFAULT=$(git symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null | sed 's|^origin/||' || true)
DEFAULT="${DEFAULT:-main}"

[ "$BRANCH" = "$DEFAULT" ] || exit 0

jq -n --arg branch "$DEFAULT" '{
  hookSpecificOutput: {
    hookEventName: "PreToolUse",
    permissionDecision: "deny",
    permissionDecisionReason: ("No commits or pushes on " + $branch + ". Create a feature branch (start-branch skill) and open a PR.")
  }
}'

#!/usr/bin/env bash
# List local Claude Code session transcripts for a repo, modified in the last N days.
#
# Usage: discover-sessions.sh <repo-name> <days>
# Output: one line per session, newest first: "<path>\t<mtime ISO>\t<bytes>"
#
# Claude Code stores sessions under ~/.claude/projects/<encoded cwd>/<session>.jsonl,
# so any project folder whose name contains <repo-name> matches.
# No match prints nothing and exits 0: reporting the gap is the caller's job.

set -euo pipefail

REPO="${1:?Usage: discover-sessions.sh <repo-name> <days>}"
DAYS="${2:?Usage: discover-sessions.sh <repo-name> <days>}"
BASE="${CLAUDE_PROJECTS_DIR:-$HOME/.claude/projects}"

[ -d "$BASE" ] || exit 0

if stat --version >/dev/null 2>&1; then
    file_meta() { stat -c '%Y%t%y%t%s' "$1"; }
else
    file_meta() { stat -f '%m%t%Sm%t%z' -t '%Y-%m-%dT%H:%M:%S' "$1"; }
fi

for dir in "$BASE"/*"$REPO"*/; do
    [ -d "$dir" ] || continue
    find "$dir" -maxdepth 1 -type f -name '*.jsonl' -mtime "-$DAYS" -print0 |
        while IFS= read -r -d '' file; do
            printf '%s\t%s\n' "$(file_meta "$file")" "$file"
        done
done |
    sort -t "$(printf '\t')" -k1,1nr |
    awk -F '\t' 'BEGIN { OFS = "\t" } { print $4, $2, $3 }'

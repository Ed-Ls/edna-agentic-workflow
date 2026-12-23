#!/usr/bin/env bash
# Print the spoken turns of a Claude Code session transcript, nothing else.
#
# Usage: extract-text-turns.sh <session.jsonl>
# Output: one "user: ..." or "assistant: ..." line per text block, in order.
#
# Tool calls, tool results and thinking blocks are dropped on purpose: they carry
# file contents and command output, which is where secrets and personal data live.
# A malformed line stops jq; the script then warns and exits non-zero, so a partial
# read is never mistaken for a full one.

set -uo pipefail

FILE="${1:?Usage: extract-text-turns.sh <session.jsonl>}"
[ -f "$FILE" ] || { echo "No such file: $FILE" >&2; exit 1; }

jq -r '
  select(.type == "user" or .type == "assistant")
  | .message
  | .role as $role
  | if (.content | type) == "string" then
      "\($role): \(.content)"
    elif (.content | type) == "array" then
      .content[] | select(.type == "text") | "\($role): \(.text)"
    else
      empty
    end
' <"$FILE"
STATUS=$?

if [ "$STATUS" -ne 0 ]; then
    echo "WARNING: jq stopped with status $STATUS on $FILE. The turns above are a PARTIAL read." >&2
    exit "$STATUS"
fi

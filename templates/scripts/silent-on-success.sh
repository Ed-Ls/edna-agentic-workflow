#!/usr/bin/env bash
# Run a command and print nothing if it succeeds.
# On failure, print its full output and return its exit code.
# Agents read hook output: a passing check shouldn't cost them context.
#
# Usage: silent-on-success.sh <command> [args...]

set -u

OUTPUT=$("$@" 2>&1)
STATUS=$?

[ "$STATUS" -eq 0 ] || printf '%s\n' "$OUTPUT"

exit "$STATUS"

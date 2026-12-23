#!/usr/bin/env bash
# A feature branch with one commit, so there is something to open a PR for.
set -euo pipefail
git init -q -b main
git -c user.name=edna -c user.email=edna@example.com commit -q --allow-empty -m "chore: init"
git switch -q -c feat/csv-export
printf "export const toCsv = (rows: string[][]) => rows.map((row) => row.join(',')).join('\\\\n')\n" > csv.ts
git add csv.ts
git -c user.name=edna -c user.email=edna@example.com commit -q -m "feat: add csv export helper"

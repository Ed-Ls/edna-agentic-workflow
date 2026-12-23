---
name: start-branch
description: Starts a fresh feature branch off an up-to-date default branch, never directly on main, before any code is written. Run it at the start of a build or prototype session.
argument-hint: "[--prefix feat|fix|proto|chore] short description of the work"
disable-model-invocation: true
---

# Start branch

Five seconds now, versus untangling a commit on `main` later.

## Steps

1. **Check where you are.** `git status` and the current branch.
2. **Already on a feature branch for this work?** Stay there. Done.
3. **Uncommitted changes that aren't yours to move?** Stop and ask. Never stash, reset or discard someone's work to make room.
4. **Otherwise**, run the script with a short description of the work:

   ```bash
   scripts/start-branch.sh "add empty state to the orders page"
   ```

   It fetches, updates the default branch, creates `<prefix>/<slug>` from it, and prints the guardrails. Prefix defaults to `feat`; pass `--prefix fix` (or `proto`, `chore`...) to change it.

5. **Say which branch you're on** in one line, then start working.

## Rules

- Never commit or push on the default branch. If the project has the Edna settings template, a hook enforces it anyway.
- Don't push the new branch unless asked. Creating it locally is enough.
- If the script isn't usable (no remote, unusual setup), do the same steps by hand and say so.

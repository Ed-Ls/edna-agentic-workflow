---
name: create-pr
description: Opens a GitHub pull request for the current branch - runs `code-review` on the diff first, then writes a Conventional Commit title and a body any approver can read, technical or not. Use when someone says "open a PR", "create a pull request", "ship this", "ready for review", or otherwise signals the change is done.
---

# Create PR

A PR description is for the person approving it at 6pm on a Friday. Plain "what and why" on top, details below.

## Steps

1. **Check the branch.** Not the default branch. Commits exist. Nothing uncommitted that should be in the PR (ask if unsure).
2. **Review first.** Run the `code-review` skill on the branch diff.
   - 🔴 findings → stop, show them, offer to fix. No PR on a known bug.
   - 🟡 findings → show them, ask whether to fix now or ship and note them.
3. **Push** the branch if it isn't on the remote yet. Only after the user has asked to ship: a PR request counts as that.
4. **Write the title**: Conventional Commit format, `<type>(<scope>): <what changes>`, lowercase, imperative, under ~70 chars. Types: `feat`, `fix`, `refactor`, `perf`, `docs`, `test`, `chore`, `ci`.
5. **Write the body.** Use the repo's `.github/pull_request_template.md` if it exists; otherwise:

   ```markdown
   ## What & why
   Two or three plain sentences. What changes for the user or the team, and why now.

   ## How
   The approach in a few bullets. Mention any decision a reviewer might question.

   ## Verify
   - [ ] Concrete steps to check it works (URL, action, expected result).

   ## Notes
   Follow-ups, known limits, protected zones touched, links (PRD, plan, ticket).
   ```

6. **Open it** with `gh pr create --title "..." --body "..."`. Draft if the user said it's not ready.
7. **Hand back** the PR URL, nothing else.

## Rules

- Never merge. Never push to the default branch.
- No AI-generated fluff in the body: no "This PR introduces a comprehensive...". Say what it does.
- If the diff touches a protected zone (see `.github/CODEOWNERS`), say so in Notes.
- Link the PRD and plan when they exist.

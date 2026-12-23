---
name: code-review
description: Reviews a diff, branch, PR or file against the project's own rules (CLAUDE.md and the docs it points to) plus a generic clean-code base - naming, typing, structure, error handling, logging, accessibility, tests, commits. Use when asked for a code review, a quality check, "review this", "is this ready", and always before opening a PR (chained from `create-pr`).
---

# Code review

Review like the senior engineer who will maintain this in a year. The project's rules come first; this file is the fallback for what they don't cover.

## Scope

- Default target: the current branch vs the default branch (`git diff <default>...HEAD`). Otherwise what the user names: a PR, a file, a folder.
- Read `CLAUDE.md` and the docs it points to **before** reading the diff. Every finding that comes from a project rule cites it.
- Read around the diff when needed: the caller, the neighbour component, the existing pattern. A diff alone lies by omission.

## How to deliver it

Group findings by severity, most severe first:

- 🔴 **Must fix**: bug, security issue, broken project rule, data leak.
- 🟡 **Should fix**: maintainability, a missed existing pattern, a confusing name.
- 🟢 **Nit**: style, optional polish. Keep it short.

Each finding: `file:line`, what's wrong, why it matters, the fix. For a bug, the concrete input or state that triggers it.

End with a verdict: ✅ ready / ⚠️ needs work / 🚫 blocking issues.

Never report what lint, the formatter or the type checker already catch. If nothing is worth saying, say "✅ ready" and stop. A short review is a good review.

## The generic base

### Clean code and KISS
- Does the simplest thing that works. No abstraction with a single consumer, no "for later" options.
- No dead code, no commented-out code, no leftover debug output.
- Duplication tolerated up to 2-3 occurrences; past that, factorize.
- Comments explain *why*, only when the code can't. Explainer comments on obvious code are noise.

### Size
- A file or component doing several jobs gets split. Several hundred lines is a smell, not a rule.
- Long functions with deep nesting → early returns, extracted helpers.

### Naming
- Names say what, not how. No `data`, `info`, `temp`, `handleStuff`.
- Booleans read as questions: `isOpen`, `hasAccess`.
- File and folder naming follows the project convention exactly.

### Typing
- No escape hatches (`any`, unchecked casts, ignored errors) without a reason in the PR.
- Types narrow at the boundary (API responses, user input), not deep inside.
- `null` vs `undefined` used consistently with the project's rule.

### Structure
- New code sits where the project's colocation rules say. A shared module with one consumer, or a local file used from two places, is misplaced.
- Imports follow the project's alias rules.

### Error handling
- Every async path has a failure branch the user can see or the logs can tell.
- Errors aren't swallowed. `catch {}` needs a very good reason.
- Loading, empty and error states exist for anything fetched.

### Logging and data
- Uses the project's logger, at the right level.
- No personal data (names, emails, phones, addresses, IPs, tokens) in logs, analytics or client bundles.
- No secret, key or `.env` value in the diff. Ever.

### Accessibility and UI
- Uses design-system components instead of hand-rolled ones.
- Interactive elements are reachable by keyboard and labelled.
- Images have meaningful `alt` (or empty when decorative).

### Tests
- Sensitive logic (state machines, auth, money, parsing) comes with a test. See `testing-conventions`.

### Boy Scout rule
- Small, safe cleanups near the change are welcome. Big unrelated refactors belong in their own PR.

### Commits (when reviewing a PR)
- Conventional Commit messages, one intent per commit, no "wip" or "fix fix" left in history.

## Rules

- Never change code during a review unless asked. Review first, then offer to fix.
- If a rule can't be checked here (generated files missing, no access to the design system source), say what you skipped.

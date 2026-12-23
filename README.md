# Edna

*From fuzzy idea to merged PR, one artifact at a time.*

![Edna's flow on a real example: pushback, PRD with four reviewers, plan, branch, code review, PR](docs/assets/edna-flow.gif)

Edna is a Claude Code workflow for developers who are tired of leaving the same review comment twice.

It's not a framework. It's not magic. It's a bunch of markdown files, a few shell scripts and one stubborn rule:

> **Every repeated review comment is either missing knowledge or a rule that should be enforced automatically.**

So Edna fixes things once. The agent rebuilt a component that already exists? That becomes knowledge (a skill, a line in `CLAUDE.md`). It edited a generated file by hand? That becomes a guardrail (a hook that says no). Nobody checks the logs for leaked emails? That becomes a verification (an agent that looks).

AI, but not fancy.

## The flow

```
  idea
   │
   ├─ pushback            "wait, why?" before anyone writes a line
   ▼
  prd ── reviewer panel   product, design, engineering, ops: one merged report
   ▼
  plan                    tracer bullet first: thin, ugly, end to end
   ▼
  /start-branch → build   your CLAUDE.md + stack skills (design, React, i18n)
   ▼
  code-review             against your rules, not Edna's taste
   ▼
  create-pr               reviewed before it opens
   ▼
  CI                      AI review (advisory) + secret scan (blocking) + CODEOWNERS
   ▼
  log-auditor             what production says about it
   ▼
  /session-sweep          what you decided in chat but never wrote down

  security-checklist      any time a key, an access or a prod script shows up
```

Every step works on its own. Take `prd` + `plan` and ignore the rest if that's what you need.

Most skills fire on their own when the moment comes ("write the PRD", "push back on this"). The two with a `/` only run when you type them: switching branches or digging through your sessions is your call, not the model's.

## How much flow?

A typo doesn't need a PRD. Match the ceremony to the risk:

| Change | Flow |
|---|---|
| Typo, copy, style tweak | `/start-branch` → change → `create-pr` |
| Bug fix | `/start-branch` → fix + regression test → `create-pr` |
| Small feature | `prd` (short) → `plan` → build → `create-pr` |
| Feature nobody has questioned yet | `pushback` first, then the whole flow |

If you're unsure, start one row lower. Skipping a step you needed costs more than doing one you didn't.

## What's inside

One plugin, `edna`. Skills are grouped by step in `skills/`:

| | | |
|---|---|---|
| `flow/` | `pushback` | Challenges an idea, one question at a time. Never hands you the conclusion. |
| | `prd` | A short spec with testable acceptance criteria, reviewed by four agents. |
| | `plan` | Tracer-bullet implementation plan: critical path first. |
| `build/` | `/start-branch` | Fresh branch off an up-to-date main, before any code. |
| | `testing-conventions` | What deserves a test, unit vs E2E. Fill in your stack. |
| `review/` | `code-review` | Reviews a diff against your `CLAUDE.md`, plus a clean-code base. |
| | `contract-check` | Does the front agree with the back on that endpoint? |
| | `security-checklist` | Thirty seconds of "are you sure" before keys, access and prod scripts. |
| `ship/` | `create-pr` | Reviews, then opens a PR a non-developer can approve. |
| `learn/` | `/session-sweep` | Finds lessons in your recent sessions and proposes where they belong. |
| | `create-skill` | Scaffolds your own skills, with evals. |
| `stack/` | `design-to-code` | Figma → your design system → code. Verifies every component instead of guessing. |
| | `react-performance` | Waterfalls, bundle size, state, memoization done on purpose. |

Agents in `agents/`: `product-reviewer`, `design-reviewer`, `engineering-reviewer`, `ops-reviewer` (the PRD panel), `log-auditor`, and `i18n-extractor`, which pulls hardcoded copy into translation keys and reuses what exists.

`stack/` is the only stack-aware folder. Not on React? Delete it from your copy, or just ignore it: a skill that never matches never fires.

**Templates**, copy and fill

- `templates/CLAUDE.template.md`: the Edna sections for your `CLAUDE.md`: basic rules, "stop and ask", workflow, what the skills need to know.
- `templates/.claude/`: settings with deny rules for secrets and generated files, plus a hook that blocks commits on main.
- `templates/github/`: protected-zones CODEOWNERS, PR template, AI review and secret scan workflows.
- `templates/hooks/` + `templates/scripts/silent-on-success.sh`: git hooks that stay quiet when all is well.
- `templates/docs/DESIGN-SYSTEM.md`: how to use a design system without inventing components.

## Quickstart

Two ways in. Pick one, not both (you'd get every skill twice):

```bash
# Plugin: updates itself, skills namespaced as edna:prd, /edna:start-branch...
/plugin marketplace add Ed-Ls/edna-agentic-workflow
/plugin install edna@edna

# Copy: editable files in your repo, yours to bend, updated by hand
npx skills@latest add Ed-Ls/edna-agentic-workflow -a claude-code
```

The copy route brings the skills only: copy `agents/` into `.claude/agents/` yourself.

**Read before you install.** This one or any other: a skill is instructions your agent will follow with your permissions. Edna is markdown and four short scripts (`skills/*/*/scripts/`, `scripts/`): ten minutes, and you'll know exactly what your agent will do. A download count or a "safe" badge is not a review.

Then:

1. Run `/init` in your repo, then paste the sections from `templates/CLAUDE.template.md` into the `CLAUDE.md` it created. Everything reads it.
2. Try it: *"Push back on this idea: <your idea>."* Then *"Write the PRD."* Then *"Make the plan."*
3. When you're convinced, add the guardrails and the CI from `templates/`.

Full setup, and how to bend each piece: [docs/adapting.md](docs/adapting.md).

## Read more

- [docs/method.md](docs/method.md): why it works, and "where does a correction go?"
- [docs/prompts.md](docs/prompts.md): copy-paste prompts, for developers and everyone else.
- [examples/expiry-reminders](examples/expiry-reminders): one feature through the whole flow, every artifact included.

## Contributing

Issues and PRs welcome. Keep it generic (no company, and no stack outside `skills/stack/`), keep it short, and add an eval when you touch a skill's description.

## License

MIT.

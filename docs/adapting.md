# Adapting Edna

Edna is a skeleton. You're supposed to bend it. Here's where.

## Install or fork?

- **Install the plugin** when the defaults suit you and you want updates:

  ```
  /plugin marketplace add Ed-Ls/edna-agentic-workflow
  /plugin install edna@edna
  ```

  Skills are then namespaced: `edna:prd`, `/edna:start-branch`...

- **Copy** when you want to change the skills themselves:

  ```bash
  npx skills@latest add Ed-Ls/edna-agentic-workflow -a claude-code
  ```

  It copies the skills into your repo as plain, editable markdown. Agents aren't part of it: copy `agents/*.md` into `.claude/agents/` by hand. Updates are manual too (`npx skills@latest update`).

Pick one per repo. Both at once gives you every skill twice.

## Step 1: write your `CLAUDE.md`

Every skill reads it. This is where Edna learns your stack.

1. Run `/init`: Claude Code writes a `CLAUDE.md` with your stack, commands and structure.
2. Paste the sections from `templates/CLAUDE.template.md` into it.
3. Fill the `<placeholders>` of "Read by Edna skills": design system, i18n, generated files, where specs live.
4. Keep the generic sections or rewrite them. Delete what doesn't apply. Keep it short: link to docs for anything longer than a screen.

## Step 2: add the guardrails

- `templates/.claude/settings.json` → `.claude/settings.json`. Replace the deny paths with your generated files.
- `templates/.claude/hooks/block-default-branch.sh` → `.claude/hooks/`, `chmod +x`. Needs `jq`.
- `templates/scripts/silent-on-success.sh` → `scripts/`, then wrap your git hooks with it (see `templates/hooks/`).

## Step 3: CI

Copy `templates/github/` into `.github/`.

- **`CODEOWNERS`**: list your protected zones and owners, then turn on "Require review from Code Owners" in branch protection.
- **`pull_request_template.md`**: adjust the checklist.
- **`workflows/secret-scan.yml`**: works as is. Make it a required status check.
- **`workflows/ai-review.yml`**:
  - Add an `ANTHROPIC_API_KEY` repository secret (or switch to `claude_code_oauth_token` with a `CLAUDE_CODE_OAUTH_TOKEN` secret).
  - Pin a model id in `--model`.
  - Create an `ai-review` label to trigger a review on demand.
  - To use the `code-review` skill in CI, the skill must be in the repo (`.claude/skills/code-review/`): CI doesn't see plugins installed on your laptop. Without it, the review falls back to `CLAUDE.md`.
  - The default branch is `main` in both workflows; change it if yours isn't.

## Step 4: tune the skills

What to look at in each skill when forking:

| Skill | Usually adapted |
|---|---|
| `prd` | Sections (drop "Screens" for a backend team, add "Migration" for a data team), where PRDs are stored |
| `plan` | Where plans are stored, step granularity |
| `code-review` | The generic base: remove what your `CLAUDE.md` already covers, add your recurring review comments |
| `testing-conventions` | The `<placeholders>`: runners, commands, folders |
| `create-pr` | Title convention, body template |
| `start-branch` | Branch prefixes. Manual (`disable-model-invocation: true`), like `session-sweep`: remove that line if you want it to fire on its own |
| `contract-check` | Where the backend and frontend live (better: say it in `CLAUDE.md`) |
| `log-auditor` | Its tool list: add your observability provider's **read-only** MCP tools |
| `design-to-code` | Your WIP marker convention, manifest location. Fill `templates/docs/DESIGN-SYSTEM.md` |
| `i18n-extractor` | Nothing in the agent itself: it reads the convention from `CLAUDE.md`. Copy `scripts/check-translation-file.py` into your `scripts/` (optional: the agent falls back to the plugin's copy), and pass `--key-pattern` if your keys don't look like `feature.section.kebab-key` |

## Step 5: your own skills

- New skill: ask for it (`create-skill` scaffolds it, with evals).
- In a fork of Edna: put it in the right `skills/<category>/`. A new category needs a line in the `skills` list of `.claude-plugin/plugin.json`, or the plugin won't see it. Check with `claude plugin validate .`.
- Stack-specific skills (a backend framework, another design tool) go in `skills/stack/`.

## Evals

`evals/` holds the cases for `claude plugin eval`: prompts that must trigger a skill or agent, near-misses that must not. Manual skills have no trigger cases: they can't fire on their own.

```bash
claude plugin eval . --runs 1                   # quick local check
claude plugin eval . --threshold 0.8 --json results.json
```

A few cases need a git fixture (a branch with a commit to open a PR for). They ship a `fixture.sh`, which only runs with `--scaffold`: read it first, it executes on your machine.

Every run is real model calls: use `--runs 1` or `--case <glob>` while iterating. When you change a skill's description, run its evals: the description is what decides whether the skill fires at all.

# Edna

This repo is Edna: a Claude Code workflow shipped as one plugin (the repo root), plus templates and docs. Read [docs/method.md](docs/method.md) for the why.

## Layout

- `.claude-plugin/`: `plugin.json` (lists the skill category folders in `skills`) and `marketplace.json`.
- `skills/<category>/<name>/SKILL.md`: categories `flow`, `build`, `review`, `ship`, `learn`, `stack`.
- `agents/`, `scripts/` (shipped with the plugin), `evals/` (`claude plugin eval` cases).
- `templates/`: files people copy into their own repo. Not instructions for this repo.
- `docs/`, `examples/`: for readers.

## Rules

- **Generic.** No company, product, internal tool or person name. Only `skills/stack/` may name a framework or tool.
- **Voice.** Light, concrete, a bit playful. AI, but not fancy: no hype words, no emoji walls.
- **English** everywhere.
- **Short.** A skill stays under ~200 lines; longer material goes in `references/`.
- **KISS.** Markdown and small scripts. No build step, no config schema.

## When you change...

- **A skill or agent description**: add or update its eval cases in `evals/` (a must-trigger, and a near-miss for skills). The four reviewers are covered through `prd`. Manual skills (`disable-model-invocation: true`) have no trigger cases.
- **A frontmatter**: it must parse as YAML. Quote values containing `: `.
- **A category folder**: add or remove it in the `skills` list of `.claude-plugin/plugin.json`, or the plugin won't see it.
- **A script**: keep it executable, runnable on macOS and Linux, test it on throwaway data.
- **The plugin or the marketplace**: run `claude plugin validate .`.
- **Anything**: the README, `docs/adapting.md` and the example must still match.

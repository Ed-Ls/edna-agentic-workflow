---
name: create-skill
description: Scaffolds a new Claude Code skill - a SKILL.md with a frontmatter description that actually triggers, progressive disclosure, optional bundled scripts and references, project or user scope, and eval cases to prove it fires. Use when someone says "create a skill", "write a skill", "turn this into a skill", "scaffold a skill", or keeps repeating the same multi-step instructions to the agent.
---

# Create skill

You explained the same procedure to the agent for the third time. That's a skill asking to be born.

## 1. Is it really a skill?

Check the home first (same table as `session-sweep`):

- A preference → memory. A project rule → `CLAUDE.md`. A rule that must never break → a hook or CI.
- A **skill** is reusable know-how: a procedure with steps, judgment, maybe a script, invoked when a situation shows up.

If it's not a skill, say where it goes instead and stop.

## 2. Where does it live?

- **Project** (`.claude/skills/<name>/`): specific to this repo, shared through git.
- **User** (`~/.claude/skills/<name>/`): your personal habits, across repos.
- **Plugin** (`skills/<name>/`, or a category folder listed in the plugin's `skills` field): meant to be installed by others.

## 3. Write the frontmatter first

The description is the only thing the model sees before deciding to load the skill. It does all the triggering work.

```yaml
---
name: kebab-case-name
description: <What it does, in one sentence>. <What it produces>. Use when <situations>, when someone says "<phrase>", "<phrase>", or <signal>.
---
```

- Name the **trigger phrases** people actually type.
- Say what it's **not** for if a neighbour skill is close.
- Under ~1024 characters. Specific beats clever.

## 4. Write the body

- **Open with one line of why**: the problem this skill exists to prevent.
- **Steps**, numbered, imperative. What to read first, what to do, what to produce.
- **Output format** as a literal template when there is an artifact.
- **Rules**: the few things that must never happen.
- **Keep it under ~200 lines.** Move long references to `references/<topic>.md` and say when to read them (progressive disclosure: the model loads them only when needed).
- **Scripts** go in `scripts/`, are executable, take arguments, fail loudly, and are referenced by relative path from the skill.
- **No project names or secrets** if the skill is meant to be shared.
- **Who triggers it?** A skill the model shouldn't start on its own initiative (switches branches, deploys, burns tokens) gets `disable-model-invocation: true`: it only runs when typed as `/name`. Careful: if people ask for the result in plain words ("open a PR"), the model does it anyway, just without your skill. Keep those automatic.

## 5. Prove it triggers

Manual skills (`disable-model-invocation: true`) skip this: they can't fire on their own.

Add eval cases (for plugins, `evals/<case>/` with `claude plugin eval`):

- 2-3 prompts that **must** trigger it: a `tool_used` grader on `Skill` matching the skill name.
- 1-2 near-miss prompts that **must not**: same grader with `min: 0`, `max: 0`, `arm: both`.

No evals available? At least try the trigger phrases in a fresh session and check the skill loads.

## 6. Hand back

The file tree, the description, and how to try it.

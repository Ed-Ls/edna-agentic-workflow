---
name: session-sweep
description: Scans your recent local Claude Code sessions for decisions, corrections and fixes that were made in conversation but never written down, and proposes where each one belongs (memory, CLAUDE.md, a skill, a hook, an agent). Report only, never edits. Worth running at the end of a busy week.
argument-hint: "[repo names, space-separated; default: current repo] [days:N, default 7]"
allowed-tools: [Read, Bash, Grep, Glob]
disable-model-invocation: true
---

# Session sweep

You corrected the agent three times this week about the same thing. Each time it said "you're right!" and then forgot. This skill finds those moments and proposes a home for each, so the fourth time never happens.

## Scope and limits

- **This machine only.** Reads `~/.claude/projects/`. Sessions run elsewhere aren't there. Say so in the report.
- **Top-level transcripts only.** Subagent transcripts are skipped. Say so too.
- **Spoken turns only.** The extract script drops tool calls and tool output, so file contents and command output (where secrets and personal data tend to hide) never enter the read.
- **Needs `jq`.**
- **No personal data in the report.** Paraphrase the pattern. If a finding can't be separated from a specific person's data, drop it and note that one was skipped.

## Steps

1. **Scope.** Repos: the arguments, or the current repo's folder name. Window: `days:N`, default 7.
2. **Discover.** For each repo: `scripts/discover-sessions.sh <repo> <days>`. Prints `path<TAB>mtime<TAB>bytes`, newest first. No output → note "no sessions found for <repo>", don't silently skip.
3. **Extract.** For each session: `scripts/extract-text-turns.sh <path>`. If it exits non-zero, the read is partial: say so for that session.
4. **Hunt for signals** in the user's turns especially:
   - Corrections: "no", "actually", "don't", "stop", "I said", "again", "we never..."
   - Decisions: "let's go with", "we decided", "from now on", "always", "never".
   - Discoveries: a gotcha, a workaround, a "so that's why it broke".
   - Repeats: the same correction in two or more sessions is the strongest signal.
5. **Check it's not already written.** Grep `CLAUDE.md`, the docs, the skills, the memory files. Already documented → drop it (or note it's documented but ignored, which is a different problem).
6. **Route each finding** with the table below.

## Where does a correction go?

| The finding is... | Its home |
|---|---|
| A personal preference ("I like short replies") | Memory |
| A rule of this project ("we use `null`, not `undefined`") | `CLAUDE.md` or the doc it points to |
| Reusable know-how, a multi-step procedure | A skill (new or existing) |
| A rule that must never be broken | A guardrail: hook, deny rule, CI check |
| Something someone should look at regularly | An agent (read-only audit) |
| A one-off, true only for that task | Nowhere. Let it go |

## Report

```markdown
## Session sweep: <repos> · last <N> days

Coverage: <n> sessions read (<n> partial). Local machine, top-level transcripts only.

### Proposals
1. **<the finding, one line>** (seen <n>×, <dates>)
   → **<home>**: `<file>`. Proposed text: "<one or two lines>"

### Already documented but ignored
- <rule> in `<file>`: <why the agent probably missed it>

### Skipped
- <n> findings dropped (personal data, one-offs).
```

Order by strength: repeated corrections first. Then stop. Writing any of it down is a separate request.

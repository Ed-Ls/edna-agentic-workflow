# The method

Edna is not clever. Edna just doesn't forget. That's the whole trick, and it's on purpose.

## The problem

An agent opens a pull request. It has rebuilt a button that already exists in the design system, hardcoded a string that should be a translation key, and edited a generated file by hand. You leave the same review comment you left last week. The agent says "you're absolutely right!", fixes it, and two days later a fresh session does it again.

A junior engineer learns after one review. An agent starts every session from zero.

## The rule

> Every repeated review comment is either missing knowledge or a rule that should be enforced automatically.

So you never fix the same thing twice. The second time it comes up, it gets a home, and it stops coming up.

## Three answers

Everything in this repo is one of three answers to that rule.

### 1. Knowledge

What a senior engineer knows and nobody wrote down: which component to use, how keys are named, what "ready for review" means here. Packaged so the agent can pick it up when it needs it.

- `CLAUDE.md`: the project's rules, short, pointing to docs.
- Docs: the longer stuff, read on demand.
- Skills: procedures with judgment (`prd`, `plan`, `code-review`, `design-to-code`...).

### 2. Guardrails

Some mistakes don't need an explanation. They need to become impossible.

- A hook that refuses `git commit` on the default branch.
- Deny rules on generated files and secrets.
- A secret scan that blocks the PR, whoever opened it.
- CODEOWNERS on the parts where a mistake is expensive.

Guardrails beat instructions: an instruction is a suggestion the model weighs against everything else in its context. A hook is a wall.

### 3. Verification

Agents are as good at looking as they are at writing. Some things only go wrong if nobody checks.

- Reviewers that read a spec from four seats before anyone builds it.
- An AI review on every PR, advisory, bugs first.
- A log auditor that looks at production for leaks and recurring errors.
- `session-sweep`, which looks at your own sessions for lessons that never got written down.

None of them fix anything on their own. They surface; a human decides.

## Principles

1. **Fix it once.** See above.
2. **Spec before code.** A build starts from a written artifact. Writing it is where most bad ideas die, which is cheap.
3. **One artifact per step.** PRD → plan → diff → PR. Each skill reads the previous one and writes the next. No step depends on what someone remembers from a chat.
4. **Verify, don't assume.** Never guess a prop, an API or an endpoint shape. Read the source. Say what you read. "I couldn't check X" is a perfectly good sentence.
5. **The AI drafts, the human decides.** Nothing merges, posts or deploys on its own.
6. **Stop and ask when the request fights the architecture.** Name the tension, offer clean options (including changing the UX), wait.
7. **Review against the project's own rules.** Reviews read `CLAUDE.md`. They don't bring their own taste.
8. **Write conventions once.** Docs point to the source of truth; skills point to docs. Humans and agents read the same files.
9. **Review effort where it matters.** Mandatory human review on protected zones only. Everything else ships on a normal PR.
10. **Generic by default, stack in one place.** Only `skills/stack/` knows about a framework or a tool. Everything else reads your stack from `CLAUDE.md`.
11. **KISS.** Markdown and a few shell scripts. If Edna ever needs a config schema, something went wrong.

## Where does a correction go?

You just corrected the agent. Before moving on, give the correction a home:

| The correction is... | Its home | Example |
|---|---|---|
| A personal preference | Memory | "Answer me in French." |
| A rule of this project | `CLAUDE.md` or the doc it points to | "We use `null`, not `undefined`, for empty values." |
| Reusable know-how, a procedure | A skill | "How we turn a Figma frame into code." |
| A rule that must never break | A guardrail: hook, deny rule, CI | "Never edit the translation files by hand." |
| Something to check regularly | An agent | "Look for personal data in the logs." |
| True only for this one task | Nowhere | "Use the blue variant on this page." |

Rules of thumb:

- **Second time = write it down.** First time can be a fluke.
- **If it's in `CLAUDE.md` and still ignored**, it's a guardrail candidate.
- **If `CLAUDE.md` is getting long**, move detail into docs or a skill and leave a pointer.
- **`session-sweep`** uses this exact table to propose homes for what it finds.

## What changes when it works

Nothing spectacular, which is the point. Reviews get boring. The same comments stop coming back. PRs look the same whoever, or whatever, opened them. And trying a new agent or workflow gets cheap, because the conventions live in files, not in one senior engineer's head.

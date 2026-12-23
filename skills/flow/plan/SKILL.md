---
name: plan
description: Turns a PRD or a build-ready spec into a tracer-bullet implementation plan - the thinnest end-to-end slice that proves the architecture holds, then the fill-in, files to touch and blockers. Not an exhaustive task list. Use when someone has a spec and asks "make the plan", "where do I start", "break this down", "plan the build", "tracer bullets". Comes after `prd`, last step before building.
---

# Plan: tracer bullets

A tracer bullet is the thinnest slice that goes through every layer for real: UI → API → data → back. Ugly, minimal, but working end to end. It proves the architecture before you spend days polishing one layer that turns out not to fit the next.

## Before you start

1. **Read the PRD.** If there's none, or its acceptance criteria aren't testable, say so and suggest `prd` first. Planning on sand is a waste of both your times.
2. **Read the code it touches.** Follow the real paths: where routes live, how the API layer is called, where state is kept, what patterns neighbours use. `CLAUDE.md` says where things go; the code says how they're actually done.
3. **Find the riskiest unknown.** A new endpoint, a third party, a migration, a gnarly state. The tracer bullet goes through it first.

## Principles

- **End to end beats layer by layer.** One working path through every layer > three perfect layers that never met.
- **Risk first.** If something can kill the feature, the tracer bullet hits it on day one.
- **Real, not mocked.** Mock only what's genuinely unavailable (backend not built yet), and say so.
- **Small steps that each leave the app working.** Each step is a commit someone could review alone.
- **Follow the repo.** Use existing patterns and folders. A plan that invents a new structure must say why.

## Format

Write it next to the PRD (`docs/prd/<feature-slug>.plan.md`, or where `CLAUDE.md` says):

```markdown
# Plan: <Feature>

PRD: <link> · Date: <YYYY-MM-DD>

## Tracer bullet (critical path)
The thinnest slice that crosses every layer.
1. <step>: <what>, in <file/folder>. Done when <observable check>.
2. ...
Proves: <what this slice demonstrates about the architecture>.

## Fill-in (after the tracer bullet)
Ordered by value. Each item maps to acceptance criteria from the PRD.
- <step> → AC <n>

## Files to create / modify
- `path/to/file`: create / modify, why.

## Tests
What gets a unit test, what gets an E2E, per `testing-conventions`.

## Blocking dependencies
- <dependency> → <who / what unblocks it>

## Out of scope
Reminder of the PRD's non-goals, so nobody "quickly adds" them.
```

## Rules

- **No time estimates** unless asked. Order and size (S/M/L) are enough.
- **No task soup.** If the fill-in list goes past ~10 items, the feature probably wants splitting. Say so.
- **Name real files.** "Update the API layer" is not a step. `src/api/endpoints/orders.ts: add getOrder()` is.
- **Flag what you couldn't verify** (an endpoint you didn't find, a component you're not sure exists).

## After

Next: `/start-branch` (manual), then build the tracer bullet first.

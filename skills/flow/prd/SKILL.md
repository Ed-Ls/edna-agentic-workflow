---
name: prd
description: Writes a lightweight PRD (product requirements document) for a feature, from a rough idea, a pushback recap, a ticket or a doc. Problem, scope, states, data contract, acceptance criteria, non-goals, open questions, then a review by the reviewer panel. Use when someone says "write the PRD", "write the spec", "spec this feature", "formalize this", or wants to build something that has no written spec yet. Feeds the `plan` skill.
---

# PRD

A PRD answers "what are we building, for whom, and how do we know it's done", before anyone asks "how". Short enough to be read, precise enough to be built and tested from.

## Before writing

1. **Find the input.** A `pushback` recap, a ticket, a doc, a message. If there's only a verbal idea, get the problem in one sentence first.
2. **Read the project.** `CLAUDE.md` and the docs it points to: stack, structure, the API layer, the design system, the i18n convention. The PRD speaks the project's language.
3. **Look at what exists.** Search the codebase for similar screens, endpoints, components. "Reuse X" is a better line than "build X".
4. **Ask only what changes the document.** At most 3-5 questions, in one message. Everything else becomes an open question in the PRD.

## Format

Write it to `docs/prd/<feature-slug>.md` (or where `CLAUDE.md` says specs live).

```markdown
# PRD: <Feature>

Status: draft · Owner: <name> · Date: <YYYY-MM-DD>

## 1. Problem
Who has it, what it costs them today, how we know. 3-5 lines.

## 2. Solution
The idea in one paragraph. No implementation detail.

## 3. Stories
- As a <user>, I want <action>, so that <outcome>.

## 4. Scope
Which apps, routes, services, packages are touched.

## 5. Screens and states
Per screen: loading, empty, error, success, permissions. Link designs if any.

## 6. Data contract
Endpoints (method, path), request and response shapes, error cases. Mark what exists vs what must be built.

## 7. Copy
New user-facing text, or "copy TBD by <who>". Follow the project's i18n convention.

## 8. Design system
Components reused, components missing (flag them, don't invent them).

## 9. Acceptance criteria
- [ ] Given <context>, when <action>, then <observable result>.
Each one testable by someone who didn't write it.

## 10. Tracking
Events or metrics that tell us it worked. "None" is a valid answer if said on purpose.

## 11. Non-goals
What this version will not do, said out loud.

## 12. Dependencies
Other teams, backend work, third parties, feature flags.

## 13. Open questions
- <question> → <who can answer>
```

## Rules

- **Problem first.** If section 1 is weak, stop and say so. A beautiful section 5 won't save it.
- **Testable or it doesn't count.** "Fast", "intuitive", "robust" are not acceptance criteria.
- **Never invent an API.** Unknown endpoint shape → open question, not a guess.
- **Drop sections that don't apply** (a backend-only change has no screens). Don't pad.
- **Short.** One to three pages. A long PRD is a plan in disguise.

## Review

Once the draft is written, run the reviewer panel: launch the `product-reviewer`, `design-reviewer`, `engineering-reviewer` and `ops-reviewer` agents (`edna:` prefix when installed as a plugin) **in parallel** on the PRD file. Skip a reviewer only if its lens obviously doesn't apply (no UI → no design review), and say so.

Merge their output into **one** report in the conversation, not four:

```markdown
## Review: <Feature>

**Blocking**: issues that must be fixed before planning (with the reviewer who raised them).
**Worth fixing**: real improvements.
**Noted**: minor points, one line each.
**Conflicts**: where reviewers disagree, both sides in one line each. The owner decides.
```

Then offer to apply the fixes. Don't apply them silently.

## After

When the PRD is accepted, the next step is the `plan` skill.

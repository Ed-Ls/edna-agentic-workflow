---
tags: [trigger]
allowed_tools: [Read, Glob, Grep, Skill]
max_turns: 4
---
Here's the PRD, make the plan.

# PRD: CSV export
Problem: users can't get their data out. Solution: an "Export CSV" button on the settings page that downloads all their items.
Acceptance criteria:
- Given a user with items, when they click Export, then a CSV with one row per item downloads.
- Given a user with no items, when they click Export, then the CSV has only the header row.
Non-goals: other formats, scheduled exports.

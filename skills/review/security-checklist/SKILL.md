---
name: security-checklist
description: A quick security gut-check before granting or requesting access, creating or sharing an API key or secret, writing a script that touches production, wiring a new integration, installing a third-party skill, plugin or MCP server, or sending personal data to a new third party. Names the risk and a narrower alternative, then the human decides. Use when someone asks for a role or permission bump, wants a key, is about to script against prod, adds an integration, wants to install a skill or plugin from a directory - and whenever you are about to propose one of those yourself.
---

# Security checklist

Not a blocker, not a lecture. A thirty-second pause before the kind of shortcut that's fine 99 times and very not fine the 100th.

## When it applies

- Granting or requesting access: a role, an admin seat, a token scope.
- Creating, sharing or storing a key, token or password.
- A script, query or migration that runs against production.
- A new integration, webhook or third-party tool.
- Installing a third-party skill, plugin or MCP server: it's instructions and code your agent will run with your permissions.
- Personal data (names, emails, phones, addresses, IPs) leaving the system it lives in.
- **You, the AI, about to suggest any of the above.** Run this before saying it out loud.

## The checklist

1. **Least privilege.** Is this the narrowest access that does the job? Read before write, one project before the whole org, a sandbox before production, an expiry date before "forever".
2. **Keys stay out of the open.** Not in code, not in a prompt, not in a chat message, not in a committed file. They live in the secret manager / CI secrets / environment. A key that already leaked gets rotated, not just deleted from the file (git remembers).
3. **Something reviewed already does this?** An existing tool, endpoint or script that's been through review beats a new one-off, even a nice one.
4. **Production is not a playground.** Dry-run first, scope with a `WHERE`, run on a copy or staging, have a rollback. Read-only first if you're just looking.
5. **Personal data travels light.** Send IDs and aggregates, not names and emails. A new third party receiving personal data needs a legal basis and a data processing agreement, not just an API key.
6. **Someone else looks.** Anything touching auth, payments, personal data or infra gets a second pair of human eyes.
7. **Read what you install.** A skill, plugin or MCP server is instructions and code your agent will follow with your permissions. Read every `SKILL.md` and every script it ships, and look for "run this first" steps that download or execute something. Pin a version or a commit. A download count, a trending list or a "safe" badge is not a review.

## How to answer

Keep it short:

```markdown
**Risk**: <what could go wrong, concretely, in one or two lines>
**Narrower path**: <the smaller-scope alternative>
**Your call**: <the decision the human has to make>
```

Then let them decide. If they go ahead with the wider option, that's their call; don't repeat the warning.

## Backstop

This checklist relies on people remembering. The `secret-scan` CI workflow (see `templates/github/workflows/secret-scan.yml` in the Edna repo) doesn't: it blocks any PR that commits a secret, whoever or whatever opened it.

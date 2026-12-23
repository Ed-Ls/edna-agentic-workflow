# Example: expiry reminders

One feature, walked through the whole Edna flow. The project is fictional: **Shelfie**, a small web app where people track what's in their kitchen cupboards.

The idea that started it, typed in a chat on a Tuesday:

> "We should send people a notification when their food is about to expire."

What each step produced:

| Step | Skill / agent | Artifact |
|---|---|---|
| 1 | `pushback` | [01-pushback.md](01-pushback.md): the idea got smaller and better |
| 2 | `prd` | [02-prd.md](02-prd.md): what we build, how we know it's done |
| 3 | reviewer panel | [03-prd-review.md](03-prd-review.md): four seats, one merged report |
| 4 | `plan` | [04-plan.md](04-plan.md): tracer bullet first |
| 5 | `create-pr` | [05-pr.md](05-pr.md): the PR description for the tracer bullet |

Things worth noticing:

- `pushback` killed push notifications in favour of an in-app list and a weekly email. Cheaper, and nobody had asked for push.
- The review caught that "expires in 3 days" means nothing without a time zone.
- The tracer bullet is ugly on purpose: one item, one rule, one email, end to end.

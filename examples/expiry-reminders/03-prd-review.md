# Review: Expiry reminders

*Merged report from the four reviewer agents, on the first draft of the PRD. Fixes were applied before the PRD was accepted.*

**Blocking**
- **Time zones** (engineering): "expires in 3 days" was computed server-side in UTC. A user in Auckland would see items flip a day early. → Calendar dates in the user's time zone, written into the data contract (§6).
- **Email consent** (ops): the draft sent the weekly email to everyone. `users.weekly_email` exists and defaults to off. → Opt-in only, with a criterion for opted-out users (§9).

**Worth fixing**
- **Empty state** (design): the home block had no empty state, so the "Use soon" area would just vanish for 69% of users. → Empty state with a link to add dates (§5).
- **Success metric** (product): "users find it useful" isn't measurable. → Date coverage and support volume at 8 weeks (§10).
- **Error isolation** (engineering): a failing `/items/expiring` shouldn't break the home. → Block hidden on error (§5).

**Noted**
- The quick picker should be reachable by keyboard and labelled for screen readers (design).
- Support needs a one-liner on how the email schedule works (ops).
- Five items max on the home is a guess, fine for v1 (product).

**Conflicts**
- Product wanted the email even with zero items ("nudge"). Ops worried about unsubscribes. → Owner decided: no email when empty.

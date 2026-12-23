# PRD: Expiry reminders

Status: accepted · Owner: Sam (product) · Date: 2026-11-04

## 1. Problem
Users forget about food until it's gone bad. Support gets about a dozen "I forgot about it" messages a month, and reducing waste is the reason people use Shelfie. Today only 31% of items have an expiry date, because entering one is tedious.

## 2. Solution
Make expiry dates quick to enter, show a "Use soon" list on the home screen, and send one weekly email listing what expires in the next 7 days.

## 3. Stories
- As a user, I want to set an expiry date in one tap, so that I actually do it.
- As a user, I want to see what to use soon when I open the app, so that I cook it first.
- As a user, I want a weekly email of what's expiring, so that I plan meals before shopping.

## 4. Scope
- Web app: item form, home screen.
- API: items endpoints, new `GET /items/expiring`.
- Worker: new weekly email job.

## 5. Screens and states
**Item form**: quick picker (3 days, 1 week, 1 month, custom date). Existing date field stays for "custom".
**Home, "Use soon" block**:
- Loading: skeleton of 3 rows.
- Empty: "Nothing expiring this week" + link to add dates.
- Error: block hidden, error logged. The rest of the home works.
- Success: up to 5 items, soonest first, "See all" if more.

## 6. Data contract
- `GET /items/expiring?within_days=7` → `{ items: [{ id, name, expires_on (YYYY-MM-DD), days_left }] }`. **New.**
- `PATCH /items/:id` accepts `expires_on`. **Exists.**
- Dates are calendar dates in the user's time zone (`users.time_zone`, exists).

## 7. Copy
New strings for the picker, the home block and the email. Final copy by Ana (content) before the fill-in.

## 8. Design system
Reuses `List`, `Tag` (for "2 days left"), `SegmentedControl` for the picker. Nothing new.

## 9. Acceptance criteria
- [ ] Given an item without a date, when the user taps "1 week", then `expires_on` is today + 7 days in their time zone.
- [ ] Given 6 items expiring within 7 days, when the home loads, then 5 are shown soonest first, with "See all".
- [ ] Given no item expiring within 7 days, when the home loads, then the empty state shows.
- [ ] Given an opted-in user with expiring items, when the weekly job runs on Sunday 9:00 their time, then they get one email listing them.
- [ ] Given a user with no expiring items, when the job runs, then no email is sent.
- [ ] Given an opted-out user, when the job runs, then no email is sent.

## 10. Tracking
- `expiry_quick_pick_used` (which option).
- `use_soon_item_opened`.
- Weekly email open and click rate (email provider dashboard).
Success at 8 weeks: date coverage above 60%, "forgot" support messages halved.

## 11. Non-goals
- Push notifications.
- Per-category expiry rules.
- Recipe suggestions from expiring items.

## 12. Dependencies
- Email provider template (exists, needs a new layout).
- Opt-in field: `users.weekly_email` exists, default off.

## 13. Open questions
- Should the email go out with zero items, as a nudge? → Sam. *(Decided: no.)*

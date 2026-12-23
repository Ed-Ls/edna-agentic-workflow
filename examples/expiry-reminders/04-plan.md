# Plan: Expiry reminders

PRD: [02-prd.md](02-prd.md) · Date: 2026-11-05

## Tracer bullet (critical path)
One item, one fixed rule, one email, end to end. No picker, no styling.

1. **API**: `GET /items/expiring?within_days=7` in `api/items/expiring.go`, using `users.time_zone`. Done when a test with an Auckland user returns the right item. (M)
2. **Web**: `getExpiringItems()` in `web/src/api/endpoints/items.ts`, rendered as a plain list in `web/src/app/home/_components/UseSoon.tsx`. Done when the home shows a seeded item. (S)
3. **Worker**: `jobs/weekly-expiry-email.ts`, sending to opted-in users only, plain-text email. Done when a local run sends one email to a test inbox. (M)

Proves: the time-zone rule holds across API, UI and the job, and the email pipeline works with the opt-in.

## Fill-in (after the tracer bullet)
1. Quick date picker in the item form → AC 1 (S)
2. Home block states: loading, empty, error, "See all" → AC 2, 3 (S)
3. Job schedule per user time zone (Sunday 9:00 local) → AC 4 (M)
4. Skip users with nothing expiring → AC 5 (S)
5. Email layout with the provider template (S)
6. Tracking events (S)
7. Copy pass with final strings, `i18n-extractor` (S)

## Files to create / modify
- `api/items/expiring.go`: create, the endpoint.
- `api/items/routes.go`: modify, register it.
- `web/src/api/endpoints/items.ts`: modify, add `getExpiringItems`.
- `web/src/app/home/_components/UseSoon.tsx`: create.
- `web/src/app/items/_components/ExpiryPicker.tsx`: create.
- `jobs/weekly-expiry-email.ts`: create.

## Tests
- Unit: date math with time zones (API), the job's recipient selection (opt-in, empty list).
- E2E: none. Not a critical journey yet; the unit tests cover the risky logic.

## Blocking dependencies
- Email layout from design → Kai, needed for fill-in step 5 only.

## Out of scope
Push notifications, per-category rules, recipe suggestions.

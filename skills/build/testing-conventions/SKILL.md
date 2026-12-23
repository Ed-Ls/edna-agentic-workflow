---
name: testing-conventions
description: Testing strategy and conventions - what deserves a test, unit vs end-to-end, where tests live, how they're named. Use when adding, reviewing or discussing tests, when a plan needs a test section, or when someone asks "should I test this" or "how do we test X here".
---

# Testing conventions

Tests are there to let you change code without fear. Not to hit a coverage number, not to prove the framework works.

> **Adapt me.** The strategy below is generic. Fill in the `<placeholders>` for your stack, or point to the project's `CLAUDE.md` / docs if they already say it. If they contradict this file, the project wins.

## The stack

- Unit / integration: `<runner, e.g. Vitest, Jest, pytest, go test>`, run with `<command>`.
- End-to-end: `<runner, e.g. Playwright, Cypress>`, run with `<command>`, against `<local URL or preview>`.

## Unit first, E2E on purpose

- **Unit tests are the default.** Fast, precise, cheap to maintain. Most tests should be here.
- **E2E tests are deliberate.** Only for critical journeys where a break costs real money or trust: sign-up, sign-in, checkout, the one flow the product lives for. A handful, not hundreds.
- **No E2E for what a unit test can prove.** A formatting rule doesn't need a browser.

## What deserves a test

Test the code where a bug is expensive and not obvious:

- **State machines and multi-step flows**: transitions, guards, "can't go back from here".
- **Auth, permissions, security checks**: who can see and do what.
- **Money, dates, quantities**: calculations, rounding, time zones, boundaries.
- **Parsing and mapping of external data**: API responses, imports, user input.
- **A bug that just got fixed**: the regression test that proves it stays fixed.

## What doesn't

- **Cascades of strings or translation keys**: a test that re-types the copy breaks on every wording change and catches nothing.
- **Framework behaviour**: that React renders, that the router routes.
- **Trivial getters, pass-through wrappers, constants.**
- **Implementation details**: internal state, private functions, call counts, when the output already tells the story.

## Writing them

- **Name the behaviour**: `rejects an expired coupon`, not `test coupon 3`.
- **One reason to fail per test.** Arrange, act, assert.
- **Colocate** unit tests next to the code (`<file>.test.<ext>`) unless the project says otherwise. E2E lives in `<e2e folder>`.
- **No real network, no real clock** in unit tests: inject or fake them.
- **Test data is synthetic.** Never real personal data in fixtures, even "just for local".

## When reviewing

Flag sensitive logic (the "deserves a test" list) that ships without a test. Don't flag missing tests on the "doesn't" list.

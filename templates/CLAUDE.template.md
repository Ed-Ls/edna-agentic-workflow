<!--
Edna sections for your CLAUDE.md.
1. Run /init in your repo: it writes the stack, commands and structure.
2. Paste the sections below into the CLAUDE.md it created. Fill the <placeholders>, drop what doesn't apply.
-->

## Basic rules

- **KISS.** The simplest thing that works. No abstraction with one consumer, no options "for later".
- **Self-documenting code.** Comments only for the non-obvious *why*. No explainer comments.
- **No dead code**, no commented-out code, no debug output left behind.
- **Factorize after 2-3 duplications**, not before.
- **Early returns** over nested conditions.
- **Strict typing.** No `any`, no unchecked casts. Infer when obvious, type at the boundaries.
- **`null` for an explicit empty value, `undefined` for a missing key.**
- **Booleans read as questions**: `isOpen`, `hasAccess`.
- **Every CSS class must change the rendering.** No defaults, nothing the component already does, no classes copied from design-tool exports.

## Colocation

- Code used by a single feature lives next to it.
- **Promotion**: move it to a shared folder when a second consumer appears in another feature. Not before.
- **Demotion**: if a shared file ends up with one consumer, move it back down.

## Workflow

- **Spec before build.** A feature starts from a PRD or a plan, not from a verbal idea.
- **Never commit or push on the default branch.** Feature branch + PR, always.
- **Don't commit or push unless asked.**
- **Verify, don't assume.** Never guess a library API, a component prop or an endpoint shape: read the source or the types, and say which one you used.
- **Never add a dependency** without asking first.
- **Never log personal data** (names, emails, phones, addresses, IPs) or secrets.

## Stop and ask

If a request can only be done by working around the framework or the design system, **stop before coding**. Signs:

- Imperative DOM on elements the framework manages (`querySelector`, `style.*`, `classList`).
- Selectors targeting a library's internal classes.
- Hand-rolling a primitive the design system already ships (a dialog, a menu, a tooltip).
- A child reaching into a parent layout (header, sidebar, siblings) to change it.

Then: explain the tension in 2-3 lines, propose 1-2 clean options (lift state, a conditional render, the design-system component, a real route), **including changing the UX itself**, and wait for a decision.

Imperative DOM is fine for third-party non-framework widgets and for scroll / measure calls on your own elements.

## Read by Edna skills

- **Design system**: <name>. How to verify a component: [docs/DESIGN-SYSTEM.md](docs/DESIGN-SYSTEM.md).
- **i18n**: translation call `<e.g. t('key')>` from `<import path>`; keys `<e.g. dotted path mirroring the feature folder, kebab-case segments>`; source locale `<path>`; output folder for new keys `<path>`.
- **Generated files** (never edited by hand): `<path>` ← `<command>`.
- **Specs**: PRDs and plans live in `<docs/prd/>`.
- **Backend / frontend**: `<paths of each side>`, for `contract-check`.
- **Tests**: `<unit runner + command>`, `<e2e runner + command>`.

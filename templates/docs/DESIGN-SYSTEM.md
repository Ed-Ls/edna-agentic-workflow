<!--
Edna template: copy to docs/DESIGN-SYSTEM.md and fill the <placeholders>.
Read by the design-to-code skill and by anyone (human or agent) building UI.
-->

# Design system

We build UI from **<design system name>**. This page is how to use it without guessing.

## What it ships

- **Primitives only** (or: primitives + compositions): <e.g. Button, Input, Card, Dialog, Typography, Tag...>
- **Tokens**: colours, spacing, radii, typography, shadows. Defined in <path or package>.
- **Not in the system**: compositions (forms, tables, page blocks) live in <path>. Check there before building a new one.

## Where to look, in this order

1. **Full source**, if checked out next to this repo at `<../design-system>`: implementation and usage examples (stories, docs). Prefer this.
2. **Published package** in `node_modules/<package>/<path to types>`: always there, types only, no examples.
3. **Figma** through the Figma MCP: the intent, not the API.

They're not equivalent. Say which one you used. If you only had the types, say so.

## Rules

- **Never guess a prop, a variant or a size.** If you can't find it in the source or the types, it doesn't exist.
- **Never hand-roll a primitive** the system already ships (dialog, menu, tooltip, toggle...). Missing a feature? Flag it, don't fork it.
- **Tokens over raw values.** No exact token → nearest token. Raw values only for a visible alignment that truly needs it.
- **Don't override the component's own styles** (borders, radius, colours, typography). If it needs to look different, it probably needs a variant.
- **Every class must change the rendering.**

## Gotchas

<The things that bit you. Keep this list alive: every repeated review comment about the design system ends up here.>

- <e.g. "`Card` already has its own padding: don't add one.">

## Versions

- Pinned at `<version>` in every package that uses it. Upgrade everywhere at once.
- Storybook: <url or "none">. Figma library: <url>.

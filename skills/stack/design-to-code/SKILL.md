---
name: design-to-code
description: Turns a Figma frame into code built from the project's design system - pulls the frame through the Figma MCP, maps each piece to a real design-system component (verified, never guessed), reuses existing patterns before building new ones, and applies the design principles (tokens, layout from intent, minimal classes). Lands as a marked WIP with a component manifest for handoff. Use when someone shares a Figma link and asks to build, prototype, implement or "code up" that design.
---

# Design to code

Figma's generated code is a sketch of the design, not the code you want. This skill reads the design, then builds it again with the bricks you already own.

## 0. Prerequisites

- A Figma MCP server connected (official remote server, or the desktop app's local server). Check it's reachable before promising anything. If not, say so and stop: no MCP, no design context, no guessing from a screenshot alone.
- The project's design-system docs (see `templates/docs/DESIGN-SYSTEM.md` in the Edna repo): where the components live and how to verify them.
- If the Figma MCP ships its own design-to-code skill, load it first: it handles reading the frame. This skill handles what comes after.

## 1. Read the frame

From the Figma URL, get the design context, a screenshot, and the variables (tokens) used. Note the frame's intent in one sentence: "a settings card with a toggle list and a save bar".

## 2. Classify every piece

For each visible element, decide:

- **Primitive**: a design-system component exists for it (button, input, card, dialog, tag, typography...). Use it.
- **Composition**: an assembly of primitives (a pricing card, a filter bar). Build it, or reuse an existing one.
- **Missing**: no component fits and it's not a simple composition. Flag it. Don't hand-roll a lookalike.

## 3. Verify, don't assume

Before using any design-system component:

- Find its real source: the full source with examples if available, otherwise the published types.
- Check the exact props, variants and sizes. **Never invent a prop or a variant** because the Figma layer name suggests it.
- Say which source you used. If only types were available, say so.

## 4. Reuse before you build

Search the codebase for an existing composition that does the same job (same structure, different content). Found one → reuse or extend it. Building a near-duplicate of something that exists is the most common way design systems rot.

## 5. Build with the design principles

- **Tokens over raw values.** Colours, spacing, radii, typography come from the design system's tokens. No exact token for a value → the nearest one. Raw values only when the visual alignment truly needs it, and never computed hacks.
- **Rebuild the layout from intent.** Don't copy generated classes (`relative`, `shrink-0` everywhere, fixed widths from the canvas). Ask what the layout is: a stack, a row, a grid, and write that.
- **Every class must change the rendering.** No defaults, no inherited values, nothing the component already does itself.
- **Responsive and accessible by default.** Mobile first, keyboard reachable, labelled, semantic elements.
- **Follow the project's colocation rules** for where the new files go.

## 6. Land it as a WIP

- Mark the entry component clearly as a prototype (a `WIP` comment or flag, per the project's convention) until a human has reviewed it.
- Write a short **component manifest** in the conversation (or next to the code if the project wants one):

```markdown
## Manifest: <frame name>

Figma: <url>

| Element | Implementation | Status |
|---|---|---|
| Header | `Typography` variant=heading-2 | ✅ primitive |
| Plan card | new `PlanCard` (Card + Tag + Button) | 🆕 composition |
| Usage gauge | none fits | ⚠️ missing, needs design-system work |

Tokens approximated: spacing 18px → `space-4` (16px).
Unverified: <anything you couldn't check>.
```

The manifest is the handoff back to design: what was reused, what was created, what's missing in the system.

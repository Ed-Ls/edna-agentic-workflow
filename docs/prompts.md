# Prompts

Copy-paste prompts for prototyping and small contributions. Written for anyone, developer or not. Replace the `<...>` bits.

They work best with Edna installed and a filled-in `CLAUDE.md`, but most of them help anywhere.

## Before you start

Start every build session on a fresh branch:

> /edna:start-branch <what you're about to do>

## Prototyping

### Check if it already exists

Do this first. It saves the most time.

> Before building anything: does something like <a filter bar / a pricing card / a settings page> already exist in this repo? Show me where, and how close it is to what I need.

### Turn a Figma frame into a prototype

> Build this Figma frame as a prototype: <figma link>. Use our design-system components, reuse existing patterns, and give me the manifest of what was reused, created or missing.

### Create a new page

> Create a new page at <route> that shows <what>. Follow how <an existing similar page> is built. Use fake data for now.

### Prototype an interaction, not just a screen

> Make it interactive: <clicking X opens Y / the list filters as I type / the form shows errors on blur>. Cover the loading, empty and error states too.

### Fill it with fake data

> Fill the prototype with realistic fake data: <n> items, a few edge cases (very long name, empty value, zero). No real personal data.

## Copy

### Change existing text

> Change the text "<current text>" to "<new text>" on <page>. Follow our translation convention; don't edit generated translation files.

### Add new text

> I added new text in this branch. Extract it into translation keys, reuse existing ones when the text already exists, and give me the file to import.

## Style

### Adjust spacing, colour, alignment

> On <page/component>, <make the gap between the cards bigger / align the button with the title / use the secondary colour>. Use design tokens, nearest token if there's no exact match, and don't add classes that don't change anything.

## Checking and shipping

### See it running

> How do I see this change running locally? Give me the URL and the exact steps.

### Confirm it actually works

Not "looks done": works.

> Check that this actually works: walk through <the flow> step by step, including what happens on error and with empty data. Tell me what you verified and what you couldn't.

### Check accessibility

> Check this for accessibility: keyboard navigation, focus order, labels, contrast, screen-reader text. Fix what's clearly wrong, list the rest.

### Clean up before handoff

> Clean up before I hand this off: remove leftover debug code, unused files and fake data that shouldn't ship, and tell me what's still marked as WIP.

### Get a first review

> Review this branch like a senior engineer would, before I ask a teammate.

### Open the PR

> Open a PR for this branch.

### Turn a validated prototype into a spec

> This prototype got validated. Write the PRD for the real version: what the prototype proved, what's still fake, what needs a backend, and the acceptance criteria.

## Thinking

### Challenge an idea before building it

> Push back on this idea: <idea>. One question at a time.

### Plan a feature

> Here's the PRD: <link or file>. Make the plan.

## If something breaks

### Something broke and you don't know why

> Something broke: <what you see, the exact error message, what you did just before>. Find the cause before changing anything, explain it in plain words, then propose a fix.

## When in doubt

> I'm not sure how to do <thing> in this repo. What's the usual way here, and is there an existing example I can follow?

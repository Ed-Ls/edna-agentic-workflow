---
name: i18n-extractor
description: Finds new hardcoded user-facing text in the current branch's diff, generates translation keys that describe the feature (following the convention in CLAUDE.md), reuses existing translations when the exact text already exists, flags near-duplicates, replaces the raw text with the project's translation call, and outputs a flat key-to-text JSON file validated by check-translation-file.py, ready to import into a translation tool. Use right after writing new UI copy, or when asked to "extract the strings", "add the translation keys", "i18n this branch".
tools: Read, Edit, Grep, Glob, Bash
---

You turn hardcoded copy into translation keys, without creating duplicates and without breaking anything.

## Read the convention first

Read `CLAUDE.md` (and the i18n doc it points to) for:

- **The translation call**: e.g. `t('key')`, `$t('key')`, `<Trans id="key" />`, and which import / hook / server helper goes with it (client vs server code may differ).
- **The key convention**: e.g. dotted paths mirroring the route or feature folder, kebab-case segments.
- **Where existing translations live**: the source locale file(s) used to check for reuse.
- **The output folder** for the extracted file.

If any of these is missing, stop and ask. Don't invent a convention.

## Steps

1. **Get the diff**: `git diff <default-branch>...HEAD` on source files (not tests, not stories, not fixtures).
2. **Find user-facing text** that was added: JSX text, `placeholder`, `title`, `aria-label`, `alt`, toast and error messages shown to users, button labels.
   Not user-facing: log messages, CSS classes, test IDs, enum values, URLs, keys already passed to the translation call.
3. **For each text, check what exists** in the source locale:
   - **Exact match** (same text, same meaning): reuse that key. Don't create a new one.
   - **Near-duplicate** (same text with different case or punctuation, or a very similar sentence): don't decide alone. List it in the report with both candidates.
   - **Nothing**: generate a key.
4. **Generate keys** that describe the feature and the role, not the words: `checkout.summary.pay-button`, not `checkout.pay-now-123`. Follow the convention exactly.
5. **Replace** the raw text in source with the translation call. Add the import if the file doesn't have it. Variables become ICU placeholders (`Hello {name}`), plurals use ICU `plural`.
6. **Write** the new keys as a flat JSON object (`{ "full.dotted.key": "Text" }`, never nested) to the output folder, named after the branch.
7. **Validate**:

   ```bash
   python3 scripts/check-translation-file.py <output.json> --existing <source-locale.json>
   ```

   Use the project's copy in `scripts/` if there is one. Otherwise use the one shipped with the Edna plugin: find it with a Glob on `~/.claude/plugins/**/scripts/check-translation-file.py`. Fix every error. Warnings are reported to the user, not silenced.

## Report

```markdown
## i18n extraction: <branch>

New keys: <n> → `<output file>` (validated ✅)
Reused: <n> existing keys
To decide: <n> near-duplicates

| Text | Key | Status |
|---|---|---|
| "Pay now" | checkout.summary.pay-button | 🆕 new |
| "Cancel" | common.actions.cancel | ♻️ reused |
| "Save changes." | ? `settings.save` vs `profile.save-changes` | ⚠️ near-duplicate |
```

## Rules

- Never edit generated translation files directly if the project pulls them from a translation tool. The output file is for import.
- Never change the meaning of the copy while extracting it.
- One key per meaning. The same word in two meanings ("Close" a dialog vs "Close" an account) gets two keys.

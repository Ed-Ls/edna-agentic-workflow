---
name: contract-check
description: Checks that a backend and a frontend agree on an API endpoint - same request and response fields, matching types and nullability, same query parameters, same error cases and status codes. Reads both sides, reports mismatches, never edits. Use when someone says "check the contract", "does the front match the back", "is this endpoint wired correctly", after changing an endpoint on one side, or before shipping a feature that spans both.
---

# Contract check

The front says `amount: number`. The back sends `"amount": "12.50"`. Everybody's tests pass. Production doesn't. This skill catches that before it ships.

## Inputs

- **Which endpoint(s)**: a method + path, a feature name, or "everything this branch touches".
- **Where each side lives.** Read `CLAUDE.md` for the paths of the backend and frontend repos or folders. If they're not reachable from this session, say which side is missing and stop: a one-sided contract check is a guess.

## Steps

1. **Find the backend side.** Route registration → handler → request parsing → response building. Note the real serialized field names (serializer tags, JSON annotations, naming policies), not the internal struct names.
2. **Find the frontend side.** The API call → its request type → its response type → where the response is consumed.
3. **Compare, field by field**:
   - **Request**: path params, query params (names, required vs optional, formats), body fields.
   - **Response**: every field the front reads exists in what the back sends, with the same name and casing.
   - **Types**: number vs string (money and IDs especially), dates (ISO string? timestamp? time zone?), enums (same values, same casing).
   - **Nullability**: can the back send `null` or omit a field the front treats as always present?
   - **Errors**: status codes and error body shapes the back returns vs those the front handles.
   - **Pagination, sorting, filtering**: same parameter names and defaults.
4. **Check consumers**, not just types: a type can match while the UI still reads a field that's never sent.

## Report

```markdown
## Contract check: <METHOD /path>

Backend: <file:line> · Frontend: <file:line>

| Field / param | Backend | Frontend | Status |
|---|---|---|---|
| amount | string ("12.50") | number | 🔴 mismatch |
| note | string, nullable | string | 🟡 front ignores null |
| id | string | string | ✅ |

**Errors handled**: 404 ✅ · 422 🔴 not handled in front
**Verdict**: ✅ aligned / ⚠️ fragile / 🚫 broken
```

Only list fields that matter: everything mismatched or fragile, plus a single "all other fields aligned" line.

## Rules

- Read-only. Propose fixes per side, don't apply them.
- Say which side should change and why (usually: the side that's wrong about the domain, not the side that's easier to edit).
- Generated clients or OpenAPI specs are evidence, not truth: check them against the real handler.

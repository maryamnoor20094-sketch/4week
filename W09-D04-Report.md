# W09-D04 — Identify and Fix an Input-Validation Flaw

**Date:** 2026-12-11

## Objective
Identify and correct an input-validation flaw in the application's `/api/message` endpoint.

## Flaw identified
The endpoint previously accepted non-text values such as numeric messages because it checked whether the message was present, but did not verify its type or length.

## Changes implemented
- Require the request body to be a JSON object.
- Require `message` to be a string.
- Remove leading and trailing whitespace.
- Reject empty or whitespace-only messages.
- Enforce a maximum message length of 500 characters.
- Return a generic HTTP 400 error for invalid input.
- Preserve HTTP 200 for valid messages.

## Automated testing
Added five tests covering:
- Valid text.
- Numeric message rejection.
- Missing, empty, and whitespace-only messages.
- Messages exceeding 500 characters.
- Non-object JSON input.

**Test result:** 14 tests passed.

## Direct endpoint verification

| Test | Expected status | Result |
|---|---:|---|
| Valid text | 200 | PASS |
| Numeric message | 400 | PASS |
| Empty message | 400 | PASS |
| Message over 500 characters | 400 | PASS |

## Scope and review
- Testing was performed locally using Flask's test client.
- No external systems were tested.
- `git diff --check` completed without errors.
- Only the application code, automated tests, and this report are intended for this task.

## Conclusion
The `/api/message` endpoint now validates message type, content, and length. All 14 automated tests and all four direct endpoint checks passed.

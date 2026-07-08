---
name: dev-write-tests
description: Use when adding or improving automated tests (unit or integration) for code — new coverage for a change, or backfilling missing tests.
---

# Write tests

1. Identify the unit under test and its existing test framework/conventions (find sibling
   test files; match their style and location).
2. Cover: the happy path, boundary values, invalid input, and error paths.
3. One behavior per test; arrange-act-assert; descriptive test names.
4. Prefer fast, deterministic unit tests; add integration tests for cross-component behavior.
5. Run the suite and confirm the new tests pass and actually fail when the code is broken
   (don't write tautological tests).
6. Note coverage gaps you deliberately left and why.

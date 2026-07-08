---
name: qc-test-cases
description: Use when deriving concrete test cases from a user story's acceptance criteria — positive, negative, edge, and boundary cases.
---

# Test cases from acceptance criteria

For the given story, read its acceptance criteria in `management/scrum/product-backlog.md`,
then produce test cases as a table:

| ID | Title | Preconditions | Steps | Test data | Expected result | Type |

Cover, for each acceptance criterion:
- **Positive** — the criterion is met on the happy path.
- **Negative** — invalid input / unauthorized / missing data is rejected gracefully.
- **Boundary** — min/max, empty, zero, very large, special characters.
- **Edge** — concurrency, interruption, back/refresh, timeouts where relevant.

Keep steps unambiguous — someone unfamiliar should be able to execute them.

---
name: qc-automation
description: Use when converting manual test cases into automated tests, or building out a test automation suite.
---

# Test automation

1. Automate high-value, stable, repetitive cases first (smoke + core regression) — not everything.
2. Match the project's existing test framework and structure.
3. Make tests independent, deterministic, and self-cleaning (no shared state, no flaky waits).
4. Assert on behavior/outcomes, not implementation details.
5. Wire them into CI to run on every change (`ops-ci-pipeline`).
6. Track in the test plan which manual cases are now automated.

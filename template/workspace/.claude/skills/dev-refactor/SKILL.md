---
name: dev-refactor
description: Use when restructuring or cleaning up code without changing its behavior — safe, test-backed refactoring.
---

# Refactor safely

1. Ensure there are tests covering the current behavior. If not, add characterization tests
   FIRST (see `dev-write-tests`) — never refactor untested code blind.
2. Make one small structural change at a time; keep tests green after each step.
3. Do not change behavior and structure in the same commit — separate them.
4. Improve: naming, duplication, long functions, unclear control flow, dead code.
5. Re-run tests + lint after each step; commit in small, reversible increments.

State what you changed and confirm behavior is unchanged (tests still green).

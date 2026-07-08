---
name: dev-fix-bug
description: Use when fixing a reported defect — reproducing it, root-causing, fixing the cause, and adding a regression test so it cannot come back.
---

# Fix a bug

1. Read the bug report; reproduce it reliably first (if you can't, say so).
2. Root-cause with `dev-debug` — fix the cause, not the symptom.
3. Add a regression test that fails without your fix and passes with it.
4. Run the full suite + lint; confirm the original repro is gone.
5. Update the `BUG-` item's status and push via `/sync-backlog`; note the root cause.
6. If it reveals a class of issues (a missing test area, a fragile pattern), flag it.

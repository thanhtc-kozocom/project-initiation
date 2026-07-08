---
name: qc-verify-acceptance
description: Use when verifying a completed story meets its acceptance criteria and the Definition of Done before sign-off or demo.
---

# Verify acceptance & Definition of Done

1. Pull the story's acceptance criteria from `management/scrum/product-backlog.md` and the
   `management/scrum/definition-of-done.md` checklist.
2. Execute each acceptance criterion and record pass/fail with evidence.
3. Check every DoD box (tests, review, docs/contract updated, deployed to the test env).
4. If anything fails, file bug reports (`qc-bug-report`) and mark the story NOT done —
   do not sign off partial work.
5. On full pass, note verification in the story and confirm it's ready for the sprint review.

Be the gate: "done" means done, not "done except…".

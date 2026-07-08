---
name: dev-debug
description: Use when investigating a failing test, bug, or unexpected behavior — systematic root-cause analysis before attempting a fix.
---

# Debug systematically

1. **Reproduce** — get a reliable, minimal repro. If you can't reproduce it, say so.
2. **Observe** — read the actual error/stack trace and logs; state the expected vs actual.
3. **Localize** — bisect: narrow to the smallest failing input/component. Add temporary
   logging or a failing test that captures the bug.
4. **Hypothesize** — form one testable hypothesis for the root cause; verify it before fixing.
5. **Fix the cause, not the symptom.** Then add a regression test that fails without the fix.
6. **Verify** — full suite green; the original repro no longer triggers it.

Report the root cause in one sentence, the fix, and the regression test added.

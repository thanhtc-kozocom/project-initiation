---
name: ba-acceptance-criteria
description: Use when writing acceptance criteria for a story — clear, testable conditions that define done for that story.
---

# Acceptance criteria

1. Prefer Given/When/Then: *Given `<context>`, when `<action>`, then `<outcome>`.*
2. Cover the happy path AND key negative/edge cases (invalid, empty, unauthorized).
3. Each criterion must be objectively testable — no "works well", "fast", "user-friendly".
4. Keep them about behavior/outcomes, not implementation.
5. They feed `qc-test-cases` and `qc-verify-acceptance` — make them unambiguous.

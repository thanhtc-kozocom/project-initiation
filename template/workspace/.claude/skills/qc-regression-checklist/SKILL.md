---
name: qc-regression-checklist
description: Use when building or running a regression checklist before a release to catch breakage in existing, previously-working features.
---

# Regression checklist

1. Identify the core, high-value user journeys and any areas touched this release
   (check recent commits and the sprint backlog).
2. Build a checklist grouped by feature area; each item = a critical flow with an expected
   result and a pass/fail box.
3. Prioritize: smoke (must pass to ship) vs full regression.
4. Run it against the release candidate; record pass/fail and link bug reports for failures.
5. Keep the checklist as a living doc — add a row whenever a production bug reveals a gap.

Ship only when all smoke items pass and no open blockers remain (tie to the release exit criteria).

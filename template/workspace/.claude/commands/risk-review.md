---
description: Walk the risk register, re-score risks, and surface new ones
---

Run a risk review for **{{PROJECT_NAME}}**.

Risk has two levels: the **project summary** `management/risk-management.md` and each sprint's
**Sprint risks** in `scrum/sprints/sprint-NN/planning.md`.

Steps:
1. Read `management/risk-management.md` and the current sprint's *Sprint risks* section.
2. For each **open** risk (both levels): re-assess Probability and Impact given what's changed.
   Update the score, note movement (↑ worse / ↓ better / → same), check the mitigation is real.
3. Close risks that no longer apply; move any that materialized into the register's Issues section.
4. **Promote** sprint risks that are significant, cross-sprint, or persisting into
   `risk-management.md` (set Source = the sprint). Keep purely sprint-local ones in the sprint.
5. Surface **new** risks. Prompt across: scope/requirements, schedule, resourcing/people,
   technical/architecture, dependencies/third parties, security/compliance, stakeholder.
6. Rewrite the register sorted by score (highest first). Keep the top 3 as the "watch list."
7. Summarize for me: what got worse, what's new, what got promoted, and what needs a decision.

Scoring: Probability (1–5) × Impact (1–5). ≥15 = red, 8–14 = amber, <8 = green.

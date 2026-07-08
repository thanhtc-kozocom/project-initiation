---
description: Prepare the Sprint Review / demo and update backlog from feedback
---

Prepare the Sprint Review for **{{PROJECT_NAME}}**.

Steps:
1. Read the current sprint's `management/scrum/sprints/sprint-NN/planning.md` and
   `scrum/definition-of-done.md`.
2. Produce a **demo agenda**:
   - Sprint goal — was it met? 🟢/🟡/🔴
   - **Done increment**: the completed items to demo, framed as user-visible value
     (not "US-3 done" but "you can now do X"). Verify each meets Definition of Done.
   - **Not done**: committed items not finished, and why (honestly).
3. List stakeholders to invite (from `../stakeholders.md`).
4. Prepare 2–3 questions to get useful feedback from stakeholders.
5. After the review, capture feedback as new/changed items in `product-backlog.md`.
6. Record the demo + feedback in this sprint's `scrum/sprints/sprint-NN/review.md`, fill the
   **Outcome** section of `sprints/sprint-NN/planning.md`, and **append a new row** for this
   sprint to both tables in `velocity-and-metrics.md` (velocity: committed/completed; flow:
   commitment accuracy, carry-over, cycle time, scope added). Never overwrite past rows.
7. Refresh the sprint history: run `scrum/sprints/sprint-index.sh` (updates `index.md`).

Keep the demo about working software and value delivered — that's what a review is for.

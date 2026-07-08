---
description: Create the docs folder for a new sprint and pre-fill it from current state
argument-hint: <sprint-number>
---

Create the sprint folder for **{{PROJECT_NAME}}**, sprint number **$ARGUMENTS**.

Steps:
1. If a number wasn't given, infer the next one from existing `management/scrum/sprints/sprint-*`
   folders. Confirm the sprint dates with me (start/end) if not obvious.
2. Run the scaffolder:
   ```bash
   cd management/scrum/sprints && ./new-sprint.sh <number> --start <YYYY-MM-DD> --end <YYYY-MM-DD>
   ```
   (or copy `_TEMPLATE/` to `sprint-NN/` and fill the number/dates yourself if bash isn't available).
3. Pre-fill `sprint-NN/planning.md` (the single sprint working doc) from current state:
   - **Goal** — propose one from the top backlog theme / roadmap (`pm-sprint-goal`).
   - **Capacity** — compute from `management/workload-resource.md` (`pm-sprint-capacity`).
   - **Committed items** — the top Ready stories up to average velocity (`/plan-sprint`);
     also populate the board's To Do column.
4. Show me the created folder and the draft plan to confirm.

Leave `review.md` and `retrospective.md` as templates — they're filled at sprint end.

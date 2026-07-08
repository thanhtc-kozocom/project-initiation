---
description: Run Sprint Planning — pull Ready stories to capacity and set a sprint goal
---

Run Sprint Planning for **{{PROJECT_NAME}}**.

Ask me first (if not already clear): sprint number, length, start date, and the goal/theme.

Steps:
1. Read `management/scrum/product-backlog.md` (top, **Ready** items only — anything not
   Ready per `definition-of-ready.md` is off-limits), `velocity-and-metrics.md` (average
   velocity = your points ceiling), and `management/workload-resource.md` + `team-raci.md`
   for who's available (leave, part-time, support/BAU load).
2. Propose the sprint plan:
   - **Sprint goal** — one sentence describing the outcome.
   - **Committed items** — pulled from the top of the Ready backlog, with owner and points.
     Total committed points should be **≤ average velocity** (less if capacity is reduced).
   - **Capacity check** — committed effort vs. available capacity per person; flag anyone
     over ~85%. Leave ~15% slack.
   - **Dependencies / risks** specific to this sprint.
3. Write the plan into `management/scrum/sprints/sprint-NN/planning.md` — goal, capacity,
   committed items, and the **Sprint risks** identified above (score P×I; promote any big ones
   to `../../../risk-management.md`). Create the folder first with `/new-sprint` if needed.
4. Update `management/workload-resource.md` allocations. If a tracker is active, push the
   committed items to its board with `/sync-backlog`.
5. Show me the plan and flag any over-commitment against velocity or capacity.

Commit to less than average velocity when in doubt — finishing the commitment builds trust
and keeps velocity honest. Don't plan to 100% capacity.

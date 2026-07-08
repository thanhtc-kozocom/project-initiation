---
description: Mid-sprint health check — burndown, goal risk, and blockers
---

Check the health of the current sprint for **{{PROJECT_NAME}}**.

The current sprint is the highest-numbered folder in `management/scrum/sprints/` (call it
`sprint-NN`); its `planning.md` holds the goal, committed plan, and impediments. Live task
status is in the external tracker.

Steps:
1. Read the current sprint's `management/scrum/sprints/sprint-NN/planning.md` (goal, committed
   points, impediments), its `burndown.md` (points remaining by day so far), and
   `scrum/velocity-and-metrics.md` (average velocity). For what's actually Done / in progress,
   use the tracker board and recent commits.
2. If git is available, skim recent `backend/`/`frontend/` commits for real progress.
3. Assess:
   - **Burndown**: points Done vs. points remaining vs. days left. On pace?
   - **Goal risk**: is the sprint goal still achievable? 🟢/🟡/🔴 with the reason.
   - **WIP**: too many items In Progress at once? Call it out.
   - **Blockers**: list open impediments and who must clear each.
   - **Forecast**: at current pace, what's likely to finish vs. carry over.
4. Add today's row to `sprints/sprint-NN/burndown.md` (date, ideal vs. actual points
   remaining) and note any goal-risk in `planning.md`. (Per-sprint velocity/flow rows are
   appended to `velocity-and-metrics.md` at sprint end via `/sprint-review`.)
5. Recommend concrete actions to protect the goal (reassign, drop the lowest-priority item,
   swarm a blocker). Be direct if the sprint is off track — early warning is the whole point.

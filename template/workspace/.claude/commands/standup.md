---
description: Summarize progress and blockers for a daily standup
---

Prepare a daily standup summary for **{{PROJECT_NAME}}**.

The current sprint is the highest-numbered folder in `management/scrum/sprints/`
(`sprint-NN`); its `planning.md` holds the goal, committed plan, and impediments. The live
board (what's in progress / done) is in the external tracker.

Steps:
1. Read the current sprint's `management/scrum/sprints/sprint-NN/planning.md` (goal, committed
   items, open impediments). For live progress, check the tracker board and recent commits.
2. Skim recent commits in `backend/` and `frontend/` (last ~1 day) if git is available.
3. Check `management/workload-resource.md` for who's assigned to what; open risks for context.
4. Produce, per workstream (or per person if that's how the team runs it):
   - **Done** since yesterday
   - **Today** — planned focus
   - **Blockers** — anything stopping progress, with who needs to unblock it
5. Record any new blockers in the impediment list in `sprints/sprint-NN/planning.md`.
6. End with a short **PM watch list**: anything drifting (esp. sprint-goal risk) to nudge today.

Keep it tight — standups are 15 minutes. Flag blockers loudly; that's the point of standup.

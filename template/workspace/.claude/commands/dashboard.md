---
description: Refresh the PM cockpit dashboard from current project state
---

Regenerate the project dashboard for **{{PROJECT_NAME}}**.

Steps:
1. Gather current state from the live docs:
   - **Current sprint** — the highest-numbered `management/scrum/sprints/sprint-NN/` folder:
     read its `planning.md` (goal, dates, committed points, open impediments). For live board
     counts (To Do / In Progress / Review / Done) use the external tracker if configured.
     Work out which day of the sprint today is.
   - **Sprint history** — `management/scrum/sprints/index.md` (recent sprints + outcomes).
   - **Velocity** — `management/scrum/velocity-and-metrics.md`: last 3 sprints + average + trend.
   - **Forecast** — remaining backlog points (`scrum/product-backlog.md`) ÷ average velocity.
   - **Top risks** — the watch list (top 3 by score) from `management/risk-management.md`.
   - **Milestones** — the next milestone(s) and status from `management/project-plan.md`.
   - **Capacity flags** — anyone over ~85% in `management/workload-resource.md`.
2. Assess the **overall RAG status** honestly: 🔴 if the sprint goal or a milestone is at
   real risk or a red risk is unmitigated; 🟡 if slipping; 🟢 only if genuinely on track.
3. Write it all into `management/dashboard.md` using that file's layout, and set
   **Last updated** to today's date. Keep it to one screen — this is a glance, not a report.
4. Flag for me the 1–2 things that most need a decision this week.

If a source doc is still all placeholders, say so rather than inventing numbers. For the
detailed weekly narrative use `/status-report`; this is the live at-a-glance cockpit.

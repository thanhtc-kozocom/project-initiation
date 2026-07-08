---
name: pm-sprint-forecast
description: Use when forecasting when scope will be done or a release will land — projecting from velocity across future sprints.
---

# Sprint / release forecast

1. Get remaining scope in points (`scrum/product-backlog.md`) and average velocity
   (last 3 sprints, `velocity-and-metrics.md`).
2. Forecast = remaining points ÷ average velocity → sprints remaining (round up).
3. Give a **range**, not false precision: best/likely/worst velocity → a forecast cone.
4. Account for scope growth (backlogs rarely only shrink) and known capacity changes.
5. Map to calendar dates via sprint length; feed `scrum/roadmap.md` and stakeholder updates.
6. Re-forecast every sprint — it's a projection, not a promise.

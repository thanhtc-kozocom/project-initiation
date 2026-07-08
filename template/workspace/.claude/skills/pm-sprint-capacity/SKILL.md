---
name: pm-sprint-capacity
description: Use when calculating a team's realistic capacity for an upcoming sprint — accounting for leave, part-time, meetings, and support load.
---

# Sprint capacity planning

1. Per person: working days in the sprint × allocation %.
2. Subtract known time off / reduced availability (`workload-resource.md`).
3. Apply a focus factor (~0.7–0.8) for ceremonies, meetings, and support/BAU — never plan at 100%.
4. Sum to team planning capacity (person-days) — this caps what you commit.
5. Sanity-check against average velocity (`velocity-and-metrics.md`); use the lower signal.
6. Flag anyone below normal availability and update `workload-resource.md`.

Feeds `/plan-sprint` and `pm-sprint-commitment`-style decisions.

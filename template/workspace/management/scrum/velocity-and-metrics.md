# Velocity & Metrics — {{PROJECT_NAME}}

Track a few honest numbers over time. Use them to forecast and to spot problems — never as
a stick to beat the team with (that just corrupts the estimates).

> This file is **cumulative** — one row per sprint, kept for the life of the project. Append a
> new row at each sprint end (via `/sprint-review`); never overwrite past rows. It's the
> historical record the forecast and planning ceiling are built on.

## Velocity (points completed per sprint) — all sprints

| Sprint | Committed | Completed | Notes                          |
| ------ | --------- | --------- | ------------------------------ |
| 1      | <pts>     | <pts>     |                                |
| 2      | <pts>     | <pts>     |                                |
| 3      | <pts>     | <pts>     |                                |
| …      |           |           |                                |

- **Average velocity (last 3):** `<avg>` pts → use this as the ceiling when planning.
- **Trend:** ↑ / → / ↓ and why.

```
Velocity (completed pts)
S1 | ████████        (16)
S2 | ██████████      (20)
S3 | █████████       (18)
```

## Flow metrics — all sprints
> One row per sprint (append each sprint end). Legend below the table.

| Sprint | Commitment accuracy | Carry-over | Avg cycle time | Scope added mid-sprint |
| ------ | ------------------- | ---------- | -------------- | ---------------------- |
| 1      | <%>                 | <n>        | <days>         | <pts>                  |
| 2      |                     |            |                |                        |
| 3      |                     |            |                |                        |
| …      |                     |            |                |                        |

- **Commitment accuracy** = completed ÷ committed (aim 80–100%).
- **Carry-over** = items unfinished, rolled to the next sprint.
- **Avg cycle time** = start → Done per item (lower = smoother).
- **Scope added mid-sprint** = interruptions (high = planning/protection issue).

> **Burndown** (points remaining by day) is per-sprint — it lives in each sprint's
> `sprints/sprint-NN/burndown.md`, updated daily via `/sprint-health`. This file keeps the
> cross-sprint numeric trend; the day-by-day burndown stays with its sprint.

## Reading the numbers
- Velocity swinging wildly → inconsistent estimates or unstable capacity.
- Chronic carry-over → over-committing; plan below average velocity.
- Burndown flat then cliff at the end → work not sliced small enough, or hidden blockers.

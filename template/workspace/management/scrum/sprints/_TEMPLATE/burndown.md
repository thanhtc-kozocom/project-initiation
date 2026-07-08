# Sprint {{SPRINT_NUMBER}} — Burndown

Points remaining by day. Update daily (`/sprint-health`). Start = committed points; aim to
reach 0 by the last day. "Ideal" is a straight line from committed → 0 across the sprint.

**Committed:** <pts>   **Dates:** {{START_DATE}} → {{END_DATE}}

| Day | Date           | Ideal remaining | Actual remaining | Done today | Notes |
| --- | -------------- | --------------- | ---------------- | ---------- | ----- |
| 1   | {{START_DATE}} | <pts>           | <pts>            |            | start |
| 2   |                |                 |                  |            |       |
| 3   |                |                 |                  |            |       |
| …   |                |                 |                  |            |       |
| end | {{END_DATE}}   | 0               |                  |            |       |

## Chart (points remaining)
```
Pts
<max> |●
      |   ●___         ideal ----
      |       ●___
      |           ●__
    0 |_______________●___
        D1  D2  D3  D4  D5 ...
```
Redraw as you fill the table, or read it live with `/sprint-health`.

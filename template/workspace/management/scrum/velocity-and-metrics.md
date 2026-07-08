# Velocity & Metrics — {{PROJECT_NAME}}

Track a few honest numbers over time. Use them to forecast and to spot problems — never as
a stick to beat the team with (that just corrupts the estimates).

## Velocity (points completed per sprint)

| Sprint | Committed | Completed | Notes                          |
| ------ | --------- | --------- | ------------------------------ |
| 1      | <pts>     | <pts>     |                                |
| 2      | <pts>     | <pts>     |                                |
| 3      | <pts>     | <pts>     |                                |

- **Average velocity (last 3):** `<avg>` pts → use this as the ceiling when planning.
- **Trend:** ↑ / → / ↓ and why.

```
Velocity (completed pts)
S1 | ████████        (16)
S2 | ██████████      (20)
S3 | █████████       (18)
```

## Sprint burndown (current sprint — points remaining by day)

```
Pts
40 |●
30 |  ●___        ideal ----
20 |      ●___
10 |          ●__
 0 |______________●____
    D1 D2 D3 D4 D5 ...   (update daily via /sprint-health)
```

## Flow metrics (optional but useful)
| Metric              | This sprint | Meaning                                   |
| ------------------- | ----------- | ----------------------------------------- |
| Commitment accuracy | <%>         | Completed ÷ committed. Aim 80–100%.       |
| Carry-over items    | <n>         | Unfinished, rolled to next sprint.        |
| Avg cycle time      | <days>      | Start → Done per item. Lower = smoother.  |
| Scope added mid-sprint | <pts>    | Interruptions. High = planning/protection issue. |

## Reading the numbers
- Velocity swinging wildly → inconsistent estimates or unstable capacity.
- Chronic carry-over → over-committing; plan below average velocity.
- Burndown flat then cliff at the end → work not sliced small enough, or hidden blockers.

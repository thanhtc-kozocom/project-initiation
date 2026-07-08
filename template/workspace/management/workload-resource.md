# Workload & Resource Management — {{PROJECT_NAME}}

> Capacity vs. commitment. This is how you avoid burning people out and spot bottlenecks
> before they slip the schedule. Update every sprint via `/plan-sprint`.

## Capacity model

- **Nominal capacity** = working days in the period × allocation %.
- **Planning capacity** = nominal × 0.85 (reserve ~15% for meetings, support, surprises).
- Never load a person above their planning capacity. Sustained >100% is a schedule risk —
  log it in `risk-management.md`.

## Current period: <Sprint N / Week of YYYY-MM-DD>

| Person      | Alloc % | Nominal (days) | Planned load (days) | Utilization | Flag        |
| ----------- | ------- | -------------- | ------------------- | ----------- | ----------- |
| <fill-in>   | 100     | 10             | 8                   | 80%         | OK          |
| <fill-in>   | 100     | 10             | 11                  | 110%        | ⚠ Over      |
| <fill-in>   | 50      | 5              | 4                   | 80%         | OK          |

> Utilization = Planned load ÷ Nominal. Aim 70–85%. >85% amber, >100% red.

## Assignments this period

| Person      | Work item(s)              | Est (days) | Notes                    |
| ----------- | ------------------------- | ---------- | ------------------------ |
| <fill-in>   | P-1, P-3                  | 8          |                          |
| <fill-in>   | P-2                       | 11         | Over capacity — reassign |

## Time off / reduced availability

| Person      | Dates                 | Impact                        |
| ----------- | --------------------- | ----------------------------- |
| <fill-in>   | <YYYY-MM-DD>–<...>    | Reassign P-4 during this week |

## Bottlenecks & actions
- <e.g. "Only one person knows the payment module — single point of failure. Action: pair
  <name> on it this sprint to spread knowledge.">

## Skills matrix (for planning & bus-factor)

| Skill / Area     | <Person A> | <Person B> | <Person C> |
| ---------------- | ---------- | ---------- | ---------- |
| Backend / API    | ●          | ○          | -          |
| Frontend         | ○          | ●          | -          |
| DevOps / deploy  | -          | ○          | ●          |
| Domain knowledge | ●          | -          | ○          |

Legend: ● expert · ○ working knowledge · - none. A row with a single ● is a bus-factor risk.

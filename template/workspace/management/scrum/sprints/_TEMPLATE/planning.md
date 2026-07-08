# Sprint {{SPRINT_NUMBER}} — {{PROJECT_NAME}}

**Dates:** {{START_DATE}} → {{END_DATE}}
**Scrum Master:** <name>   **Product Owner:** <name>

> This is the sprint's planning doc — goal, capacity, the committed plan, and the outcome.
> The **live board** (daily task tracking) lives in the external tracker — sync with
> `/sync-backlog`. The demo is in `review.md`; improvements in `retrospective.md`.

## Sprint goal
<One sentence — the outcome that makes this sprint a success. See `pm-sprint-goal`.>

## Capacity
| Person    | Nominal (days) | Focus factor | Planning capacity | Notes (leave, part-time) |
| --------- | -------------- | ------------ | ----------------- | ------------------------ |
| <fill-in> | <n>            | 0.8          | <n>               |                          |
| **Total** |                |              | **<n> days**      |                          |

- Average velocity (last 3 sprints): `<pts>` → commit **≤** this.

## Committed backlog (the plan)
> Pulled from the top of the Ready backlog up to capacity/velocity. See `/plan-sprint`.

| ID   | Story                        | Points | Owner     | Notes / dependencies |
| ---- | ---------------------------- | ------ | --------- | -------------------- |
| US-1 | <story>                      | 3      | <fill-in> |                      |
| **Committed total** |               | **<pts>** |       |                      |

- Commitment check: committed `<pts>` vs. planning capacity / velocity `<pts>` — within capacity?
- Sprint-specific dependencies: <...>

## Sprint risks
> Risks specific to this sprint. Score P×I (1–5 each): **≥15 red · 8–14 amber · <8 green.**
> Promote anything significant, cross-sprint, or persisting up to the project summary
> `../../../risk-management.md` (note the source sprint there).

| ID   | Risk (cause → effect)          | P | I | Score | Mitigation            | Owner     | Status |
| ---- | ------------------------------ | - | - | ----- | --------------------- | --------- | ------ |
| SR-1 | <e.g. new API unknown → delay> | 3 | 3 | 9     | Spike it early sprint | <fill-in> | Open   |

## Impediments / blockers
| # | Blocker                    | Blocking | Owner (to clear) | Raised       | Status |
| - | -------------------------- | -------- | ---------------- | ------------ | ------ |
| 1 | <what's blocked and why>   | US-2     | <Scrum Master>   | <YYYY-MM-DD> | Open   |

## Scope changes during sprint
> Adding to a running sprint is discouraged. If unavoidable, log it here and drop something
> of equal size — protect the sprint goal.
- <date — what changed and what was dropped>

## Outcome (fill at sprint end)
| ID   | Story                        | Points | Done? | Note |
| ---- | ---------------------------- | ------ | ----- | ---- |
| US-1 | <story>                      | 3      | ✅    |      |

- **Completed:** `<pts>` / **Committed:** `<pts>` → commitment accuracy `<%>`
- **Carry-over:** <items rolled to next sprint>
- **Goal met?** ✅ / ⚠ partly / ❌ — <why>

## Links
- Burndown → `burndown.md`   ·   Review / demo → `review.md`   ·   Retro → `retrospective.md`
- Record this sprint's velocity in `../../velocity-and-metrics.md`

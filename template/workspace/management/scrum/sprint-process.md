# Sprint process — {{PROJECT_NAME}}

How a sprint runs end to end: the phases, the command that drives each, and the file it
reads/writes. New to the team? Read this first, then `scrum/README.md` for the cadence.

Two anchors to remember:
- **`sprints/sprint-NN/planning.md` is the sprint's home** — goal → plan → risks → impediments → outcome.
- **The live task board lives in your tracker** (Jira / Backlog / GitHub Projects), synced via `/sync-backlog`.

## At a glance

```text
  ┌─► refine backlog ........ /refine-backlog       (continuous, before planning)
  │
  │   ── sprint ──
  │   1. open ............... /new-sprint      →  sprints/sprint-NN/
  │   2. plan ............... /plan-sprint     →  planning.md  (goal · plan · risks)
  │   3. run (daily) ........ /standup         →  impediments + tracker board
  │      mid-sprint ......... /sprint-health   →  burndown.md
  │   4. review ............. /sprint-review   →  review.md · outcome · velocity
  │   5. retro .............. /retro           →  retrospective.md
  │
  └──────────────── repeat next sprint ◀────────────────┘
```

## The lifecycle

**0. Before the sprint (continuous) — refine**
`/refine-backlog` keeps the top of `product-backlog.md` Ready & estimated, so planning is fast.
Skills: `ba-user-story`, `ba-acceptance-criteria`, `pm-backlog-prioritization`.

**1. Open the sprint**
`/new-sprint <n>` creates `sprints/sprint-NN/` with `planning.md`, `burndown.md`, `review.md`,
`retrospective.md` (number + dates filled in).

**2. Sprint planning (day 1)**
`/plan-sprint` writes into `sprint-NN/planning.md`: the **sprint goal**, **capacity**,
**committed items** (≤ average velocity), and **sprint risks**. Push committed items to the
tracker with `/sync-backlog`. Skills: `pm-sprint-goal`, `pm-sprint-capacity`.

**3. Run the sprint (daily)**
- `/standup` — done / today / blockers; new blockers go in `planning.md` → Impediments.
- `/sprint-health` (mid-sprint) — updates `burndown.md`, checks goal risk 🟢/🟡/🔴.
- Delivery: `dev-implement-story` → `qc-test-cases` → `qc-verify-acceptance`. Scope changes
  logged in `planning.md`. Skill: `pm-impediment-management`.

**4. Close the sprint (last day)**
- `/sprint-review` — demo → `review.md`; fill **Outcome** in `planning.md`; append a row
  (velocity + flow metrics) to `velocity-and-metrics.md`; refresh `sprints/index.md`.
- `/retro` — `retrospective.md` with 1–2 improvement actions. Skills: `pm-sprint-report`,
  `pm-velocity-analysis`.

**5. Repeat** — the next sprint pulls from the refined backlog, planning below your now-known velocity.

## Phase → command → file

| Phase       | Command           | Writes to                                                            |
| ----------- | ----------------- | ------------------------------------------------------------------- |
| Refine      | `/refine-backlog` | `scrum/product-backlog.md`                                           |
| Open        | `/new-sprint`     | `scrum/sprints/sprint-NN/`                                           |
| Plan        | `/plan-sprint`    | `sprints/sprint-NN/planning.md`                                      |
| Daily       | `/standup`        | `planning.md` (impediments) + tracker board                         |
| Mid-sprint  | `/sprint-health`  | `sprints/sprint-NN/burndown.md`                                      |
| Review      | `/sprint-review`  | `review.md`, `planning.md` (outcome), `velocity-and-metrics.md`, `index.md` |
| Retro       | `/retro`          | `sprints/sprint-NN/retrospective.md`                                 |
| Anytime     | `/dashboard`, `/risk-review` | `dashboard.md`, `risk-management.md`                      |

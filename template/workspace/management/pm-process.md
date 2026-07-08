# PM process — {{PROJECT_NAME}}

How the Project Manager / Lead runs this project, in two views: the **project lifecycle**
(start → close) and the **recurring cadence** (the daily/weekly/sprint rhythm). For the
sprint mechanics specifically, see `scrum/sprint-process.md`.

## At a glance

```text
  INITIATE ──▶ PLAN ──▶ EXECUTE & CONTROL ──▶ CLOSE
  charter      plan      sprint loop ↺          release
  raci         backlog   (repeats each          closure
  kickoff      roadmap    sprint)               lessons

  MONITOR & REPORT runs continuously across all phases:
  /dashboard · /status-report · /risk-review · pm-velocity-analysis
```

The **EXECUTE & CONTROL** phase is the sprint loop — see `scrum/sprint-process.md`.

## Project lifecycle

**1. Initiate — stand the project up**
- `pm-charter` → `charter.md` (why, goals, scope, success criteria)
- `stakeholders.md` · `pm-raci` → `team-raci.md` · `pm-kickoff`
- Pick a tracker → `scrum/integrations/ACTIVE.md`

**2. Plan — shape the work**
- `project-plan.md` (milestones, timeline) and `scrum/roadmap.md`
- Build & order the backlog: `pm-backlog-prioritization`, `pm-estimate` → `scrum/product-backlog.md`
- `communication-plan.md` · initial risks → `risk-management.md`

**3. Execute & control — the sprint loop (where most PM time goes)**
- Run the sprint process (`scrum/sprint-process.md`): `/new-sprint` → `/plan-sprint` →
  `/standup` → `/sprint-health` → `/sprint-review` → `/retro`
- Capacity: `pm-sprint-capacity` → `workload-resource.md`
- Handle the unexpected: `pm-impediment-management`, `pm-change-request`,
  `pm-dependency-tracking`, `pm-escalation`

**4. Monitor & report — keep everyone informed** (recurring, see below)
- `/dashboard`, `/status-report`, `/risk-review`, `pm-velocity-analysis`, `pm-sprint-forecast`

**5. Close — land it and learn**
- `pm-release-plan` → `ops-release` · `pm-project-closure` (lessons → `retrospectives/`)

## Recurring cadence

| Cadence      | You do                                    | Command / skill                                  | Touches                                |
| ------------ | ----------------------------------------- | ------------------------------------------------ | -------------------------------------- |
| **Daily**    | Standup, clear blockers, glance at status | `/standup`, `/dashboard`                         | `sprints/sprint-NN/planning.md`, `dashboard.md` |
| **Mid-sprint** | Health check, protect the goal          | `/sprint-health`                                 | `sprints/sprint-NN/burndown.md`        |
| **Weekly**   | Status report, risk review, refine backlog| `/status-report`, `/risk-review`, `/refine-backlog` | `status-reports/`, `risk-management.md` |
| **Per sprint** | Plan → run → review → retro → log velocity | `/new-sprint` … `/retro`                       | `sprints/sprint-NN/`, `velocity-and-metrics.md` |
| **Monthly**  | Stakeholder / steering update, re-forecast| `pm-stakeholder-update`, `pm-sprint-forecast`    | `roadmap.md`, stakeholder update       |

## The PM's core job in one line
Keep the **plan** (`project-plan.md` / `scrum/roadmap.md`), the **people** (`team-raci.md` /
`workload-resource.md`), and the **risks** (`risk-management.md`) current, run the **sprint
loop**, and give **no-surprises** visibility through `dashboard.md` and the status reports.

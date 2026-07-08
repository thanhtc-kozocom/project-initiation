# {{PROJECT_NAME}} — Project Management

The management home base. Everything about *why* the project exists, *what* we're
building, *who* does it, and *how it's going* lives here. This is its own git repo.

## Read/fill order (for a new project)

1. **`charter.md`** — why we're doing this, goals, scope boundaries, success criteria.
2. **`stakeholders.md`** — who cares, who decides, who's affected.
3. **`project-plan.md`** — milestones, phases, timeline, backlog.
4. **`team-raci.md`** — the team and who's responsible/accountable for what.
5. **`workload-resource.md`** — capacity and allocation over time.
6. **`risk-management.md`** — what could go wrong and what we're doing about it.
7. **`communication-plan.md`** — cadence of meetings/reports and channels.
8. **`scrum/`** — the Agile-Scrum operating layer (backlog, sprints, DoR/DoD, velocity).
   Start at `scrum/sprint-process.md` (how a sprint runs), then `scrum/README.md`.

## How the PM works

- **`pm-process.md`** — the PM workflow: project lifecycle (initiate → plan → execute →
  monitor → close) + the daily/weekly/sprint cadence. Read this to see how it all fits.

## At a glance

- **`dashboard.md`** — the PM cockpit: current sprint, top risks, velocity, milestones, and
  what needs attention this week. Refresh with `/dashboard`.

## Ongoing artifacts (append as you go)

| Folder               | When to add                                   |
| -------------------- | --------------------------------------------- |
| `status-reports/`    | Weekly. Use `/status-report`.                 |
| `meetings/`          | After any meeting worth a record.             |
| `decisions/`         | Any decision you'd want to explain in 6 months. |
| `retrospectives/`    | End of each sprint/phase.                      |
| `docs/`              | Shared architecture & API contract (used by BE/FE). |

## Conventions

- **Dates**: `YYYY-MM-DD`. **Files by date**: name them `YYYY-MM-DD.md`.
- **Ownership**: every task/risk/action item has exactly one owner.
- **Keep it current**: a doc you don't trust is a doc nobody reads. Update or delete.

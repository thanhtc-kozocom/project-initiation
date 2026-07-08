# Scrum — {{PROJECT_NAME}}

How this team runs Agile-Scrum. This folder is the operating layer that sits on top of the
plan in `../project-plan.md` (milestones/roadmap) and the team in `../team-raci.md`.

> **New here?** Read `sprint-process.md` for the end-to-end sprint workflow (phase → command
> → file), then this file for the cadence.

## Roles

| Scrum role      | Who       | Owns                                                   |
| --------------- | --------- | ----------------------------------------------------- |
| Product Owner   | <fill-in> | Product backlog, priorities, acceptance of work.      |
| Scrum Master    | <fill-in> | Process, removing impediments, protecting the team.   |
| Development Team| <fill-in> | Estimating, committing, and delivering the increment.  |

> As PM/Lead you may wear the Scrum Master (and sometimes PO) hat — note which above.

## Cadence

| Ceremony            | When                    | Timebox      | Output                          |
| ------------------- | ----------------------- | ------------ | ------------------------------- |
| Sprint Planning     | First day of sprint     | ~2h / week   | Sprint goal + `planning.md`     |
| Daily Scrum         | Every day, same time    | 15 min       | Plan for the day, impediments   |
| Backlog Refinement  | Mid-sprint (weekly)     | ~1h          | Ready, estimated backlog items  |
| Sprint Review       | Last day of sprint      | ~1h / week   | Demoed increment, feedback      |
| Sprint Retrospective| After review            | ~1h          | Improvement actions             |

- **Sprint length:** `<1 / 2 / 3 weeks — pick one and keep it fixed>`
- **Sprint numbering:** `Sprint 1, 2, 3, …`

## The artifacts

| File                          | What it is                                             |
| ----------------------------- | ----------------------------------------------------- |
| `sprint-process.md`           | The end-to-end sprint workflow (read this first).      |
| `product-backlog.md`          | Prioritized list of everything wanted (epics, stories).|
| `sprints/sprint-NN/planning.md` | Each sprint's planning doc: goal, capacity, committed plan, outcome. |
| `definition-of-ready.md`      | When a story is allowed *into* a sprint.               |
| `definition-of-done.md`       | When an item is truly *done* (team-wide standard).     |
| `estimation-guide.md`         | Story points + reference stories + planning poker.     |
| `velocity-and-metrics.md`     | Velocity, burndown, and flow metrics over time.        |
| `roadmap.md`                  | Release plan across multiple sprints.                  |
| `sprints/`                    | One **folder per sprint** (plan, review, retro, record). See `sprints/README.md`. |
| `integrations/`               | Connect to Nulab Backlog / Jira / GitHub Projects.     |

## Ceremony slash commands

| Command             | Ceremony it supports        |
| ------------------- | --------------------------- |
| `/new-sprint`       | Create the next sprint folder |
| `/plan-sprint`      | Sprint Planning             |
| `/refine-backlog`   | Backlog Refinement          |
| `/standup`          | Daily Scrum                 |
| `/sprint-health`    | Mid-sprint burndown check   |
| `/sprint-review`    | Sprint Review / demo prep    |
| `/retro`            | Sprint Retrospective        |
| `/sync-backlog`     | Sync with the external tracker |

## Managing the team with this — the loop

1. **Refine** continuously so the top of `product-backlog.md` is always Ready (`/refine-backlog`).
2. **Open** the sprint: create its folder (`/new-sprint`), then **plan** — pull Ready items
   up to capacity, set a goal (`/plan-sprint`). Everything lands in `sprints/sprint-NN/`.
3. **Run** daily: `/standup` surfaces blockers → Scrum Master clears them same day.
4. **Track** mid-sprint: `/sprint-health` shows if you'll hit the goal.
5. **Review** the increment with stakeholders (`/sprint-review`); update the backlog.
6. **Retro** the process (`/retro`); carry 1–2 improvement actions into the next sprint.
7. Record velocity in `velocity-and-metrics.md` — that's what makes your next plan realistic.

**Using an external tracker?** If the team works day-to-day in Nulab Backlog, Jira, or
GitHub Projects, set it up in `integrations/` and keep it in sync with `/sync-backlog`
(plan/refine in Markdown → `push`; reflect execution back → `pull`). See
`integrations/README.md`.

# Onboarding — {{PROJECT_NAME}}

Welcome to the team. This guide gets you productive in about an hour. Read the "everyone"
section, then jump to your role.

> This is the baseline. For a plan tailored to you, ask the PM (or run the `pm-onboard-member`
> skill) — it points you at the exact docs, repos, and a first task.

## What this workspace is

A container for three **independent git repos** plus the project's management docs:

| Area          | What it is                                          |
| ------------- | --------------------------------------------------- |
| `management/` | Why & what: charter, plan, team, risks, Scrum, docs. The source of truth. |
| `backend/`    | Backend service source code (its own repo).         |
| `frontend/`   | Frontend app source code (its own repo).            |
| `.claude/`    | Workspace commands + role skills (Claude Code).     |

The workspace folder itself is not a repo — it just groups them on disk.

## Day 1 — everyone

1. **Get access**: the three repos, the tracker, the team chat, and the environments.
   The active tracker is noted in `management/scrum/integrations/ACTIVE.md`.
2. **Understand the project**: read `management/charter.md` (why we exist) and skim
   `management/project-plan.md` (milestones).
3. **See how we work**: `management/scrum/sprint-process.md` (end-to-end sprint workflow),
   then `management/scrum/README.md` (cadence, roles, ceremonies).
4. **Know who's who**: `management/team-raci.md` (roles + who owns what).
5. **Get the shape of the system**: `management/docs/architecture.md`.
6. **Open the workspace root in Claude Code** — the context files and role skills load
   automatically. Try `/dashboard` to see current status.

## How we work (the essentials)

- **Agile-Scrum**, `<N>`-week sprints. Full workflow: `management/scrum/sprint-process.md`;
  cadence & roles: `management/scrum/README.md`.
- A story must meet the **Definition of Ready** (`scrum/definition-of-ready.md`) to enter a
  sprint, and the **Definition of Done** (`scrum/definition-of-done.md`) to be "done."
- Work is tracked in the **product backlog** (`scrum/product-backlog.md`) and synced to the
  tracker via `/sync-backlog`.
- **Decisions** worth remembering go in `management/decisions/` (ADR format).
- **Secrets** never get committed — config via `.env` (see each repo's `.env.example`).

## By role

### Developer
- Read `backend/CLAUDE.md` or `frontend/CLAUDE.md` (conventions, how to run, test).
- The FE/BE contract is `management/docs/api-contract.md` — change it before changing endpoints.
- Get the app running locally (README in your repo). Run the tests.
- Skills you'll use: `dev-implement-story`, `dev-write-tests`, `dev-code-review`,
  `dev-open-pr`, `dev-fix-bug`, `dev-debug`.
- First task: ask the PM for a small starter story from the backlog.

### QC / Tester
- Read `scrum/definition-of-done.md` and the current sprint in
  `scrum/sprints/sprint-NN/planning.md` (newest `sprint-NN/` folder).
- Skills: `qc-test-cases`, `qc-test-plan`, `qc-bug-report`, `qc-verify-acceptance`,
  `qc-regression-checklist`. File bugs as `BUG-` items and push via `/sync-backlog`.

### Business Analyst
- Skills: `ba-requirements`, `ba-user-story`, `ba-acceptance-criteria`, `ba-process-map`.
  Keep the top of the backlog Ready and well-specified.

### DevOps
- Read `management/docs/architecture.md#environments`. Skills: `ops-ci-pipeline`,
  `ops-deploy`, `ops-release`, `ops-rollback`, `ops-incident`, `ops-monitoring`.

### Designer (UX)
- Skills: `ux-spec`, `ux-design-review`, `ux-usability-test`. Tie designs to acceptance criteria.

### Project Manager / Lead
- Start with `management/pm-process.md` — the full PM workflow (lifecycle + cadence).
- Your cockpit is `management/dashboard.md` (`/dashboard`). Run the sprint loop with
  `/new-sprint` → `/plan-sprint` → `/standup` → `/sprint-health` → `/sprint-review` → `/retro`.
- Skills: the `pm-*` set (sprint-goal, sprint-capacity, velocity-analysis, and more).

## Where to find things

| Looking for…            | It's in…                                        |
| ----------------------- | ----------------------------------------------- |
| Current status          | `management/dashboard.md`                        |
| Backlog & sprints       | `management/scrum/`                              |
| Sprint history          | `management/scrum/sprints/index.md`             |
| Risks & issues          | `management/risk-management.md`                    |
| Architecture / API      | `management/docs/`                              |
| Commands & skills       | `.claude/` (see workspace `README.md`)          |

## Who to ask
See `management/team-raci.md` for owners; escalation path is at the bottom of that file.
Welcome aboard.

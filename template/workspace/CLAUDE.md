# {{PROJECT_NAME}} — Workspace guidance for Claude

This is the **workspace root**. It groups three independent git repos: `management/`,
`backend/`, `frontend/`. Each has its own `CLAUDE.md` with repo-specific rules — read the
one for the repo you're working in before making changes.

## Roles of each area

- **`management/`** — the source of truth for *why* and *what*. Charter, plan, scope,
  team, workload, risks, decisions, status. When someone asks "what's the status",
  "who owns X", "what's the risk", the answer lives here.
- **`backend/` / `frontend/`** — the *how*. Implementation. Keep product/PM decisions
  out of code repos; link back to `management/decisions/` instead.

## Working principles

- **Don't cross repo boundaries silently.** A change in `backend/` that affects the
  plan should be reflected in `management/` too (and vice versa). Call it out.
- **Keep management docs current.** If you change scope, timeline, or risk in
  conversation, update the corresponding doc — stale PM docs are worse than none.
- **Stack-agnostic template.** Placeholders like `<fill-in>` and `{{PROJECT_NAME}}`
  mean "not decided yet." Replace them; don't invent facts.
- **Decisions get recorded.** Any non-trivial technical or scope decision → a new file
  in `management/decisions/` using the decision-record template.

## Common requests → where to look

| Request                        | Go to                                        |
| ------------------------------ | -------------------------------------------- |
| At-a-glance status (cockpit)   | `management/dashboard.md` (`/dashboard`)     |
| Status / progress              | `management/status-reports/`                 |
| Who does what / capacity       | `management/team-raci.md`, `workload-resource.md` |
| Risks / issues                 | `management/risk-management.md`                |
| Scope / milestones / timeline  | `management/project-plan.md`, `charter.md`   |
| Backlog / sprints / velocity   | `management/scrum/` (see `scrum/README.md`)  |
| Role skills (dev/qc/pm/…)      | `.claude/skills/` — auto-invoked by task     |
| Architecture / how it fits     | `management/docs/architecture.md`            |
| API shape between FE/BE        | `management/docs/api-contract.md`            |

## Role skills (`.claude/skills/`)

64 model-invoked skills, prefixed by role. Prefer the matching skill for a task rather than
improvising — each encodes this project's conventions and cross-links the others.

| Prefix | Role | Skills |
| ------ | ---- | ------ |
| `pm-`  | project management (18) | sprint-goal, sprint-capacity, sprint-forecast, sprint-report, velocity-analysis, backlog-prioritization, impediment-management, charter, kickoff, estimate, raci, release-plan, change-request, dependency-tracking, escalation, project-closure, stakeholder-update, onboard-member |
| `ba-`  | business analysis (4) | requirements, user-story, process-map, acceptance-criteria |
| `ux-`  | design (3) | spec, design-review, usability-test |
| `dev-` | development (14) | implement-story, code-review, write-tests, debug, refactor, tech-design, open-pr, fix-bug, api-endpoint, db-migration, security-review, performance, dependency-upgrade, spike |
| `sec-` | security (3) | threat-model, review, dependency-audit |
| `qc-`  | testing (11) | test-plan, test-cases, bug-report, verify-acceptance, regression-checklist, automation, api-testing, uat, performance-test, test-report, accessibility |
| `ops-` | devops / release (7) | ci-pipeline, deploy, release, incident, rollback, runbook, monitoring |
| `doc-` | documentation (4) | release-notes, user-guide, api-docs, readme |

Skills chain across roles — follow the sequence when a task spans steps:

- **Feature delivery**: `ba-user-story` → `ba-acceptance-criteria` → `dev-implement-story` → `qc-test-cases` → `qc-verify-acceptance` → `ops-deploy`
- **Sprint loop** (PM): `pm-backlog-prioritization` → `pm-sprint-capacity` → `pm-sprint-goal` → `/new-sprint` → `/plan-sprint` → `pm-impediment-management` → `pm-sprint-report` → `pm-velocity-analysis` → (repeat). Each sprint's docs live in `management/scrum/sprints/sprint-NN/`.
- **Release**: `pm-release-plan` → `qc-test-report` → `ops-release` → `doc-release-notes` → `ops-deploy` → `ops-rollback` (standby)
- **Security**: `sec-threat-model` → `dev-security-review` → `sec-review` → `sec-dependency-audit` (recurring in `ops-ci-pipeline`)
- **Bug fix**: `qc-bug-report` → `dev-fix-bug` → `dev-write-tests`

Regenerate skills with the template's `create-skills.sh` (`--role` to scope). Skills and
slash commands are complementary: commands are invoked explicitly (`/plan-sprint`), skills
trigger automatically from the task description.

# {{PROJECT_NAME}} — Workspace

> Project workspace container. This folder holds three **independent git repositories**
> plus shared docs. It is *not* itself a git repo — it just groups the repos on disk.

## Layout

| Folder         | Git repo? | Purpose                                              |
| -------------- | --------- | ---------------------------------------------------- |
| `management/`  | ✅ yes    | Project management: charter, plan, risks, workload.  |
| `backend/`     | ✅ yes    | Backend service source code.                         |
| `frontend/`    | ✅ yes    | Frontend application source code.                    |
| `management/docs/` | (in mgmt) | Shared architecture & API contract docs.        |
| `.claude/`     | —         | Claude Code commands available across the workspace. |

## Quick start for the PM

1. Read `management/00-README.md` — the project-management home base.
2. Fill in `management/charter.md` first (why the project exists).
3. Then `project-plan.md`, `team-raci.md`, `workload-resource.md`, `risk-management.md`.
4. Use the slash commands (below) for recurring rituals.

## Slash commands (run from inside this workspace)

| Command           | What it does                                             |
| ----------------- | ------------------------------------------------------- |
| `/dashboard`      | Refresh the PM cockpit (`management/dashboard.md`).      |
| `/status-report`  | Draft a weekly status report from current project state. |
| `/risk-review`    | Walk the risk register, re-score, surface new risks.     |
| **Scrum ceremonies** |                                                      |
| `/refine-backlog` | Refine & estimate the top of the product backlog.        |
| `/plan-sprint`    | Sprint Planning — pull Ready stories to capacity.        |
| `/standup`        | Daily Scrum — progress/blockers summary.                 |
| `/sprint-health`  | Mid-sprint burndown & goal-risk check.                   |
| `/sprint-review`  | Prep the demo; capture feedback to the backlog.          |
| `/retro`          | Facilitate the retrospective; record actions.            |
| `/sync-backlog`   | Sync backlog with Nulab Backlog / Jira / GitHub Projects.|

Running Agile-Scrum: the operating guide is in `management/scrum/README.md`.
External tracker (Backlog/Jira/GitHub Projects): `management/scrum/integrations/README.md`.

## Role skills (auto-invoked)

`.claude/skills/` holds 64 role skills Claude selects automatically by task, prefixed by role:
- **dev-** development (implement-story, code-review, write-tests, debug, refactor, tech-design,
  open-pr, fix-bug, api-endpoint, db-migration, security-review, performance, dependency-upgrade, spike)
- **qc-** testing (test-plan, test-cases, bug-report, regression-checklist, verify-acceptance,
  automation, api-testing, performance-test, uat, test-report, accessibility)
- **pm-** project mgmt (charter, estimate, stakeholder-update, onboard-member, kickoff,
  change-request, release-plan, raci, project-closure, dependency-tracking, escalation)
  · *sprint work:* sprint-goal, sprint-capacity, backlog-prioritization, sprint-forecast,
  impediment-management, sprint-report, velocity-analysis
- **ops-** devops/release · **ba-** business analysis · **sec-** security · **ux-** design · **doc-** docs

Just describe the task ("write test cases for US-3", "review this diff", "threat-model the
login flow") and the matching skill kicks in. Regenerate with the template's `create-skills.sh`.

Each skill uses the standard layout — `SKILL.md` plus optional `references/`, `scripts/`,
`templates/`, `assets/` (see `.claude/skills/README.md`).

> **Note:** skills are a full, ready-to-use structure but intentionally stack-agnostic (the
> subfolders ship empty). After you pick your stack, update the skill content — especially
> `dev-`, `qc-`, and `ops-` — to match your project's real source code: build/test/lint
> commands (`scripts/`), conventions & standards (`references/`), PR/commit templates
> (`templates/`), and CI/deploy steps. Edit the `SKILL.md` files in `.claude/skills/`.

## Onboarding a new team member

Point them at **`ONBOARDING.md`** — a role-aware guide that gets a new teammate productive in
about an hour (day-1 checklist + per-role quick starts). For a tailored plan, use the
`pm-onboard-member` skill.

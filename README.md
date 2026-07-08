# PM Project Template

A reusable template for spinning up a new project as a **Project Manager / Project Lead**.
It gives every new project a consistent management structure, code-repo scaffolds, and
Claude Code integration (context files, PM slash commands, and role skills) from day one.

## What you get per project

```
{projectName}-workspace/          # container folder (not a git repo)
├── README.md                     # workspace index & onboarding
├── ONBOARDING.md                 # role-aware new-teammate guide
├── CLAUDE.md                     # workspace-level context for Claude
├── .claude/commands/             # PM slash commands (see below)
├── .claude/skills/               # role skills: dev- / qc- / pm- (see below)
├── management/                   # ── git repo ── the PM home base
│   ├── pm-process.md             #   PM workflow: lifecycle + cadence
│   ├── charter.md                #   why the project exists
│   ├── stakeholders.md           #   who cares / decides
│   ├── project-plan.md           #   milestones, timeline, backlog
│   ├── team-raci.md              #   team roster + responsibility matrix
│   ├── workload-resource.md      #   capacity vs. allocation, skills matrix
│   ├── risk-register.md          #   risks, scoring, issues
│   ├── communication-plan.md     #   meeting/report cadence & channels
│   ├── scrum/                    #   Agile-Scrum layer (see below)
│   │   ├── sprint-process.md     #     end-to-end sprint workflow (read first)
│   │   ├── README.md             #     cadence, roles, how the team runs
│   │   ├── product-backlog.md    #     user stories, epics, story points
│   │   ├── sprint-backlog.md     #     current sprint board + impediments
│   │   ├── definition-of-ready.md · definition-of-done.md
│   │   ├── estimation-guide.md   #     story points + planning poker
│   │   ├── velocity-and-metrics.md # velocity, burndown, flow metrics
│   │   ├── roadmap.md            #     multi-sprint release plan
│   │   ├── sprints/              #     one folder per sprint (plan/review/retro/record)
│   │   └── integrations/         #     Backlog / Jira / GitHub Projects sync
│   ├── status-reports/           #   weekly reports (dated)
│   ├── meetings/                 #   meeting notes (dated)
│   ├── decisions/                #   ADR-style decision log
│   ├── retrospectives/           #   sprint/phase retros
│   └── docs/                     #   shared architecture & API contract
├── backend/                      # ── git repo ── BE source (stack-agnostic)
└── frontend/                     # ── git repo ── FE source (stack-agnostic)
```

Three **independent git repos** (`management`, `backend`, `frontend`) grouped by a
workspace container folder — as chosen for this template.

## Create a new project

```bash
./new-project.sh <project-name> [target-directory] [--tool <backlog|jira|github|none>]

# examples
./new-project.sh acme-shop                          # ./acme-shop-workspace, no tracker
./new-project.sh acme-shop ~/Projects               # under ~/Projects
./new-project.sh acme-shop ~/Projects --tool jira   # + activate Jira integration
./new-project.sh acme-shop --tool backlog           # + activate Nulab Backlog
```

The script copies the template, fills in the project name everywhere, activates the chosen
tracker (if any), and runs `git init` + an initial commit in each of the three repos.

First run: `chmod +x new-project.sh`.

## PM slash commands (inside a workspace)

| Command           | Purpose                                                   |
| ----------------- | -------------------------------------------------------- |
| `/dashboard`      | Refresh the PM cockpit (`management/dashboard.md`).       |
| `/status-report`  | Draft a weekly status report from current project state.  |
| `/risk-review`    | Re-score the risk register and surface new risks.         |
| `/refine-backlog` | Refine & estimate the top of the product backlog.         |
| `/plan-sprint`    | Sprint Planning — pull Ready stories to capacity.         |
| `/standup`        | Daily Scrum — progress/blockers summary.                  |
| `/sprint-health`  | Mid-sprint burndown & goal-risk check.                    |
| `/sprint-review`  | Prep the demo; capture feedback to the backlog.           |
| `/retro`          | Facilitate the retrospective; record actions.             |
| `/sync-backlog`   | Sync backlog with Nulab Backlog / Jira / GitHub Projects. |

### Agile-Scrum
Every project ships with a Scrum operating layer in `management/scrum/`: product & sprint
backlogs, Definition of Ready/Done, story-point estimation guide, velocity/burndown
tracking, a release roadmap, and per-sprint logs. The six ceremony commands above cover the
full loop — refine → plan → daily → mid-sprint check → review → retro. Start from
`management/scrum/README.md`.

### Tracker integrations (Backlog / Jira / GitHub Projects)
Pick a tracker at scaffold time with `--tool`, or later via
`management/scrum/integrations/ACTIVE.md`. Each project ships with setup guides and field
mappings for **Nulab Backlog**, **Jira**, and **GitHub Projects**, a canonical CSV
interchange, and a `.env.example` for credentials. The Markdown backlog stays the planning
source of truth; `/sync-backlog push|pull` moves work to/from the tool.

A runnable engine, `management/scrum/integrations/sync.py` (Python 3 stdlib; GitHub via
`gh`), automates the CSV ⇄ tracker calls — `python3 sync.py push --dry-run` previews with no
credentials needed. Details: `management/scrum/integrations/README.md`.

## Role skills (Development / QC / PM)

Beyond the explicit slash commands, each project ships **64 model-invoked skills** in
`.claude/skills/` — Claude picks the right one automatically when a matching task comes up.
Generate or refresh them with `create-skills.sh`:

```bash
./create-skills.sh                              # populate the template (all roles)
./create-skills.sh ~/Projects/acme-workspace    # install into an existing workspace
./create-skills.sh ~/Projects/acme-workspace --role qc   # one role only
# --role: all | dev | qc | pm | ops | ba | sec | ux | doc
```

| Role | Prefix | Skills |
| ---- | ------ | ------ |
| **Development** | `dev-` | implement-story, code-review, write-tests, debug, refactor, tech-design, open-pr, fix-bug, api-endpoint, db-migration, security-review, performance, dependency-upgrade, spike |
| **QC / Testing** | `qc-` | test-plan, test-cases, bug-report, regression-checklist, verify-acceptance, automation, api-testing, performance-test, uat, test-report, accessibility |
| **Project Mgmt** | `pm-` | charter, estimate, stakeholder-update, onboard-member, kickoff, change-request, release-plan, raci, project-closure, dependency-tracking, escalation |
| &nbsp;&nbsp;↳ *sprint work* | `pm-` | sprint-goal, sprint-capacity, backlog-prioritization, sprint-forecast, impediment-management, sprint-report, velocity-analysis |
| **DevOps / Release** | `ops-` | ci-pipeline, deploy, release, incident, rollback, runbook, monitoring |
| **Business Analysis** | `ba-` | requirements, user-story, process-map, acceptance-criteria |
| **Security** | `sec-` | threat-model, review, dependency-audit |
| **UX / Design** | `ux-` | spec, design-review, usability-test |
| **Documentation** | `doc-` | release-notes, user-guide, api-docs, readme |

Slash commands vs. skills: **commands** are things you invoke explicitly (`/plan-sprint`);
**skills** trigger automatically by their description (e.g. asking to "review this PR" pulls
in `dev-code-review`). The skills complement — they don't duplicate — the commands above,
and cross-reference each other (e.g. `pm-release-plan` → `ops-release` → `doc-release-notes`).

Each skill ships in the **standard skill structure** (see `.claude/skills/README.md`):

```
<skill-name>/
├── SKILL.md       # required — instructions (YAML frontmatter + body)
├── references/    # optional — extra docs Claude reads on demand
├── scripts/       # optional — executable helpers the skill can run
├── templates/     # optional — file templates the skill fills in
└── assets/        # optional — images / static files
```

> **Note — skills are a full structure, tune them to your project.** The skills ship as a
> complete, ready-to-use scaffold, but they're intentionally stack-agnostic and the
> subfolders ship empty. Once you've chosen your tech stack, update the skill content —
> especially the `dev-`, `qc-`, and `ops-` skills — to match your actual source code: real
> build/test/lint commands (drop them in `scripts/`), framework conventions and coding
> standards (`references/`), PR/commit templates (`templates/`), and CI/deploy steps. Edit
> the `SKILL.md` files under `.claude/skills/` directly (or the master copies in
> `create-skills.sh` so future projects inherit your changes).

## How Claude helps on each project

Every repo has a `CLAUDE.md` telling Claude its role and rules — management docs stay the
source of truth, code repos link decisions back, secrets never get committed, and PM docs
are kept current. Open the workspace in Claude Code and the context loads automatically.

## Customizing the template

Edit anything under `template/workspace/` — your changes flow into every future project.
- Add a slash command → drop a `.md` in `template/workspace/.claude/commands/`.
- Change a doc format → edit the file under `template/workspace/management/`.
- Use `{{PROJECT_NAME}}` anywhere you want the project name substituted at scaffold time.

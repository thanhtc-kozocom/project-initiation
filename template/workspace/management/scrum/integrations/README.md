# Tool Integrations — {{PROJECT_NAME}}

Connect this project's Markdown Scrum artifacts to an external tracker. Three tools are
supported out of the box:

- **Nulab Backlog** → `backlog.md`
- **Jira** → `jira.md`
- **GitHub Projects** → `github-projects.md`

The **active tool** for this project is recorded in `ACTIVE.md` (set by `new-project.sh`,
or edit it by hand). The `/sync-backlog` command reads it to know which tool to talk to.

## How syncing works

The local files stay the human-readable source; the tool is where the team clicks day to
day. You choose the direction of truth — most teams **plan in Markdown, execute in the tool**:

```
scrum/product-backlog.md  ⇄  product-backlog.csv  ⇄  Backlog / Jira / GitHub Project
        (plan & refine)       (interchange file)        (daily execution, board)
```

- **Push** (MD → tool): `/sync-backlog push` generates `product-backlog.csv` and imports it
  (Backlog/Jira CSV import) or creates issues via CLI (GitHub `gh`).
- **Pull** (tool → MD): `/sync-backlog pull` exports from the tool and updates statuses,
  points, and sprint assignment back into `product-backlog.md` / the current
  `sprints/sprint-NN/planning.md`.

`product-backlog.template.csv` is the canonical interchange format (copy to
`product-backlog.csv` when syncing).

### Runnable engine: `sync.py`

The CSV ⇄ tracker half is automated by `sync.py` (Python 3 stdlib only; GitHub uses `gh`):

```bash
cd management/scrum/integrations
python3 sync.py push --dry-run     # preview what would be created (no creds needed)
python3 sync.py push               # create issues in the active tracker from the CSV
python3 sync.py pull               # export tracker issues back into product-backlog.csv
# options: --tool backlog|jira|github (override ACTIVE.md), --limit N (pull cap)
```

`sync.py` reads `ACTIVE.md` for the tool and `.env` for credentials. Always `--dry-run`
first. The `/sync-backlog` command drives the Markdown ⇄ CSV half around it.

Smoke test (mocks the APIs — needs no credentials or network):
```bash
python3 test_sync.py     # 36 checks over push/pull request-building & CSV parsing
```

## Canonical field mapping

| Local artifact              | CSV column          | Nulab Backlog            | Jira                  | GitHub Projects              |
| --------------------------- | ------------------- | ------------------------ | --------------------- | ---------------------------- |
| Item ID (`US-1`)            | `ID`                | (kept in Summary/text)   | (kept in Summary)     | label `id:US-1` or in body   |
| Type (Story/Bug/Task)       | `Type`              | Issue Type               | Issue Type            | label `type:*`               |
| User story                  | `Summary`           | Subject                  | Summary               | Issue title                  |
| Details + acceptance criteria | `Description`     | Description              | Description           | Issue body                   |
| Epic                        | `Epic`              | Category / parent issue  | Epic Link / parent    | label `epic:*` / parent issue|
| Story points                | `Points`            | custom field / Est. hours| Story Points field    | number field "Story Points"  |
| Priority                    | `Priority`          | Priority                 | Priority              | single-select "Priority"     |
| Status                      | `Status`            | Status                   | Status                | single-select "Status"       |
| Sprint (`planning.md` board)| `Sprint`            | Milestone / Version      | Sprint                | Iteration field              |

## Setup

1. Pick a tool and set it in `ACTIVE.md`.
2. Copy `.env.example` → `.env` in this folder and fill in credentials (never commit `.env`).
3. Read the tool's own file (`backlog.md` / `jira.md` / `github-projects.md`) for the
   one-time board/field setup.
4. Run `/sync-backlog push` to seed the tool from your backlog.

# Integration: Nulab Backlog — {{PROJECT_NAME}}

Sync the product backlog with a [Nulab Backlog](https://backlog.com) project.

## One-time setup
1. Create (or pick) a Backlog **Project**; note its **Project Key** (e.g. `PROJ`).
2. Get a personal **API key**: Backlog → *Personal Settings → API → Register*.
3. Fill `BACKLOG_SPACE`, `BACKLOG_API_KEY`, `BACKLOG_PROJECT_KEY` in `.env`.
4. In the project, set up:
   - **Issue Types**: at least `Task`, `Bug` (map from CSV `Type`).
   - **Categories** to represent Epics, **or** use parent-child issues for epic→story.
   - **Milestones/Versions** to represent Sprints (or a custom field).
   - **Story points**: add a custom field named `Story Points` (Premium plans support custom
     fields). If unavailable, use the built-in **Estimated hours** field instead.
5. Set this as the active tool in `ACTIVE.md`.

> **Scripted:** `python3 sync.py push` / `pull` (run from this folder) automates the API
> calls below against `product-backlog.csv`. Use `--dry-run` first. Manual steps follow.

## Push (Markdown → Backlog)
Two options:
- **CSV import** (simplest): `/sync-backlog push` writes `product-backlog.csv`. In Backlog,
  use the project's issue **Import** (CSV) and map columns per the table in `README.md`.
- **API** (scriptable): create each issue via REST:
  ```bash
  # requires: source .env
  curl -s "https://$BACKLOG_SPACE/api/v2/issues?apiKey=$BACKLOG_API_KEY" \
    -d "projectId=<PROJECT_ID>" \
    -d "summary=As a user, I want ..." \
    -d "issueTypeId=<TYPE_ID>" \
    -d "priorityId=3" \
    --data-urlencode "description=Acceptance criteria: ..."
  ```
  Get `projectId`, `issueTypeId`, `priorityId` from:
  `GET /api/v2/projects/$BACKLOG_PROJECT_KEY`, `/issueTypes`, and `/priorities`.

## Pull (Backlog → Markdown)
```bash
# export open issues as JSON, then /sync-backlog pull maps them back into the MD files
curl -s "https://$BACKLOG_SPACE/api/v2/issues?apiKey=$BACKLOG_API_KEY&projectId[]=<ID>&count=100"
```
`/sync-backlog pull` updates `Status`, `Points`, and sprint (Milestone) in
`product-backlog.md` and refreshes the current sprint's board in
`sprints/sprint-NN/planning.md`.

## Notes
- Backlog statuses default to `Open / In Progress / Resolved / Closed` — map these to the
  local `New/Ready/In Progress/In Review/Done` in `README.md`'s mapping.
- API docs: https://developer.nulab.com/docs/backlog/

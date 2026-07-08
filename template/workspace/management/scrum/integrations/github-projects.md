# Integration: GitHub Projects — {{PROJECT_NAME}}

Sync the product backlog with a GitHub **Projects (v2)** board over repo Issues.

## One-time setup
1. Create a Project (v2) on the org/user that owns the work. Note its **number** (from the
   URL `.../projects/<N>`) and the **owner** login.
2. Add these custom **fields** to the Project:
   - `Status` (single-select: `New, Ready, In Progress, In Review, Done`) — usually default.
   - `Story Points` (number).
   - `Priority` (single-select: `High, Med, Low`).
   - `Iteration` (iteration field) — represents Sprints.
3. Authorize the CLI:
   ```bash
   gh auth login
   gh auth refresh -s project   # grants Projects v2 scope
   ```
4. Fill `GITHUB_REPO`, `GITHUB_PROJECT_NUMBER`, `GITHUB_PROJECT_OWNER` in `.env`.
5. Set this as the active tool in `ACTIVE.md`.

> **Scripted:** `python3 sync.py push` / `pull` (run from this folder) automates the `gh`
> calls below against `product-backlog.csv`. Use `--dry-run` first. Manual steps follow.

## Push (Markdown → GitHub)
GitHub has no CSV import; `/sync-backlog push` creates issues via `gh` and adds them to the
Project. Equivalent manual flow per item:
```bash
# requires: source .env
url=$(gh issue create --repo "$GITHUB_REPO" \
      --title "As a user, I want ..." \
      --body "Acceptance criteria: ..." \
      --label "type:story,epic:E-1")
gh project item-add "$GITHUB_PROJECT_NUMBER" --owner "$GITHUB_PROJECT_OWNER" --url "$url"
# then set fields (Story Points, Priority, Status, Iteration) with:
#   gh project item-edit ...   (see: gh project item-edit --help)
```

## Pull (GitHub → Markdown)
```bash
gh project item-list "$GITHUB_PROJECT_NUMBER" --owner "$GITHUB_PROJECT_OWNER" --format json
```
`/sync-backlog pull` maps `Status`, `Story Points`, and `Iteration`(sprint) back into
`product-backlog.md` / `sprints/sprint-NN/planning.md`.

## Notes
- Epics: model as a label (`epic:E-1`) or as a tracking/parent issue with task-list links.
- Item IDs: keep the local `US-1` id as a label (`id:US-1`) so pull can match reliably.
- Everything `gh project` does is Projects v2 GraphQL under the hood if you need finer control.
- Docs: https://docs.github.com/issues/planning-and-tracking-with-projects  ·  `gh project --help`

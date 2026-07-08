# Integration: Jira — {{PROJECT_NAME}}

Sync the product backlog with a Jira Software (Scrum) project.

## One-time setup
1. Create a **Scrum** project (gives you a Backlog + Sprints board). Note the **Project Key**.
2. Create an **API token**: https://id.atlassian.com/manage-profile/security/api-tokens
3. Fill `JIRA_SITE`, `JIRA_EMAIL`, `JIRA_API_TOKEN`, `JIRA_PROJECT_KEY` in `.env`.
4. Ensure the board/issue types include `Epic`, `Story`, `Task`, `Bug`, and that the
   **Story Points** field is on the create/edit screens.
5. Set this as the active tool in `ACTIVE.md`.

> **Scripted:** `python3 sync.py push` / `pull` (run from this folder) automates the API
> calls below against `product-backlog.csv`. Use `--dry-run` first. Manual steps follow.

## Push (Markdown → Jira)
- **CSV import** (simplest, bulk): `/sync-backlog push` writes `product-backlog.csv`. In
  Jira: *Settings → System → External System Import → CSV*. Map columns:
  `Summary→Summary`, `Description→Description`, `Type→Issue Type`, `Epic→Epic Link`,
  `Points→Story Points`, `Priority→Priority`, `Sprint→Sprint`. Import Epics first, then
  stories linked to them.
- **REST API** (scriptable):
  ```bash
  # requires: source .env
  curl -s -u "$JIRA_EMAIL:$JIRA_API_TOKEN" \
    -X POST "https://$JIRA_SITE/rest/api/3/issue" \
    -H "Content-Type: application/json" \
    -d '{"fields":{"project":{"key":"'"$JIRA_PROJECT_KEY"'"},
         "issuetype":{"name":"Story"},"summary":"As a user, I want ...",
         "customfield_10016": 3 }}'   # customfield_10016 = Story Points (verify your ID)
  ```
  Find the Story Points field id via `GET /rest/api/3/field`.

## Pull (Jira → Markdown)
```bash
curl -s -u "$JIRA_EMAIL:$JIRA_API_TOKEN" \
  "https://$JIRA_SITE/rest/api/3/search?jql=project=$JIRA_PROJECT_KEY%20ORDER%20BY%20rank"
```
`/sync-backlog pull` maps issue status, story points, and sprint back into the MD files.

## Notes
- The Story Points custom field id differs per site (often `customfield_10016`). Confirm it.
- Sprints are managed on the board; the CSV `Sprint` column can set them on import.
- CLI option: Atlassian `acli` or the community `jira` CLI can replace the curl calls.
- API docs: https://developer.atlassian.com/cloud/jira/platform/rest/v3/

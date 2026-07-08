# Active tracker: none

No external tracker is configured for {{PROJECT_NAME}} yet.

To activate one, set the line above to one of: `backlog`, `jira`, or `github`, then follow
that tool's setup in the matching file (`backlog.md` / `jira.md` / `github-projects.md`)
and fill `.env`. `new-project.sh --tool <name>` sets this automatically.

The first line must read exactly `# Active tracker: <name>` — `/sync-backlog` parses it.

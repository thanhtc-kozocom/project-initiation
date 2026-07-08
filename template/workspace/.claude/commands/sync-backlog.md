---
description: Sync the product backlog with the active tracker (Backlog / Jira / GitHub Projects)
argument-hint: push | pull
---

Sync the backlog for **{{PROJECT_NAME}}** with its external tracker.

Direction: **$ARGUMENTS** (`push` = Markdown → tool, `pull` = tool → Markdown). If empty,
ask which direction.

Steps:
1. Read `management/scrum/integrations/ACTIVE.md` — the first line names the active tool
   (`backlog` / `jira` / `github`). If it's `none`, tell me to activate one and stop.
2. Read that tool's guide in `management/scrum/integrations/` and confirm `.env` in that
   folder has the needed credentials (never print secrets; source the file).
3. **If push:**
   - Read `management/scrum/product-backlog.md`, convert it to
     `management/scrum/integrations/product-backlog.csv` using the field mapping in
     `integrations/README.md` (base it on `product-backlog.template.csv`).
   - Run the engine (always preview first):
     ```bash
     cd management/scrum/integrations
     python3 sync.py push --dry-run    # show me this output, confirm, then:
     python3 sync.py push
     ```
   - `sync.py` handles Backlog/Jira REST and GitHub `gh` calls. If credentials aren't set,
     fall back to the manual CSV import / CLI steps in the tool's guide.
4. **If pull:**
   - Run `python3 sync.py pull` (from `integrations/`) to refresh `product-backlog.csv`.
   - Merge the CSV back into `product-backlog.md` — update `Status`, `Points`, and
     sprint/iteration. Reflect any new impediments in `scrum/sprints/sprint-NN/planning.md`.
     Don't clobber local-only fields (acceptance criteria, notes) — merge, don't overwrite.
     (The tracker is the live board; planning.md stays the plan.)
5. Summarize what changed (created/updated/closed counts) and flag any mismatches
   (items in one place but not the other).

Never commit `.env` or real credentials. Confirm before creating many issues (>20) at once.

---
name: qc-bug-report
description: Use when reporting a defect — producing a clear, reproducible bug report with severity and environment. Feeds the tracker via /sync-backlog.
---

# Bug report

Write the report with these fields:
- **Title** — concise, specific (component + symptom).
- **Environment** — build/version, OS/browser, env (local/staging/prod).
- **Preconditions** — state needed to hit the bug.
- **Steps to reproduce** — numbered, minimal.
- **Expected result** vs **Actual result**.
- **Severity** (impact: blocker/critical/major/minor) and **Priority** (urgency).
- **Evidence** — logs, screenshots, error messages.
- **Notes** — regression? intermittent? workaround?

Add it to `management/scrum/product-backlog.md` as a `BUG-` item so it competes for priority,
then push to the tracker with `/sync-backlog`.

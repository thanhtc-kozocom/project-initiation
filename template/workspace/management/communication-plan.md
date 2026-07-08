# Communication Plan — {{PROJECT_NAME}}

> Who hears what, how often, and through which channel. Set this early so no one is surprised.

## Cadence

| Event               | Frequency        | Audience              | Owner | Channel / Format          |
| ------------------- | ---------------- | --------------------- | ----- | ------------------------- |
| Daily standup       | Daily, 15 min    | Delivery team         | SM    | <call / chat> — `/standup`|
| Backlog refinement  | Weekly, mid-sprint| Team + PO            | PO/SM | <call> — `/refine-backlog`|
| Sprint planning     | Per sprint       | Delivery team         | SM    | <call> — `/plan-sprint`   |
| Mid-sprint check    | Mid-sprint       | PM/SM                 | SM    | `/sprint-health`          |
| Sprint review/demo  | Per sprint       | Team + stakeholders   | SM    | <call> — `/sprint-review` |
| Retrospective       | Per sprint       | Delivery team         | SM    | <call> — `/retro`         |
| Status report       | Weekly           | Sponsor + stakeholders| PM    | <email/doc> — `/status-report` |
| Steering / sponsor  | Monthly          | Sponsor               | PM    | <call>                    |
| Risk review         | Weekly           | PM (+ leads)          | PM    | `/risk-review`            |

## Channels

| Purpose               | Channel                        |
| --------------------- | ------------------------------ |
| Day-to-day chat       | <Slack/Teams channel>          |
| Async decisions       | `management/decisions/`        |
| Docs & specs          | this repo + `docs/`            |
| Code review           | <GitHub/GitLab>                |
| Incidents / urgent    | <channel + who to @>           |

## Reporting principles
- **No surprises rule** — bad news travels fast and up. Escalate slippage the day you see it.
- **Single source of truth** — the docs in this repo, not chat history.
- **RAG status** in every report: 🟢 on track · 🟡 at risk · 🔴 off track.

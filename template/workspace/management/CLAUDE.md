# management/ — guidance for Claude

This repo is the project's management source of truth. When you edit here, you're editing
what the whole team relies on for status and direction.

## Rules

- **One owner per item.** Tasks, risks, and action items must name a single accountable person.
- **Preserve history.** For status reports, meetings, decisions, and retros: create a new
  dated file. Never overwrite a past record — they're the audit trail.
- **Living docs stay living.** `charter.md`, `project-plan.md`, `team-raci.md`,
  `workload-resource.md`, `risk-management.md` are updated in place. When you change scope,
  timeline, or capacity, update the doc in the same turn you discuss it.
- **Replace placeholders, don't invent.** `<fill-in>` and `{{PROJECT_NAME}}` mark unknowns.
  If you don't know a value, ask or leave the placeholder — do not fabricate dates, names,
  or numbers.
- **Cross-link.** When a decision affects the plan or a risk, link the files to each other.

## Risk scoring convention

Probability (1–5) × Impact (1–5) = score. **≥15 red, 8–14 amber, <8 green.** Register is
always sorted highest-score-first.

**Two levels:** sprint-specific risks live in each sprint's `scrum/sprints/sprint-NN/planning.md`
(*Sprint risks*); `management/risk-management.md` is the single project-level summary. Promote
significant/cross-sprint/persisting sprint risks up to the register (with Source = the sprint).
`/risk-review` covers both.

## Capacity convention

Capacity is in person-days per sprint/week. Never plan a person above ~85% of nominal
capacity — the rest absorbs meetings, support, and the unexpected.

## Scrum conventions (this team runs Agile-Scrum)

- The Scrum operating layer lives in `scrum/`. Read `scrum/README.md` for the cadence.
- **Product backlog** (`scrum/product-backlog.md`) is the single source of scope, ordered
  by the Product Owner. Only items meeting `scrum/definition-of-ready.md` may enter a sprint.
- **Definition of Done** (`scrum/definition-of-done.md`) is canonical — nothing is "done"
  until every box is checked.
- **Sprint commitment ≤ average velocity** (`scrum/velocity-and-metrics.md`). Don't help
  the user over-commit.
- **Each sprint is fully separated in its own folder**: `scrum/sprints/sprint-NN/` holds
  `planning.md` (goal, capacity, committed items, sprint risks, impediments, outcome), `burndown.md`
  (points remaining by day), `review.md`, and `retrospective.md`. The **live board** (daily
  task status) is the external tracker, not a local file — sync with `/sync-backlog`. The
  **current sprint** is the highest-numbered `sprint-NN/` folder. Create
  one with `/new-sprint` (or `scrum/sprints/new-sprint.sh`). Keep the folder and
  `velocity-and-metrics.md` in sync.
- Estimates are **story points** (relative size), never hours — see `scrum/estimation-guide.md`.
- **External tracker**: `scrum/integrations/` connects to Nulab Backlog / Jira / GitHub
  Projects. The active one is named on the first line of `scrum/integrations/ACTIVE.md`.
  Never commit `.env` or credentials from that folder. Sync via `/sync-backlog`.

# Risk Management — {{PROJECT_NAME}}

> The **single project-level risk summary** — what could go wrong across the whole project.
> Re-score weekly via `/risk-review`. Always sorted highest score first.
>
> **Two levels of risk:** sprint-specific risks live in each sprint's
> `scrum/sprints/sprint-NN/planning.md` (*Sprint risks* section). Promote any that are
> significant, cross-sprint, or persisting **up to this register** (note the source sprint).
> This file is the roll-up the dashboard and status report read.

**Scoring:** Probability (1–5) × Impact (1–5) = Score. **≥15 red · 8–14 amber · <8 green.**

## Watch list (top 3 — review every status report)
1. <risk id — title>
2. <risk id — title>
3. <risk id — title>

## Open risks

| ID  | Source    | Risk (cause → effect)                        | Category    | P | I | Score | Trend | Owner     | Mitigation / Response                      | Contingency (if it happens)        |
| --- | --------- | -------------------------------------------- | ----------- | - | - | ----- | ----- | --------- | ------------------------------------------ | ---------------------------------- |
| R-1 | Project   | <e.g. key dev leaves → knowledge loss>       | Resourcing  | 2 | 5 | 10    | →     | <fill-in> | Pair programming, document critical modules | Bring in contractor, extend timeline |
| R-2 | Sprint 3  | <e.g. unclear requirements → rework>         | Scope       | 3 | 4 | 12    | ↑     | <fill-in> | Weekly sign-off with product owner          | Timebox and re-scope MVP           |
| R-3 | Project   | <e.g. third-party API delay → blocked build> | Dependency  | 2 | 4 | 8     | →     | <fill-in> | Confirm SLA early, build against mock        | Stub the integration, ship later   |

Categories: Scope · Schedule · Resourcing · Technical · Dependency · Security/Compliance · Stakeholder.

## Issues (risks that materialized)

| ID  | Issue                    | Raised (date) | Owner     | Impact now            | Action / Status         |
| --- | ------------------------ | ------------- | --------- | --------------------- | ----------------------- |
| I-1 | <what actually happened> | <YYYY-MM-DD>  | <fill-in> | <schedule/cost/scope> | <what we're doing>      |

## Closed risks (kept for the record)

| ID  | Risk            | Closed (date) | Why closed                    |
| --- | --------------- | ------------- | ----------------------------- |
| R-0 | <example>       | <YYYY-MM-DD>  | No longer applicable / avoided |

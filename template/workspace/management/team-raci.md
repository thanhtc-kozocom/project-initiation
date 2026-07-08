# Team & RACI — {{PROJECT_NAME}}

> Who's on the team, and who is Responsible/Accountable/Consulted/Informed for each area.

## Team roster

| Name        | Role                | Scrum role      | Skills / focus        | Allocation (%) | Location / TZ | Contact |
| ----------- | ------------------- | --------------- | --------------------- | -------------- | ------------- | ------- |
| <fill-in>   | Project Manager/Lead| Scrum Master*   | Delivery, coordination| 100            | <TZ>          | <@>     |
| <fill-in>   | Product owner       | Product Owner   | Priorities, scope     | 50             | <TZ>          | <@>     |
| <fill-in>   | Backend engineer    | Dev Team        | <stack>               | 100            | <TZ>          | <@>     |
| <fill-in>   | Frontend engineer   | Dev Team        | <stack>               | 100            | <TZ>          | <@>     |
| <fill-in>   | QA                  | Dev Team        | Testing               | 50             | <TZ>          | <@>     |
| <fill-in>   | Designer            | Dev Team        | UI/UX                 | 50             | <TZ>          | <@>     |

\* As PM/Lead you often also act as Scrum Master. Scrum role responsibilities are detailed
in `scrum/README.md`.

## RACI matrix

**R** = Responsible (does the work) · **A** = Accountable (owns the outcome, one only) ·
**C** = Consulted (gives input) · **I** = Informed (kept in the loop)

| Activity / Deliverable      | PM  | BE  | FE  | QA  | Design | Sponsor |
| --------------------------- | --- | --- | --- | --- | ------ | ------- |
| Requirements & scope        | A   | C   | C   | C   | C      | C       |
| Architecture & tech design  | C   | A/R | R   | I   | I      | I       |
| Backend implementation      | I   | A/R | C   | I   | -      | -       |
| Frontend implementation     | I   | C   | A/R | I   | C      | -       |
| UI/UX design                | C   | I   | C   | -   | A/R    | I       |
| Testing & QA                | I   | C   | C   | A/R | -      | -       |
| Release / deployment        | A   | R   | R   | C   | -      | I       |
| Status reporting            | A/R | I   | I   | I   | I      | I       |
| Budget & timeline           | A/R | C   | C   | -   | -      | C       |

> Rule: exactly one **A** per row. If two people are accountable, no one is.

## On-call / escalation path
1. Team lead → 2. PM → 3. Sponsor. Escalate blockers not resolved within <SLA, e.g. 1 day>.

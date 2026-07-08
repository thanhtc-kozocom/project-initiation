# Estimation Guide — {{PROJECT_NAME}}

How this team estimates. Story points measure **relative size** (effort + complexity +
uncertainty), *not* hours. Consistency matters more than precision.

## Scale (modified Fibonacci)

| Points | Meaning                          | Rough reference                         |
| ------ | -------------------------------- | --------------------------------------- |
| 1      | Trivial, well understood         | Copy tweak, config change               |
| 2      | Small, clear                     | Simple form field + validation          |
| 3      | Moderate                         | A standard CRUD endpoint + basic UI     |
| 5      | Large / some unknowns            | Feature spanning FE + BE                 |
| 8      | Big / notable complexity         | New integration with a 3rd-party API    |
| 13     | Very big — **split it**          | Too large for one story; break it down   |
| 20+    | Epic — do not bring into a sprint| Refine into smaller stories             |
| ?      | Too unclear to estimate          | Needs refinement first                   |

## Reference stories (anchor the scale — fill with your own)
- **1 pt:** <a real 1-point story from this project>
- **3 pt:** <a real 3-point story>
- **5 pt:** <a real 5-point story>
- **8 pt:** <a real 8-point story>

## Planning Poker (how the team estimates together)
1. PO reads the story + acceptance criteria; team asks questions.
2. Everyone privately picks a card, then reveals together.
3. Highest and lowest briefly explain their reasoning.
4. Re-vote until converged. Don't average — discuss the gap; that's where risk hides.

## Rules of thumb
- Estimate **relative** to reference stories, not in hours.
- If it's ≥13, split before committing.
- Big spread on a vote = hidden complexity or unclear scope → refine, don't force a number.
- Velocity (`velocity-and-metrics.md`) turns points into a forecast — don't forecast from
  points until you have a few sprints of history.

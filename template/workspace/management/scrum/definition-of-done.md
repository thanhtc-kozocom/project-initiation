# Definition of Done (DoD) — {{PROJECT_NAME}}

The team-wide standard for "done." An item is **not** Done until **every** box is true —
no "done except for tests." This is the canonical DoD; other docs link here.

An item is **Done** when:
- [ ] Acceptance criteria met.
- [ ] Code reviewed and merged to the main branch.
- [ ] Unit tests written and passing; relevant integration tests pass.
- [ ] No known regressions; existing tests green.
- [ ] Meets agreed quality bar (lint/format clean, no new critical warnings).
- [ ] Docs updated (README / `../docs/api-contract.md` if the interface changed).
- [ ] Deployed to `<staging / test environment>`.
- [ ] Demoed / verified against acceptance criteria.
- [ ] Product Owner accepts it.

## Increment DoD (end of sprint)
- [ ] All committed Done items are integrated and shippable together.
- [ ] Sprint increment deployed to `<environment>` and demoable at review.

> Keep this realistic and enforce it. A loose DoD creates invisible debt that surfaces as
> "surprise" work in later sprints.

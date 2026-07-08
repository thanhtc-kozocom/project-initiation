---
name: dev-tech-design
description: Use when designing a non-trivial feature or architectural change before coding — produce a short technical design and record the decision.
---

# Technical design

Produce a concise design (not a novel) covering:
1. **Problem & context** — what we're solving, constraints (link the story/charter).
2. **Proposed approach** — components touched, data model, API changes, sequence of events.
   Reference/update `management/docs/architecture.md` and `api-contract.md`.
3. **Alternatives considered** — at least one, with why it was rejected.
4. **Risks & trade-offs** — perf, security, migration, rollout.
5. **Testing strategy** and **rollout/rollback plan**.

Record the decision as an ADR in `management/decisions/` using its template. Flag any scope
or timeline impact for the PM.

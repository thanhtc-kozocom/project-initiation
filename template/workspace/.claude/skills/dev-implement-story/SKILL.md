---
name: dev-implement-story
description: Use when implementing a user story or feature end-to-end in a code repo (backend/ or frontend/): turning acceptance criteria into working, tested code that meets the Definition of Done.
---

# Implement a user story

1. Read the story + acceptance criteria in `management/scrum/product-backlog.md`, and the
   gates in `management/scrum/definition-of-ready.md` / `definition-of-done.md`.
2. Check `management/docs/api-contract.md` — if the change touches the FE/BE interface,
   update the contract FIRST, then implement to it.
3. Detect the stack from the repo (package.json / pom.xml / go.mod / etc.) and follow its
   existing conventions — match the surrounding code, don't introduce a new style.
4. Implement the smallest slice that satisfies the acceptance criteria.
5. Add/adjust tests (see `dev-write-tests`). Run tests + lint; make them green.
6. Self-review against the Definition of Done before calling it done.
7. Prepare the change for review with `dev-open-pr`.

Keep product/scope decisions out of code — record those in `management/decisions/`.

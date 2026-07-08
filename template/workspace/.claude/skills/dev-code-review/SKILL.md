---
name: dev-code-review
description: Use when reviewing a code change, diff, or pull request for correctness, security, tests, and adherence to conventions before merge.
---

# Code review

Review the diff (not the whole repo) across these dimensions, most important first:
1. **Correctness** — does it do what the story/AC requires? Edge cases, error handling,
   off-by-one, null/empty, concurrency.
2. **Security** — input validation, authz/authn, injection, secrets in code, unsafe deps.
3. **Tests** — are new paths covered? Do tests actually assert behavior, not just run?
4. **Contract** — if FE/BE interface changed, is `management/docs/api-contract.md` updated?
5. **Clarity & conventions** — naming, structure, matches surrounding code, no dead code.
6. **Performance** — obvious N+1s, needless allocations, blocking calls.

Output: findings grouped by severity (blocker / should-fix / nit), each with file:line and a
concrete suggestion. End with an overall verdict (approve / approve-with-nits / request-changes).

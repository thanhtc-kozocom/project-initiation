---
name: dev-open-pr
description: Use when preparing a change for review — creating a branch, a conventional commit, and a clear pull request with a self-review checklist.
---

# Open a pull request

1. Branch off main: `<type>/<short-slug>` (feat/fix/chore/refactor/docs).
2. Ensure tests + lint pass locally and the diff is one focused, logical change.
3. Commit with Conventional Commits: `type(scope): summary` — imperative, concise.
4. PR description: **what** changed, **why**, **how to test**, linked story (`US-x`), and
   any risk/rollout notes. Update `management/docs/api-contract.md` if the interface changed.
5. Self-review the diff first (`dev-code-review`) — catch the obvious before a reviewer does.
6. Tick the Definition of Done boxes before requesting review.

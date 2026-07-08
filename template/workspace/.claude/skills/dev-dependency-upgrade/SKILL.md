---
name: dev-dependency-upgrade
description: Use when upgrading project dependencies safely — reviewing changes, running tests, and handling breaking changes.
---

# Dependency upgrade

1. List what's outdated; read changelogs for breaking changes (especially major bumps).
2. Upgrade in small batches — security patches first — not everything at once.
3. Run the full suite + lint after each batch; fix breakages before proceeding.
4. Watch for transitive/peer conflicts and lockfile churn.
5. Smoke-test the app; commit each coherent batch separately with notes.

---
name: ops-deploy
description: Use when deploying an application to an environment — a safe, repeatable deployment.
---

# Deploy

1. Confirm what's being deployed (version/commit) and to which environment.
2. Pre-checks: tests green, migrations ready (`dev-db-migration`), config/secrets in place.
3. Deploy via the project's mechanism; prefer zero-downtime (rolling/blue-green) for prod.
4. Sequence migrations correctly relative to the deploy (expand/contract).
5. Smoke-test after; watch logs/metrics. Keep `ops-rollback` ready.
6. Record what was deployed, when, and by whom.

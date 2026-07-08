---
name: ops-rollback
description: Use when planning or executing a rollback after a bad deploy — reverting safely to a known-good state.
---

# Rollback

1. Decide rollback vs. fix-forward by severity and confidence (when in doubt, roll back).
2. Revert to the last known-good version via the deploy mechanism.
3. Handle data/migrations carefully — a schema change may not be trivially reversible
   (why `dev-db-migration` uses expand/contract + a rollback).
4. Verify service is restored; communicate status.
5. Follow up with `ops-incident` and a proper fix.

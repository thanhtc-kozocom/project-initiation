---
name: dev-db-migration
description: Use when changing the database schema — writing a forward migration with a safe rollback and considering existing data.
---

# Database migration

1. State the change and why (link the story/ADR).
2. Write a forward migration AND a rollback; both must run cleanly.
3. Consider existing data: defaults/backfill, nullability, large-table locking.
4. Prefer backward-compatible, multi-step changes in prod: expand → migrate → contract.
5. Test on a copy of realistic data; time it if the table is large.
6. Update affected models, `api-contract.md`, and `architecture.md`.

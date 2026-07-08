---
name: qc-api-testing
description: Use when testing API endpoints directly — validating requests, responses, status codes, and errors against the contract.
---

# API testing

1. Read `management/docs/api-contract.md` for expected behavior.
2. Per endpoint: valid request → correct status + body; invalid input → 4xx + error shape;
   unauthorized → 401/403; missing → 404.
3. Check boundaries, missing/extra fields, wrong types, and idempotency where relevant.
4. Verify the response schema matches the contract exactly (fields, types).
5. File failures as `qc-bug-report`s; flag contract mismatches for the dev team.

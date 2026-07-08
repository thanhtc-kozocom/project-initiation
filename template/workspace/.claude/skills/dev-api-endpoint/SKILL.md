---
name: dev-api-endpoint
description: Use when adding or changing an API endpoint — keeping the FE/BE contract in sync and covered by tests.
---

# Add / change an API endpoint

1. Update `management/docs/api-contract.md` FIRST: path, method, request/response, errors, auth.
2. Implement server-side per repo conventions; validate inputs; handle error cases explicitly.
3. Test the success path, validation failures, and auth/permission paths.
4. If the frontend consumes it, note the change so FE can build against the contract.
5. Preserve backward compatibility, or version the endpoint if it already has consumers.

---
name: doc-api-docs
description: Use when writing API reference documentation — endpoints, params, and examples derived from the contract.
---

# API reference docs

1. Base it on `management/docs/api-contract.md` — keep them consistent.
2. Per endpoint: purpose, method + path, auth, params (types, required), response schema, errors.
3. Include a copy-pasteable request example and a sample response.
4. Document auth, pagination, rate limits, and versioning once, up front.
5. Keep examples runnable and accurate — wrong examples erode trust fast.

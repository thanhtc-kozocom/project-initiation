---
name: dev-security-review
description: Use when doing a quick security self-review of a code change before merge — validation, authz, secrets, and common web vulnerabilities.
---

# Security self-review

Check the change against:
- **Input validation** — untrusted input validated/sanitized; parameterized queries (no injection).
- **AuthN/AuthZ** — every new endpoint/action checks identity AND permission (no IDOR).
- **Secrets** — none hardcoded; config via env; nothing sensitive logged.
- **Data exposure** — responses don't leak internal/PII fields; errors don't leak traces.
- **Dependencies** — new ones trusted and pinned.
- **Web** — XSS (output encoding), CSRF, SSRF, unsafe deserialization where relevant.

Fix blockers before merge. For a deeper pass use `sec-review` / `sec-threat-model`.

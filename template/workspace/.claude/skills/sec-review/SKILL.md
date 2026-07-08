---
name: sec-review
description: Use when doing a focused security review of a change or feature — deeper than the dev self-check.
---

# Security review

Review across:
- **AuthN/AuthZ** — correct identity and permission checks on every path; no IDOR.
- **Input/output** — injection (SQL/command/template), XSS, deserialization, path traversal.
- **Data** — encryption in transit/at rest, PII handling, least-exposure responses, safe logging.
- **Secrets & config** — no hardcoded secrets; secure defaults.
- **Dependencies** — known vulns (`sec-dependency-audit`).
- **Errors** — no sensitive info in messages/traces.

Report by severity with remediation; block merge on high/critical.

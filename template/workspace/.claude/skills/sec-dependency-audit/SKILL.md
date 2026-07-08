---
name: sec-dependency-audit
description: Use when auditing project dependencies for known vulnerabilities and supply-chain risk.
---

# Dependency audit

1. Run the ecosystem's audit tool (npm audit, pip-audit, etc.) or check an advisory DB.
2. Triage by severity and whether the vulnerable path is actually used.
3. Remediate: upgrade (`dev-dependency-upgrade`), patch, or mitigate; document accepted risks.
4. Watch for unmaintained / typosquatted / over-permissioned packages.
5. Make it recurring — wire an audit step into CI (`ops-ci-pipeline`).

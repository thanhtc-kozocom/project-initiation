---
name: ops-monitoring
description: Use when setting up logging, metrics, and alerting for a service so problems are caught before users report them.
---

# Monitoring & alerting

1. **Logs** — structured, correlation ids, no secrets/PII.
2. **Metrics** — the four golden signals: latency, traffic, errors, saturation.
3. **Alerts** — on user-facing symptoms (error rate, latency SLA), not noisy internals; each
   alert must be actionable and link a runbook.
4. **Dashboards** — per service, health at a glance.
5. Define SLOs; alert before they're breached. Note where dashboards live in `architecture.md`.

---
name: qc-performance-test
description: Use when planning or running a load/performance test — defining load profiles, targets, and interpreting results.
---

# Performance / load test

1. Define the goal: target throughput, response-time SLA, concurrency, and the scenario.
2. Profiles: baseline, expected peak, stress (beyond peak), soak (sustained).
3. Use realistic data and think-times against a prod-like environment.
4. Measure latency percentiles (p50/p95/p99), error rate, throughput, resource use.
5. Compare to targets; identify the bottleneck; hand perf issues to dev (`dev-performance`).
6. Record results and pass/fail vs. SLA.

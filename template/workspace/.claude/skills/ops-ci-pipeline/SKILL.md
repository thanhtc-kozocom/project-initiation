---
name: ops-ci-pipeline
description: Use when setting up or fixing a CI pipeline — automated build, test, and lint gates on every change.
---

# CI pipeline

1. Detect the stack and CI system (GitHub Actions, GitLab CI, etc.).
2. Stages: install → lint → build → test (unit + integration) → (optional) package.
3. Run on every PR; block merge on failure. Cache dependencies for speed.
4. Keep secrets in the CI secret store — never in the config file.
5. Fast feedback: fail early, parallelize, aim for a few minutes end to end.

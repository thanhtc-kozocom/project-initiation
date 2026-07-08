---
name: ops-release
description: Use when cutting a release — versioning, tagging, release notes, and the release checklist.
---

# Cut a release

1. Decide the version (semver: major/minor/patch by change type).
2. Ensure the release commit is green and scope-complete (`pm-release-plan`).
3. Tag the release; generate release notes (`doc-release-notes`).
4. Run the checklist: QC sign-off, docs, deploy plan, rollback, stakeholders informed.
5. Deploy (`ops-deploy`), verify, and announce.

---
name: sec-threat-model
description: Use when threat-modeling a feature or system — identifying threats (STRIDE) and mitigations during design.
---

# Threat model (STRIDE)

1. Diagram the system: components, data flows, trust boundaries, entry points.
2. Enumerate threats with **STRIDE** per element/flow: Spoofing, Tampering, Repudiation,
   Information disclosure, Denial of service, Elevation of privilege.
3. Rate each by likelihood × impact.
4. Define a mitigation for each meaningful threat (authn, validation, encryption, rate-limit,
   least privilege, auditing).
5. Record in `management/decisions/`; feed high risks into `risk-management.md`.

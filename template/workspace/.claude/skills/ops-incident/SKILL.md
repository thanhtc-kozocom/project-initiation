---
name: ops-incident
description: Use when responding to a production incident and running a blameless postmortem afterward.
---

# Incident response & postmortem

**During:**
1. Assess severity/impact. 2. Declare the incident, assign a lead, update stakeholders.
3. Mitigate FIRST (rollback / feature-flag / scale) — restore service before root-causing.
4. Keep a timeline.

**After (blameless postmortem):**
5. Write up: timeline, impact, root cause, what went well/badly, action items with owners.
6. Feed actions into the backlog and `risk-management.md`. Focus on systems, not blame.

# backend/ — guidance for Claude

Backend service repo for **{{PROJECT_NAME}}**. Independent git repo.

## Before you start
- Stack is **not yet chosen** unless this file says otherwise. Don't assume a framework —
  check `package.json` / `pom.xml` / `go.mod` / `requirements.txt` etc. first, or ask.
- The API contract with the frontend is authoritative: `../management/docs/api-contract.md`.
  Change the contract there before changing endpoints here.

## Conventions (fill in as the project matures)
- **Build/run:** `<command>`
- **Test:** `<command>` — run before proposing a change is done.
- **Lint/format:** `<command>`
- **Branching:** `<e.g. trunk-based / feature branches + PR>`
- **Commits:** `<convention, e.g. Conventional Commits>`

## Rules
- Never commit secrets. Config via env vars; keep `.env.example` current.
- Endpoint changes → update `../management/docs/api-contract.md` in the same PR.
- Decisions worth remembering → an ADR in `../management/decisions/`.

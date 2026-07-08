# frontend/ — guidance for Claude

Frontend app repo for **{{PROJECT_NAME}}**. Independent git repo.

## Before you start
- Stack is **not yet chosen** unless this file says otherwise. Detect it (`package.json`,
  framework config) or ask before assuming React/Vue/etc.
- The API you consume is defined in `../management/docs/api-contract.md`. Don't hardcode shapes that
  contradict it; if the backend needs to change, update the contract first.

## Conventions (fill in as the project matures)
- **Install/run:** `<command>`
- **Test:** `<command>` — run before proposing a change is done.
- **Lint/format:** `<command>`
- **Component/style conventions:** `<fill-in>`
- **Branching / commits:** `<fill-in>`

## Rules
- Only client-safe values go in the frontend env — never real secrets/keys.
- Keep the UI in sync with `../management/docs/api-contract.md`.
- Notable decisions → an ADR in `../management/decisions/`.

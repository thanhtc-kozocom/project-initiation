# Architecture — {{PROJECT_NAME}}

> The shared mental model of the system. Update when the shape changes, not per commit.

## Overview
<One paragraph: what the system does and its major pieces.>

## Context diagram (text)
```
[ User ] --> [ Frontend ] --> [ Backend API ] --> [ Database ]
                                     |
                                     +--> [ External services / 3rd-party APIs ]
```

## Components
| Component   | Responsibility            | Tech (fill per project) | Repo        |
| ----------- | ------------------------- | ----------------------- | ----------- |
| Frontend    | <UI, client logic>        | <fill-in>               | `frontend/` |
| Backend     | <API, business logic>     | <fill-in>               | `backend/`  |
| Database    | <persistence>             | <fill-in>               | —           |
| Infra/deploy| <hosting, CI/CD>          | <fill-in>               | —           |

## Environments
| Env      | URL / location | Purpose        | Deploy trigger |
| -------- | -------------- | -------------- | -------------- |
| local    | <...>          | development    | manual         |
| staging  | <...>          | integration/QA | <branch/PR>    |
| prod     | <...>          | live           | <release tag>  |

## Cross-cutting concerns
- **Auth:** <approach>
- **Logging/monitoring:** <approach>
- **Secrets/config:** <where they live — never in git>

## Key decisions
See `../decisions/` for the ADRs behind this architecture.

# API Contract — {{PROJECT_NAME}}

> The agreed interface between `frontend/` and `backend/`. Change it here *first*, then
> implement — this is the handshake that keeps the two repos in sync.

## Conventions
- Base URL: `<https://api.example.com/v1>`
- Auth: `<Bearer token / session cookie>`
- Format: JSON. Timestamps ISO-8601 (UTC). Errors: `{ "error": { "code", "message" } }`.

## Endpoints

### `<GET> /<resource>`
<What it does.>

**Request**
```
GET /v1/<resource>?<param>=<value>
Authorization: Bearer <token>
```

**Response 200**
```json
{ "data": [ { "id": "...", "field": "..." } ] }
```

**Errors:** `401` unauthorized · `404` not found · `422` validation.

---
<Repeat per endpoint. Keep it current — a stale contract causes integration bugs that
are expensive to trace across two repos.>

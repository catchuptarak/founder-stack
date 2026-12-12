---
name: api-design
version: 1.0.0
description: "Design a REST or GraphQL API for a software product. Use for: API design, REST API, GraphQL, endpoint design, API spec, design my API, OpenAPI, API contract."
allowed-tools:
  - Read
  - Write
  - AskUserQuestion
triggers:
  - api-design
  - REST API design
  - API design
  - endpoint design
  - API spec
  - OpenAPI
  - design my API
  - API contract
---

## Purpose

Design a clean, consistent API that is easy to use, secure, and straightforward to implement. Produce an API contract before writing code, covering endpoints, request/response shapes, auth requirements, and error handling.

---

## Step 1 — Read context

```bash
cat .claude/context/tech-decisions.md 2>/dev/null
cat .claude/context/architecture.md 2>/dev/null
cat .claude/context/mvp-scope.md 2>/dev/null
cat .claude/context/database-design.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
# Check for existing API files
find . -name "*.py" -o -name "*.ts" | grep -v node_modules | grep -v __pycache__ | xargs grep -l "router\|app.get\|app.post\|@route" 2>/dev/null | head -5
```

---

## Step 2 — Understand requirements

Ask:
1. **What are the main resources?** (users, products, orders, etc.)
2. **Who are the API consumers?** (your own frontend, third-party developers, mobile apps)
3. **What operations are needed?** (CRUD for each resource? Complex operations?)
4. **Are there any real-time requirements?** (webhooks, WebSockets, server-sent events)
5. **Is this a public API?** (affects versioning and stability requirements)

---

## Step 3 — Apply REST principles

### URL structure
```
GET    /api/v1/resources          # List (with pagination)
POST   /api/v1/resources          # Create
GET    /api/v1/resources/:id      # Get one
PUT    /api/v1/resources/:id      # Replace
PATCH  /api/v1/resources/:id      # Partial update
DELETE /api/v1/resources/:id      # Delete
```

### Nested resources (keep max 2 levels deep)
```
GET    /api/v1/projects/:id/tasks  # Tasks for a project
POST   /api/v1/projects/:id/tasks  # Create task in project
```

### Naming conventions
- Use plural nouns: `/users`, `/orders`, `/tasks`
- Use kebab-case: `/user-profiles`, not `/userProfiles`
- Use verbs only for non-CRUD operations: `/api/v1/users/:id/activate`

---

## Step 4 — Produce API specification

```markdown
## API Specification: [Product Name]

**Base URL:** `/api/v1`
**Authentication:** Bearer token (JWT) in Authorization header
**Content-Type:** `application/json`

---

### Authentication

#### POST /api/v1/auth/login
Login with email and password.

**Request:**
```json
{
  "email": "string",
  "password": "string"
}
```

**Response 200:**
```json
{
  "token": "string",
  "user": { "id": "string", "email": "string", "name": "string" }
}
```

**Errors:** 400 Invalid input, 401 Wrong credentials

---

### [Resource Name]

#### GET /api/v1/[resource]
List all [resources]. Requires authentication.

**Query params:**
- `page` (integer, default 1)
- `limit` (integer, default 20, max 100)
- `[filter]` (optional filter)

**Response 200:**
```json
{
  "data": [ { "id": "string", ... } ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "hasMore": true
  }
}
```

---

### Standard Error Format

All errors return:
```json
{
  "error": {
    "code": "RESOURCE_NOT_FOUND",
    "message": "Human-readable description",
    "details": {}
  }
}
```

**Standard error codes:**
| HTTP Status | Code | Meaning |
|---|---|---|
| 400 | INVALID_INPUT | Request body or params failed validation |
| 401 | UNAUTHORIZED | No valid auth token |
| 403 | FORBIDDEN | Authenticated but not permitted |
| 404 | NOT_FOUND | Resource doesn't exist |
| 409 | CONFLICT | Duplicate or conflicting state |
| 429 | RATE_LIMITED | Too many requests |
| 500 | INTERNAL_ERROR | Unexpected server error |
```

---

## Step 5 — Security checklist

For each endpoint, verify:
- [ ] Authentication required (or explicitly public)
- [ ] Authorization checked (user can only access their own data)
- [ ] Input validated (required fields, types, length limits)
- [ ] Rate limiting applied to auth endpoints
- [ ] No sensitive data in URL params (tokens, passwords)
- [ ] Pagination to prevent large data dumps

---

## Step 6 — Save API spec

Write to `.claude/context/api-spec.md` or `docs/api.md`.

---

## Constraints

- **Version the API from day one.** Use `/api/v1/` prefix. Easier to add v2 later than to retrofit versioning.
- **Consistent error format.** Every error should use the same shape — clients shouldn't have to handle different formats.
- **No business logic in URL paths.** `/api/v1/users/me/tasks` is fine. `/api/v1/get-incomplete-high-priority-tasks-for-current-user` is not.
- **Don't design for hypothetical consumers.** Build the API your first consumer needs. Generalize when needed.
- **Pagination on every list endpoint.** No endpoint should return an unbounded list.

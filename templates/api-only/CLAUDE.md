# [Product Name] API

[One sentence: what this API does and who consumes it.]

**Mode:** [Engineering Mode] — Claude Founder Kit

---

## Quick Reference

**Start the server:**
```bash
# Python/FastAPI
uvicorn app.main:app --reload --port 8000

# Node/TypeScript
npm run dev
```

**Run tests:**
```bash
# Python
python -m pytest tests/ -v --cov=app

# Node
npm test
```

**API docs (dev only):**
```
http://localhost:8000/docs    # FastAPI Swagger UI
http://localhost:8000/redoc   # ReDoc
```

**Key directories:**
```
app/             Application source
app/api/         Route handlers
app/services/    Business logic
app/models/      Database models / schemas
app/middleware/  Auth, logging, rate limiting
tests/           Test suite
docs/api.md      API documentation
```

---

## Stack

- **Framework:** [FastAPI / Express / Hono]
- **Database:** PostgreSQL
- **Authentication:** JWT Bearer tokens
- **Hosting:** [Railway / Fly.io]

---

## API Standards

- All endpoints versioned under `/api/v1/`
- Authentication required on all routes unless explicitly public
- Consistent error format: `{ "error": { "code": "...", "message": "..." } }`
- Pagination on all list endpoints
- Input validation at request boundary (Pydantic / Zod)
- Rate limiting on auth endpoints

---

## Context Files

| File | Contains |
|---|---|
| `.claude/context/product-vision.md` | What this API does |
| `.claude/context/tech-decisions.md` | Technology choices |
| `.claude/context/api-spec.md` | API endpoint reference |
| `.claude/context/known-issues.md` | Open bugs |

---

## Security

**Human approval required before:**
- Deploying to production
- Pushing to remote repository
- Database migrations in production

**Never:**
- Return 500 errors with internal stack traces to clients
- Hardcode secrets or API keys
- Build SQL strings from user input

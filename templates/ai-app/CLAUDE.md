# [Product Name]

[One sentence: what this AI-powered application does and who it's for.]

**Mode:** [Founder Mode / Engineering Mode] — Claude Founder Kit

---

## Quick Reference

**Start the app:**
```bash
# Backend
uvicorn app.main:app --reload

# Frontend (if separate)
npm run dev
```

**Run tests:**
```bash
python -m pytest tests/ -v
```

**Key directories:**
```
app/             FastAPI application
app/api/         API route handlers
app/services/    Business logic (including AI service)
app/models/      Database models
app/prompts/     Prompt templates
tests/           Test suite
```

---

## Stack

- **Backend:** Python / FastAPI
- **Frontend:** Next.js (or React)
- **Database:** PostgreSQL (via SQLAlchemy / Supabase)
- **LLM:** Anthropic Claude (claude-sonnet-4-6 primary, claude-haiku-4-5-20251001 for fast tasks)
- **Vector DB (if RAG):** [Qdrant / Supabase pgvector]
- **Hosting:** Railway / Fly.io

---

## AI Integration Standards

- API keys in environment variables only — never hardcode
- Retry with exponential backoff on rate limits (max 3 retries)
- Log model, token counts, and latency for every LLM call
- Validate AI output before using it in the application
- Separate user input from system prompts (prompt injection prevention)

---

## Context Files

| File | Contains |
|---|---|
| `.claude/context/product-vision.md` | What we're building |
| `.claude/context/tech-decisions.md` | AI model choices and rationale |
| `.claude/context/architecture.md` | System design |
| `.claude/context/current-milestone.md` | Current work |
| `.claude/context/known-issues.md` | Open bugs and AI quality issues |

---

## Security

**Human approval required before:**
- Deploying to production
- Pushing to remote repository
- Creating cloud resources

**Never:**
- Hardcode ANTHROPIC_API_KEY or any API key
- Include user input directly in system prompts
- Expose raw LLM error messages to end users

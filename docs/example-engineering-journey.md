# End-to-End Engineering Journey

## "I want to build an AI-powered research tool"

This example shows how a technical founder uses Claude Founder Kit to build a product efficiently — using Engineering Mode for full technical depth.

**Persona:** Alex, 29 years old, Python backend engineer, first-time founder. Knows code but hasn't built a product end-to-end.

---

## Day 1: Architecture before code

### Session 1 — Setup and idea validation

```bash
mkdir ai-research-tool && cd ai-research-tool
claude
/founder-start
```

Alex selects "Engineering Mode" and describes the idea: "Users paste a research question, the tool finds relevant academic papers and synthesizes an answer."

```
/idea-eval
```

Claude evaluates:
- **Market:** Semantic Scholar, Elicit, Consensus already exist
- **Differentiation opportunity:** Most tools are general-purpose. A niche version for a specific domain (medical, legal, climate) has better defensibility
- **Technical feasibility:** Straightforward RAG implementation, 2-4 weeks for MVP
- **Verdict:** Promising — domain-specific approach has clear differentiation

Alex decides to focus on climate research specifically.

---

### Session 2 — MVP scope and architecture

```
/mvp-define
```

MVP features (from Alex's list of 15):
- **In:** Text input query, paper search (arXiv API), AI synthesis with citations, download as PDF
- **Out:** User accounts, saved searches, collaborative features, mobile app

```
/stack-select
```

Stack recommendation for a Python developer building an AI tool:
- **Backend:** FastAPI (Python — natural for AI/ML ecosystem)
- **Frontend:** Next.js (TypeScript)
- **LLM:** Anthropic Claude (claude-sonnet-4-6)
- **Vector DB:** Supabase pgvector (cheapest, good at this scale)
- **Hosting:** Railway (backend), Vercel (frontend)
- **Cost:** ~$0-15/month at MVP scale

```
/arch-design
```

Architecture output:
```
Next.js (Vercel)          FastAPI (Railway)
     ↓                         ↓
  API calls              Core services:
                         - arXiv search
                         - Paper chunking
                         - Embedding generation
                         - Vector storage (Supabase)
                         - Claude synthesis
                         - PDF generation
```

Claude generates a full ADR document and flags: "arXiv API has rate limits — implement caching from day one or you'll hit them during demos."

```
/database-design
```

Schema:
```sql
CREATE TABLE queries (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  question TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE papers (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  arxiv_id TEXT UNIQUE NOT NULL,
  title TEXT,
  abstract TEXT,
  embedding vector(1536),
  created_at TIMESTAMPTZ DEFAULT NOW()
);
```

```
/api-design
```

API spec produced:
- `POST /api/v1/research` — submit a research question
- `GET /api/v1/research/{id}` — get research results (async)
- `GET /api/v1/research/{id}/pdf` — download PDF

---

## Week 1-2: Building the backend

### Session 3-5 — Core services

```
/ai-feature Build the core RAG pipeline for paper synthesis
```

Claude designs the AI architecture:
- Embed query with `text-embedding-3-small`
- Search arXiv for relevant papers
- Chunk and embed papers
- Retrieve top-k relevant chunks
- Synthesize with Claude, requesting citations

Implementation with retry logic, error handling, cost logging.

```
/feature-dev Add arXiv search with response caching
```

```
/feature-dev Build async job processing for research requests
```

After each session, Alex runs:
```bash
python -m pytest tests/ -v
```

All tests pass before moving to the next feature.

---

## Week 2-3: Frontend and integration

### Session 6-8 — Next.js frontend

```
/feature-dev Build the research submission and results UI
```

Claude builds:
- Research input form
- Loading state with progress indicators ("Searching papers... Analyzing results...")
- Results display with citations
- PDF download

```
/ux-review
```

Findings:
- **High:** No empty state guidance for queries that return no results
- **Medium:** "Analyze" button label doesn't communicate what happens
- **Low:** No progress indicator for the synthesis step

Fixes applied.

---

## Week 3: Security and deployment

### Session 9 — Security audit

```
/security-audit
```

Findings:
- **High:** arXiv API key hardcoded in one file (missed during refactoring)
- **Medium:** No rate limiting on the research endpoint (API costs could spike)
- **Low:** Missing CORS restriction in development config (would affect production if carried over)

All fixed before deployment.

### Session 10 — Tests

```
/test-write
```

Tests added:
- Unit tests for chunking and embedding logic
- Integration test for the full RAG pipeline with a mock LLM
- API tests for all endpoints with auth and error cases

Coverage: 73% of core business logic.

### Session 11 — Deployment

```
/deploy-guide
```

Pre-deployment checklist passed. Deployment plan:
1. Set environment variables in Railway and Vercel
2. Deploy backend to Railway
3. Deploy frontend to Vercel
4. Run smoke test on live URL
5. Monitor logs for first 30 minutes

Alex approves. App goes live.

---

## Week 4+: Real users

With 20 early users (climate researchers from two universities), Alex uses the toolkit for iteration:

```
/bug-investigate The synthesis sometimes cuts off mid-sentence
/feature-dev Add paper filtering by publication date
/performance-audit The synthesis step takes 8-12 seconds — users think it's broken
/product-roadmap What should I build next based on user feedback?
```

---

## Key engineering decisions made with the toolkit

| Decision | Recommendation | Outcome |
|---|---|---|
| Async vs sync processing | Async from day one (research takes 10-30s) | No timeout issues |
| Vector DB choice | pgvector over Pinecone at MVP scale | $0 cost at MVP, easy migration path |
| Rate limiting | Redis-based from day one | Never hit arXiv limits |
| PDF generation | WeasyPrint (Python, free) over paid services | Works well, $0/month |

---

## What the toolkit saved

- **Architecture decisions:** 2-3 days of research → 2 hours
- **Security review:** Would have shipped with hardcoded key without the audit
- **Boilerplate:** Standard patterns for retry logic, error handling, logging
- **Context continuity:** Every session picked up where the last left off

Total build time: 4 weeks to live product with paying users.

---

## Non-technical founder journey

See [example-founder-journey.md](example-founder-journey.md) for the same product lifecycle from a non-technical founder's perspective.

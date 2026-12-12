# AI Research Tool — Engineering Journey Example

This directory contains a worked example of a technical founder building an AI-powered research tool using Claude Founder Kit in Engineering Mode.

## About this example

**Product:** ClimateResearch — AI-powered synthesis of climate science papers from arXiv

**Persona:** Alex, Python backend engineer, first-time founder.

**Result:** Live product with paying users built in 4 weeks.

## What this example demonstrates

- Engineering Mode setup and configuration
- Full architectural design with ADRs
- Database schema design for vector storage
- API specification before implementation
- RAG pipeline design with `/ai-feature`
- Performance optimization session
- Security audit findings

## Context files produced

```
.claude/context/
  founder-profile.md       # Alex's engineering mode profile
  product-vision.md        # ClimateResearch vision
  idea-evaluation.md       # Market assessment
  mvp-scope.md             # MVP: search + synthesis + PDF
  tech-decisions.md        # FastAPI + Next.js + pgvector stack
  architecture.md          # Full system design with ADRs
  database-design.md       # Schema notes
  api-spec.md              # API endpoint reference
```

## Stack

- Backend: Python / FastAPI
- Frontend: Next.js
- LLM: Anthropic Claude (claude-sonnet-4-6)
- Vector DB: Supabase pgvector
- Hosting: Railway + Vercel

## Full narrative

See [docs/example-engineering-journey.md](../../docs/example-engineering-journey.md) for the complete technical walkthrough.

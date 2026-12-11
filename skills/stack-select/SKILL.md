---
name: stack-select
version: 1.0.0
description: "Recommend and select a technology stack based on the product requirements, founder experience, budget and maintainability. Use for: technology stack, what tech to use, programming language, framework, database, choose stack, what should I build with."
allowed-tools:
  - Read
  - Write
  - AskUserQuestion
triggers:
  - stack-select
  - technology stack
  - what tech to use
  - what should I build with
  - choose stack
  - programming language
  - which framework
---

## Purpose

Recommend the right technology stack for a product based on:
- What the product needs to do
- The founder's technical ability
- Budget constraints
- Long-term maintainability
- Hiring availability

Avoid over-engineering. The best stack is the one that gets the product shipped.

---

## Step 1 — Read context

```bash
cat .claude/context/mvp-scope.md 2>/dev/null
cat .claude/context/product-vision.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
# Check for existing tech decisions
cat .claude/context/tech-decisions.md 2>/dev/null
```

If `tech-decisions.md` exists and has a stack, acknowledge it and ask if they want to revisit.

---

## Step 2 — Gather requirements

Ask (using `AskUserQuestion`, all at once):

1. **Technical experience:** "How comfortable are you with programming?"
   - Not at all — I need the simplest possible option
   - Basic — I've used a bit of HTML/CSS or simple scripts
   - Intermediate — I've built things but I'm not a full-time developer
   - Experienced — I'm a developer or engineer

2. **Product type:** What does the product primarily do?
   - Web application (users log in and do things in a browser)
   - Mobile app (iPhone/Android)
   - API / backend service (other software connects to mine)
   - Website or landing page (mostly static content)
   - AI-powered application
   - Data processing / analytics tool

3. **Budget:** Monthly budget for hosting/infrastructure
   - Free or as close as possible (< $10/month)
   - Startup budget ($10–100/month)
   - Growth budget ($100–500/month)
   - Flexible

---

## Step 3 — Recommend a stack

Apply these heuristics:

### Non-technical founder
**Web app:** Recommend no-code/low-code first (Bubble, Webflow + Xano, Supabase + Next.js with AI assistance). If they want full code control: Next.js + Supabase.
**Mobile:** Recommend web-first. True native apps add significant complexity.
**AI app:** Next.js or Python FastAPI + Vercel/Railway + OpenAI/Anthropic API.

### Technical founder — web app
- **Frontend:** Next.js (React) or SvelteKit — both excellent defaults
- **Backend:** Python FastAPI or Node.js (Express/Hono) — choose based on preference
- **Database:** PostgreSQL (via Supabase or Railway) — always a solid choice
- **Auth:** Clerk, Auth.js or Supabase Auth
- **Hosting:** Vercel (frontend), Railway or Fly.io (backend/DB)

### AI application
- **Backend:** Python FastAPI (best ecosystem for AI/ML)
- **LLM:** Anthropic Claude or OpenAI — depends on use case
- **Vector DB (if RAG):** Qdrant, Pinecone or Supabase pgvector
- **Hosting:** Railway or Fly.io
- **Frontend:** Next.js

### API-only
- Python FastAPI or Node.js (Hono/Fastify)
- PostgreSQL
- Railway or Fly.io

---

## Step 4 — Output

```markdown
## Technology Stack Recommendation

### Product Type
[What you're building]

### Recommended Stack

| Component | Technology | Why |
|---|---|---|
| Frontend | [Tech] | [Plain-English reason] |
| Backend | [Tech] | [Plain-English reason] |
| Database | [Tech] | [Plain-English reason] |
| Authentication | [Tech] | [Plain-English reason] |
| Hosting | [Tech] | [Plain-English reason] |
| AI / LLM (if applicable) | [Tech] | [Plain-English reason] |

### Monthly Cost Estimate
[Rough cost breakdown]

### Alternatives Considered
| Alternative | Why Not Chosen |
|---|---|
| [Alt] | [Reason] |

### Trade-offs
[For Engineering Mode — 2-3 key trade-offs of this choice]

### What This Means in Plain English (Founder Mode)
[Brief analogy — e.g., "Think of the database as a spreadsheet that your app can read and write to automatically."]
```

---

## Step 5 — Save decisions

Write to `.claude/context/tech-decisions.md`:

```markdown
# Technology Decisions

## Stack
[Chosen stack from recommendation]

## Rationale
[Why this stack was chosen]

## Constraints
[Any constraints that influenced the decision]

## Date Decided
[Date]

## Revisit Triggers
[Conditions under which to reconsider — e.g., "If we need mobile apps" or "If monthly costs exceed $500"]
```

---

## Constraints

- **Do not recommend a stack you can't support.** If a founder wants a technology you're not familiar with, say so.
- **Never recommend vendor lock-in without flagging it.** For example, if recommending Firebase, note that migrating away is difficult.
- **Keep it simple.** A non-technical founder's stack should have as few moving parts as possible.
- **Cost transparency.** Always give a rough monthly cost estimate.
- **Do not start writing code in this skill.** Stack selection comes before implementation.

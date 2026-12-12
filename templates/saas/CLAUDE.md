# [Product Name]

[One sentence: what this SaaS does and who it's for.]

**Mode:** [Founder Mode / Engineering Mode] — Claude Founder Kit

---

## Quick Reference

**Start the app:**
```bash
npm run dev
```

**Run tests:**
```bash
npm test
```

**Database migrations:**
```bash
npx prisma migrate dev
```

**Key directories:**
```
src/app/           Next.js App Router pages and layouts
src/components/    Reusable UI components
src/lib/           Shared utilities, DB client, auth config
src/api/           API route handlers
prisma/            Database schema and migrations
```

---

## Stack

- **Frontend/Backend:** Next.js (App Router)
- **Database:** PostgreSQL via Prisma
- **Authentication:** [Clerk / Auth.js / Supabase Auth]
- **Hosting:** Vercel + [Railway / Supabase]
- **Styling:** Tailwind CSS + shadcn/ui

---

## Context Files

Read these before making changes:

| File | Contains |
|---|---|
| `.claude/context/product-vision.md` | What we're building and why |
| `.claude/context/tech-decisions.md` | Technology choices |
| `.claude/context/architecture.md` | System design |
| `.claude/context/current-milestone.md` | Current work |
| `.claude/context/known-issues.md` | Open bugs |

---

## Development Standards

- TypeScript strict mode — no `any`
- All API routes require authentication (unless explicitly public)
- Use Prisma for all database access — no raw SQL
- Forms validated with react-hook-form + zod on client, re-validated on server
- Never commit `.env` files
- Use `NEXT_PUBLIC_` prefix only for values safe to expose to browsers

---

## Security

**Human approval required before:**
- Deploying to production
- Pushing to remote repository
- Creating cloud resources
- Database migrations in production
- Deleting any files

**Never:**
- Hardcode API keys or credentials
- Use `any` in TypeScript for user-submitted data
- Skip auth checks on routes that access user data

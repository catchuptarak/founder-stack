# End-to-End Founder Journey

## "I want to build a task management app for small startup teams"

This example shows how a non-technical founder goes from idea to live product using Claude Founder Kit.

**Persona:** Maya, 32 years old, ex-marketing manager, non-technical, first-time founder.

---

## Week 1: Idea to MVP definition

### Session 1 — Getting started

Maya opens her terminal (or uses the Claude Code desktop app) and types:

```
claude
```

Then she types:

```
/founder-start
```

Claude asks:
- What's your technical background? → "Not technical at all"
- What do you want to build? → "A task app for startup teams where tasks are linked to company goals"
- What stage? → "Just starting — I have an idea"

Claude sets Founder Mode and says:
> "I'll communicate in plain English. I'll explain what I'm doing before doing it, and I'll always ask your approval before anything important happens."

Creates `.claude/context/founder-profile.md` and `.claude/context/product-vision.md`.

Recommends: "Let's first check if this idea is worth building. Would you like to do that?"

Maya says yes.

---

### Session 2 — Idea validation

Maya types `/idea-eval` (or just "let's evaluate the idea").

Claude gathers more detail and runs research:

> "Let me look at what already exists in this space..."

Findings:
- Strong competition (Asana, Linear, Notion, Trello)
- Clear differentiation opportunity: **goal alignment** is poorly solved by most tools
- Startup team size is a defensible niche
- Business model: SaaS, $15-25/user/month is standard

Verdict: **Promising but needs validation.**

> "The core idea of linking tasks to company goals is genuinely underserved. But Asana and Linear are well-funded competitors. Before building, I'd recommend talking to 10 startup founders to find out how painful this problem really is — and whether they'd pay for it. Here are 5 questions to ask them..."

Maya updates her product vision with this new clarity.

---

### Session 3 — MVP definition

After talking to 8 founders (7 confirmed the problem is real), Maya returns:

```
/mvp-define
```

Claude helps her narrow the feature list:

Maya's original list had 23 features. Claude filters them:

**MVP (must have):**
- Create goals (quarterly OKRs)
- Create tasks linked to a goal
- Mark tasks complete
- See which goals are on track

**Post-MVP:**
- Comments on tasks
- Notifications
- Integrations (Slack, Jira)
- Mobile app
- Advanced reporting

> "23 features would take 6+ months. 4 features could be live in 3-4 weeks. The question we're answering with the MVP is: will startup founders actually use this? We need to answer that before building the full vision."

Maya approves. Claude creates `.claude/context/mvp-scope.md`.

---

## Week 2-3: Technology and architecture

### Session 4 — Stack selection

```
/stack-select
```

Claude asks about budget and technical requirements.

Recommendation for a non-technical founder building a web app:
- **Frontend + Backend:** Next.js (React) on Vercel — most common stack, easiest to get help with
- **Database:** Supabase (PostgreSQL-as-a-service, includes auth)
- **Authentication:** Supabase Auth
- **Hosting:** Vercel (free tier to start)
- **Monthly cost at launch:** ~$0-25/month

> "Think of this like choosing a kitchen to cook in. Supabase provides the refrigerator and storage. Next.js is the recipes and the cooking. Vercel is the restaurant where your customers come to eat. All three work together smoothly."

Maya approves. Claude saves to `.claude/context/tech-decisions.md`.

---

### Session 5 — Architecture design

```
/arch-design
```

Claude designs the system:

```
User browser
    ↓
Next.js app (Vercel)
    ↓
Supabase
  ├── PostgreSQL database
  │   ├── goals table
  │   ├── tasks table
  │   └── users table
  └── Auth (email + Google login)
```

> "Your app has two main parts: the website your users see, and the database where their data is stored. Supabase handles both the database and login — you don't need to build those yourself."

---

## Weeks 3-6: Building the MVP

### Session 6-12 — Feature development

Maya works with Claude over several sessions:

**Session 6:** Set up project structure
```
/feature-dev Set up the Next.js project with Supabase
```

Claude shows the plan, Maya approves, project is initialized.

**Session 7:** Authentication
```
/feature-dev Add email and Google login with Supabase Auth
```

**Session 8:** Goals feature
```
/feature-dev Let users create and view quarterly goals
```

**Session 9:** Tasks feature
```
/feature-dev Let users create tasks and link them to goals
```

**Session 10:** Dashboard
```
/feature-dev Show a dashboard of goals and their progress
```

For each session, Claude:
1. Shows what it's going to build
2. Waits for approval
3. Writes the code
4. Tests that it works
5. Explains what was built in plain English

---

## Week 6: Pre-launch checks

### Session 13 — Security audit

```
/security-audit
```

Claude finds:
- **High:** Database rows not restricted by user — any logged-in user could see any company's data
- **Medium:** No rate limiting on the login endpoint
- **Low:** Missing security headers

> "The most important thing to fix is the data isolation issue. Right now, if two companies both use your app, they could technically see each other's goals. We need to add a rule that ensures each user only sees their own company's data."

```
/feature-dev Fix the data isolation issue found in the security audit
```

---

### Session 14 — Deployment

```
/deploy-guide
```

Claude produces deployment plan:
1. Set environment variables in Vercel
2. Connect Supabase database
3. Deploy preview to verify everything works
4. Approve production deployment

> "Here's what will happen when we deploy:
> 1. Your app will go live at task-align.vercel.app
> 2. The database will be ready for real data
> 3. Anyone with the link can sign up
> 
> This is the point of no return for this deployment. Shall I proceed?"

Maya approves. App goes live.

---

## Week 7+: Growth

Maya continues using the toolkit:

```
/idea-eval        # Evaluate a new feature idea
/feature-dev      # Build the next feature
/bug-investigate  # Fix issues found by beta users
/product-spec     # Write specs for roadmap features
```

---

## Key things to notice

1. **Maya never needed to understand the code** — she made product decisions, Claude made technical decisions
2. **Every step required her approval** — no surprises
3. **Explanations were always in plain English** — no jargon
4. **The scope stayed focused** — 23 features became 4, then grew incrementally
5. **Security was checked before launch** — not as an afterthought
6. **Context persisted** — Claude remembered the product vision, tech decisions and architecture across sessions

---

## Developer journey

See [example-engineering-journey.md](example-engineering-journey.md) for the same product built by an experienced developer using Engineering Mode.

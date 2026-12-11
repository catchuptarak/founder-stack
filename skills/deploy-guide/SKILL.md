---
name: deploy-guide
version: 1.0.0
description: "Plan and guide the deployment of an application. Use for: deploy my app, how do I deploy, deployment, go live, production setup, hosting, CI/CD, launch."
allowed-tools:
  - Read
  - Write
  - Bash
  - AskUserQuestion
triggers:
  - deploy-guide
  - deploy my app
  - how do I deploy
  - go live
  - production setup
  - launch
  - hosting
---

## Purpose

Guide a founder through deploying their application safely. Covers environment setup, CI/CD configuration, production checklist and launch steps.

**Human approval is required before any production deployment.**

---

## Step 1 — Read context

```bash
cat .claude/context/tech-decisions.md 2>/dev/null
cat .claude/context/architecture.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
[ -f "Dockerfile" ] && cat Dockerfile
[ -f "docker-compose.yml" ] && cat docker-compose.yml
[ -f "package.json" ] && cat package.json | grep -E '"scripts"' -A 20
```

---

## Step 2 — Pre-deployment checklist

Run through these checks before recommending deployment:

### Security (required)
- [ ] No secrets in code or git history
- [ ] `.env` files excluded from git
- [ ] `.env.example` exists with placeholder values
- [ ] Authentication working in test environment
- [ ] All inputs validated

### Configuration
- [ ] Environment variables documented
- [ ] Production values different from development
- [ ] Database connection string uses production DB
- [ ] Logging configured for production

### Application health
- [ ] App starts cleanly
- [ ] Tests pass
- [ ] Critical user journeys tested manually
- [ ] Error handling tested (bad inputs, missing data)

### Reliability
- [ ] Health check endpoint exists
- [ ] Crashes produce helpful logs
- [ ] Database migrations are safe to run

---

## Step 3 — Deployment plan

**Always show the deployment plan and get approval before proceeding.**

```markdown
## Deployment Plan

### Target Environment
[Hosting provider, region]

### What Will Change
1. [Step]
2. [Step]

### What Could Go Wrong
1. [Risk] → [Mitigation]

### Rollback Plan
[How to undo if something goes wrong]

### Estimated Time
[How long deployment will take]

### Approval Required
⚠️ Please confirm you want to proceed with this deployment.
```

**For non-technical founders, explain in plain English:**
> "Deploying means putting your app on the internet where real users can reach it. Once we do this, it's live. I'll walk you through each step and we'll verify everything is working before we tell anyone about it."

---

## Step 4 — Environment setup (by provider)

### Vercel (Next.js / static)
```bash
# Install Vercel CLI
npm install -g vercel

# Deploy preview first
vercel  # Follow prompts

# Production deployment (REQUIRES APPROVAL)
# vercel --prod
```

### Railway (backend / full-stack)
```bash
# Install Railway CLI
npm install -g @railway/cli

# Login and initialize
railway login
railway init

# Deploy preview
railway up

# Link production environment and deploy (REQUIRES APPROVAL)
# railway environment production && railway up
```

### Fly.io (Docker-based)
```bash
# Install flyctl
# macOS: brew install flyctl

# Launch (creates fly.toml)
fly launch

# Deploy (REQUIRES APPROVAL)
# fly deploy
```

---

## Step 5 — Environment variables

Help the founder set production environment variables:

```bash
# Show what env vars are needed (never show values)
grep -rn "process\.env\.\|os\.getenv\|os\.environ" . \
  --include="*.py" --include="*.ts" --include="*.js" 2>/dev/null | \
  grep -v node_modules | grep -v test | \
  grep -oP "(?<=process\.env\.)[A-Z_]+" 2>/dev/null | sort -u || \
  grep -oP "(?<=os\.getenv\(['\"])[A-Z_]+" 2>/dev/null | sort -u
```

Write an `.env.example` if one doesn't exist:

```bash
[ -f ".env.example" ] || echo "Need to create .env.example"
```

---

## Step 6 — Post-deployment verification

After deployment (after approval):

```bash
# Check the app is responding
curl -s -o /dev/null -w "%{http_code}" https://[your-domain]/health

# Check logs
# (provider-specific commands shown here)
```

---

## Step 7 — Monitoring setup

Recommend minimal monitoring:

**Free tier:**
- UptimeRobot (free uptime monitoring, alerts you if site goes down)
- Provider-native logs (Vercel/Railway/Fly all have log viewers)

**Paid (when you have users):**
- Sentry (error tracking, $26/month)
- Datadog or Better Stack

---

## Constraints

- **NEVER deploy to production without explicit founder approval** — always show the plan first
- **NEVER hardcode production credentials** — only use environment variables
- **NEVER deploy directly from main branch without tests passing**
- **Always create a rollback plan** before deploying
- **Stop and ask if anything looks wrong** — do not proceed through errors

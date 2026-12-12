---
name: performance-audit
version: 1.0.0
description: "Audit a web application or API for performance problems. Use for: performance audit, slow app, slow API, page load speed, optimize, latency, slow queries, make it faster."
allowed-tools:
  - Read
  - Bash
triggers:
  - performance-audit
  - slow app
  - slow API
  - page load speed
  - optimize
  - slow queries
  - make it faster
  - latency issues
---

## Purpose

Identify performance bottlenecks in a web application or API, prioritize them by user impact, and recommend targeted fixes. Focus on issues that actually affect users, not theoretical optimization.

---

## Step 1 — Read context

```bash
cat .claude/context/tech-decisions.md 2>/dev/null
cat .claude/context/architecture.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
```

---

## Step 2 — Understand the problem

Ask:
1. **What's slow?** (Page load, specific action, API call, background job)
2. **How slow is it?** (Seconds? Specific numbers?)
3. **Is it always slow or sometimes?** (Always slow = likely code/query issue. Sometimes = likely resource contention or external service)
4. **When did it start being slow?** (After a specific change? Always been slow? After more data?)

---

## Step 3 — Identify bottlenecks

### Database query analysis

```bash
# Find N+1 query patterns (fetching related records in a loop)
grep -rn "for.*in.*\.all()\|for.*in.*\.find\|\.map.*await" . --include="*.py" --include="*.ts" 2>/dev/null | grep -v node_modules | grep -v test | head -20

# Find unindexed query patterns
grep -rn "\.filter\|WHERE\|\.find_by\|\.where" . --include="*.py" --include="*.ts" 2>/dev/null | grep -v node_modules | head -20

# Prisma/ORM query issues
grep -rn "include:\|select:\|findMany\|findAll" . --include="*.ts" --include="*.py" 2>/dev/null | grep -v node_modules | head -20
```

### Frontend bundle analysis

```bash
# Check bundle size configuration
[ -f "next.config.*" ] && cat next.config.*
[ -f "vite.config.*" ] && cat vite.config.*

# Find large imports
grep -rn "import \* as\|require(" . --include="*.ts" --include="*.tsx" 2>/dev/null | grep -v node_modules | grep -v test | head -20
```

### API response analysis

```bash
# Find unoptimized endpoints returning large datasets
grep -rn "findAll\|\.all()\|SELECT \*" . --include="*.py" --include="*.ts" 2>/dev/null | grep -v node_modules | grep -v test | head -15

# Find missing pagination
grep -rn "async.*get.*\|router\.get" . --include="*.py" --include="*.ts" 2>/dev/null | grep -v node_modules | head -20
```

---

## Step 4 — Read hot paths

Read the code for the slow operation. Look for:

**Database patterns:**
- Queries inside loops (N+1)
- `SELECT *` returning all columns when only a few are needed
- Missing `WHERE` conditions loading full tables
- Missing indexes on filtered columns
- Multiple sequential queries that could be combined or run in parallel

**API patterns:**
- Synchronous operations that could be async
- Blocking external API calls on the request path
- No pagination on list endpoints
- Large response bodies with unnecessary data

**Frontend patterns:**
- Large JavaScript bundles (> 200KB gzipped for initial load)
- Rendering large lists without virtualization
- Waterfalls of sequential API calls
- Missing caching for static data

---

## Step 5 — Produce findings

```markdown
## Performance Audit: [Application Name]

### Symptoms Reported
[What is slow and by how much]

### Root Causes Found

#### Critical (Likely causes of reported slowness)

| Issue | Location | Impact | Fix |
|---|---|---|---|
| [Issue] | [File:line] | [Estimated improvement] | [How to fix] |

#### High Impact (Fix after critical)

| Issue | Location | Effort | Expected Gain |
|---|---|---|---|
| [Issue] | [File] | [Small/Med/Large] | [Estimated improvement] |

#### Low Impact / Good Practice

| Issue | Suggestion |
|---|---|
| [Issue] | [Improvement] |

---

### Quick Fixes (< 2 hours each)
1. Add index on `[table].[column]` — likely 10x speedup on `[query]`
2. Add pagination to `[endpoint]`
3. [Other quick fix]

---

### Measurement Plan
Before making changes, establish a baseline:
- Current response time for [operation]: [X]ms
- Target: [Y]ms
- How to measure: [tool/method]

Measure again after each fix to confirm improvement.

---

### What Not to Optimize Yet
1. [Thing] — [Why it's premature]
```

---

## Founder Mode guidance

Explain performance tradeoffs:
> "Performance optimization follows the 80/20 rule — usually 20% of the code causes 80% of the slowness. We want to find and fix that 20% rather than spending time on things that won't matter to your users. The most common culprits in early-stage products are database queries and large data responses."

---

## Constraints

- **Measure before optimizing.** Don't guess — identify what's actually slow.
- **Prioritize user-facing performance.** A slow background job matters less than a slow page load.
- **Don't optimize prematurely.** If the app serves < 100 users, most performance work is premature.
- **This skill produces findings only.** Use `/feature-dev` to implement fixes.
- **State performance claims with evidence.** Don't say "this will be 10x faster" without a basis.

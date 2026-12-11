---
name: arch-design
version: 1.0.0
description: "Design a system architecture for a new product, or review and improve the architecture of an existing one. Use for: architecture design, architecture review, system design, technical architecture, how should I structure this, component design."
allowed-tools:
  - Read
  - Write
  - Bash
  - AskUserQuestion
triggers:
  - arch-design
  - architecture design
  - architecture review
  - system design
  - how should I structure this
  - technical architecture
---

## Purpose

Design a clear, maintainable architecture for a product. For new projects, produce a blueprint before implementation. For existing projects, assess the current state and recommend improvements.

This skill produces:
- A system architecture overview
- Component map with responsibilities
- Data flow description
- Key technology decisions
- A list of risks and trade-offs

---

## Step 1 — Read context

```bash
cat .claude/context/mvp-scope.md 2>/dev/null
cat .claude/context/tech-decisions.md 2>/dev/null
cat .claude/context/product-vision.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
```

If this is an existing repository, run a discovery scan:

```bash
# Map existing structure
find . -type f -name "*.py" -o -name "*.ts" -o -name "*.tsx" -o -name "*.js" | grep -v node_modules | grep -v .git | head -50
[ -f "package.json" ] && cat package.json
[ -f "pyproject.toml" ] && cat pyproject.toml | head -30
# Find entry points
find . -name "main.py" -o -name "index.ts" -o -name "app.py" -o -name "server.ts" 2>/dev/null | grep -v node_modules
```

---

## Step 2 — Understand requirements (new projects)

For new projects, clarify:

1. **Scale expectations:** How many users at launch? In 6 months? In 2 years?
2. **Data sensitivity:** Does the product store personal or sensitive data?
3. **Real-time requirements:** Does anything need to happen instantly (chat, live updates)?
4. **Integration needs:** Does it connect to external services? Which ones?
5. **Team size:** Solo founder or small team?

---

## Step 3 — Assess existing architecture (existing projects)

For existing repositories:

```bash
# Count lines of code by language
find . -name "*.py" | grep -v __pycache__ | xargs wc -l 2>/dev/null | tail -1
find . -name "*.ts" -o -name "*.tsx" | grep -v node_modules | xargs wc -l 2>/dev/null | tail -1

# Find route/endpoint definitions
grep -rn "app.get\|app.post\|@router\|@app.route\|router.get\|router.post" . --include="*.py" --include="*.ts" --include="*.js" | grep -v node_modules | head -30

# Find database models
find . -name "models.py" -o -name "schema.ts" -o -name "schema.prisma" 2>/dev/null | grep -v node_modules

# Find environment variable usage
grep -rn "process.env\|os.getenv\|os.environ" . --include="*.py" --include="*.ts" --include="*.js" | grep -v node_modules | grep -v test | head -20
```

---

## Step 4 — Design or assess architecture

### New project architecture template

```markdown
## System Architecture: [Product Name]

### Overview
[2-3 sentence plain-English description]

### Component Map

| Component | Responsibility | Technology |
|---|---|---|
| Frontend | [What it does] | [Tech] |
| Backend API | [What it does] | [Tech] |
| Database | [What it stores] | [Tech] |
| Authentication | [How users log in] | [Tech] |
| File Storage (if needed) | [What files] | [Tech] |
| Background Jobs (if needed) | [What runs async] | [Tech] |

### Request Flow
1. User takes action in browser
2. Frontend sends request to backend API
3. Backend validates input and processes request
4. Backend reads/writes database
5. Backend returns response
6. Frontend updates UI

### Data Architecture
[Key entities and their relationships — keep it simple]

### External Integrations
| Service | Purpose | Notes |
|---|---|---|
| [Service] | [Why] | [Cost/limits] |

### Security Boundaries
- Authentication: [Where user identity is verified]
- Authorization: [What users can and cannot do]
- Data encryption: [What is encrypted and where]

### Deployment Architecture
[Where each component runs]

### Scaling Path
[Current: single instance | Future: how to scale if needed]
```

### Existing project assessment

```markdown
## Architecture Assessment: [Project Name]

### Current State
[Summary of what exists]

### Strengths
1. [Good patterns/decisions]

### Gaps
1. [Missing capabilities]

### Technical Debt
| Item | Severity | Effort to Fix | Priority |
|---|---|---|---|
| [Issue] | High/Medium/Low | Small/Medium/Large | Now/Soon/Later |

### Recommendations

#### Immediate (before next feature)
1. [Action]

#### Short-term (this sprint)
1. [Action]

#### Medium-term (next month)
1. [Action]
```

---

## Step 5 — Save architecture

Write to `.claude/context/architecture.md`.

---

## Founder Mode guidance

When in Founder Mode, add analogies:

> "Think of your app like a restaurant:
> - The **frontend** is the dining room — what your customers see
> - The **backend API** is the kitchen — where the work happens
> - The **database** is the storeroom — where everything is kept
> - **Authentication** is the front door with a bouncer — only the right people get in"

---

## Constraints

- **Do not over-engineer.** For a solo founder's first product, a simple two-tier architecture (frontend + database-as-a-service) is often the right answer.
- **Flag security concerns clearly.** If a proposed architecture has security risks, name them.
- **Do not start implementing.** This skill produces a design, not code. Implementation starts with `/feature-dev`.
- **Be honest about complexity.** If a founder wants something that is genuinely complex to build, say so and explain the implications.

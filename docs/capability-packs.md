# Capability Packs

Capability packs let you install a focused subset of skills and agents for a specific role or workflow. Install one pack for a quick setup, or install multiple packs to combine capabilities.

---

## Available packs

### Founder Essentials
*Best for: non-technical founders just starting out*

Covers the complete product journey from idea to MVP definition.

```bash
./install.sh --pack=founder-essentials
```

**Includes:** `/founder-start`, `/idea-eval`, `/mvp-define`, `/product-spec`, `/product-roadmap`, `/growth-plan`
**Agents:** startup-advisor, product-manager

---

### Product Management
*Best for: product managers and founders defining what to build*

Feature specifications, roadmapping, UX evaluation.

```bash
./install.sh --pack=product-management
```

**Includes:** `/product-spec`, `/product-roadmap`, `/ux-review`, `/idea-eval`, `/mvp-define`
**Agents:** product-manager, startup-advisor

---

### Software Engineering
*Best for: developers building features day-to-day*

Core engineering workflow: build, debug, review, test, refactor.

```bash
./install.sh --pack=software-engineering
```

**Includes:** `/feature-dev`, `/bug-investigate`, `/code-review`, `/test-write`, `/refactor`
**Agents:** staff-engineer

---

### Backend Engineering
*Best for: backend developers and system designers*

Architecture, database, API design, and performance.

```bash
./install.sh --pack=backend-engineering
```

**Includes:** `/arch-design`, `/database-design`, `/api-design`, `/performance-audit`
**Agents:** software-architect

---

### Frontend Engineering
*Best for: frontend developers and UI builders*

Stack selection, UX review, and frontend implementation.

```bash
./install.sh --pack=frontend-engineering
```

**Includes:** `/stack-select`, `/ux-review`
**Agents:** frontend-engineer

---

### AI Engineering
*Best for: developers building AI-powered features*

LLM integration, RAG pipelines, prompt engineering, cost management.

```bash
./install.sh --pack=ai-engineering
```

**Includes:** `/ai-feature`
**Agents:** ai-engineer

---

### Security
*Best for: security reviews before launch or on demand*

Comprehensive security audit, vulnerability detection, secrets scanning.

```bash
./install.sh --pack=security
```

**Includes:** `/security-audit`
**Agents:** security-engineer

---

### DevOps and Deployment
*Best for: deploying and operating software products*

Deployment planning, CI/CD, monitoring, infrastructure guidance.

```bash
./install.sh --pack=devops-deployment
```

**Includes:** `/deploy-guide`
**Agents:** devops-engineer

---

### Growth and Business
*Best for: founders focused on acquiring and retaining users*

Go-to-market strategy, acquisition channels, retention, roadmapping.

```bash
./install.sh --pack=growth-business
```

**Includes:** `/growth-plan`, `/product-roadmap`, `/idea-eval`
**Agents:** growth-advisor, startup-advisor

---

### Design and UX
*Best for: improving user experience and accessibility*

UX review, accessibility, UI guidance, product specifications.

```bash
./install.sh --pack=design-ux
```

**Includes:** `/ux-review`, `/product-spec`
**Agents:** frontend-engineer, product-manager

---

## Combining packs

Packs can be installed together — no conflicts:

```bash
./install.sh --pack=founder-essentials
./install.sh --pack=software-engineering
./install.sh --pack=ai-engineering
```

Or install everything at once:

```bash
./install.sh
```

---

## Creating custom packs

Custom packs live in the `packs/` directory. Each pack is a simple shell script that defines which skills and agents to include:

```bash
# packs/my-custom-pack.sh
PACK_NAME="My Custom Pack"
PACK_VERSION="1.0.0"
PACK_DESCRIPTION="Custom pack for my team's workflow"

PACK_SKILLS=(
  "feature-dev"
  "code-review"
  "security-audit"
)

PACK_AGENTS=(
  "staff-engineer.md"
  "security-engineer.md"
)
```

Install it:
```bash
./install.sh --pack=my-custom-pack
```

---

## Removing a pack

```bash
./uninstall.sh --pack=ai-engineering
```

Removes only the skills and agents in that pack. Other installed skills and agents are unaffected.

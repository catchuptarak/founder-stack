# Changelog

All notable changes to Claude Founder Kit are documented here.

Format follows [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

---

## [1.0.0] — 2026-12-11

### Added

**Skills**
- `founder-start` — Founder onboarding and project initialization
- `idea-eval` — Business idea evaluation and market research
- `mvp-define` — Minimum viable product scope definition
- `product-spec` — Feature specification writing
- `stack-select` — Technology stack recommendation
- `arch-design` — System architecture design and review
- `feature-dev` — Feature planning and implementation
- `code-review` — Code quality and security review
- `bug-investigate` — Bug diagnosis and root cause analysis
- `security-audit` — Comprehensive security review
- `ai-feature` — AI-powered feature design and implementation
- `deploy-guide` — Deployment planning and execution

**Agents**
- `startup-advisor` — Strategic business guidance
- `product-manager` — Product decisions and prioritization
- `software-architect` — Architecture design and review
- `staff-engineer` — Senior engineering code review
- `security-engineer` — Security analysis and guidance
- `ai-engineer` — AI feature design and implementation
- `devops-engineer` — Infrastructure and deployment
- `technical-writer` — Documentation creation

**Infrastructure**
- Two operating modes: Founder Mode and Engineering Mode
- Project memory system (`.claude/context/` files)
- Project templates for new projects
- Context templates: founder-profile, product-vision, tech-decisions, current-milestone, known-issues
- Installation script (`install.sh`) with dry-run support
- Uninstall script (`uninstall.sh`)
- Validation script (`validate.sh`)

**Documentation**
- Getting started guide
- Skills reference guide
- Creating custom skills guide
- End-to-end founder journey example

---

## [1.1.0] — 2026-12-11

### Added

**Skills (8 new)**
- `product-roadmap` — Now/Next/Later roadmap with prioritization
- `database-design` — Database schema design for PostgreSQL, Supabase, Prisma
- `api-design` — REST API specification with error formats and security checklist
- `test-write` — Unit and integration test writing (Python + TypeScript)
- `refactor` — Safe code refactoring with behavior preservation checks
- `ux-review` — User interface and flow usability review
- `performance-audit` — Application performance bottleneck identification
- `growth-plan` — User acquisition strategy and channel selection

**Agents (2 new)**
- `frontend-engineer` — React, Next.js, TypeScript, accessibility specialist
- `growth-advisor` — User acquisition, retention, and go-to-market strategist

**Capability Packs (10 new)**
- `founder-essentials` — Core onboarding, idea validation, MVP, roadmap
- `product-management` — Specs, roadmap, UX review
- `software-engineering` — Feature dev, debugging, code review, testing
- `backend-engineering` — Architecture, database, API design, performance
- `frontend-engineering` — Stack selection, UX review
- `ai-engineering` — LLM integration, RAG, prompt engineering
- `security` — Security audit and vulnerability detection
- `devops-deployment` — Deployment planning and CI/CD
- `growth-business` — Go-to-market and user acquisition
- `design-ux` — User experience review and product specs

**Installation and Integration**
- `init-project.sh` — New project initialization script with mode selection, context creation, .env.example generation
- `integrate-project.sh` — Existing project integration with auto-detection of stack, conventions, and existing Claude config
- `install.sh` — Updated with `--pack=<name>` and `--list-packs` flags
- `uninstall.sh` — Updated with `--pack=<name>` flag for selective removal
- Pack installation framework (`packs/` directory)

**Templates (4 new CLAUDE.md templates)**
- `templates/saas/CLAUDE.md` — Next.js + Supabase SaaS template
- `templates/ai-app/CLAUDE.md` — FastAPI + Claude AI application template
- `templates/api-only/CLAUDE.md` — API-only backend template
- `templates/existing-repo/CLAUDE.md` — Existing project integration template

**Documentation (6 new guides)**
- `docs/installation-guide.md` — All installation methods, Windows support
- `docs/capability-packs.md` — Pack reference and custom pack creation
- `docs/founder-mode.md` — Complete non-technical founder walkthrough
- `docs/engineering-mode.md` — Technical depth and advanced usage
- `docs/agents-guide.md` — All 10 agents with use cases and behaviors
- `docs/project-memory.md` — Context system, isolation, sharing with teams
- `docs/example-engineering-journey.md` — Full technical founder example

**Example content**
- `examples/task-manager/README.md` — Founder journey example overview
- `examples/ai-research-tool/README.md` — Engineering journey example overview

### Changed

- `install.sh` — Now installs all 20 skills and 10 agents; supports pack installation
- `uninstall.sh` — Supports selective pack removal
- `validate.sh` — Validates all 20 skills, 10 agents, packs, and new scripts
- `README.md` — Updated with full scope, new structure, new quick-start options

## [Unreleased]

### Planned

- Interactive terminal installer with pack selection menu
- GitHub Actions CI/CD example configurations
- PowerShell installer for Windows (native, no WSL required)
- Project analytics — session summaries and progress tracking
- Multi-workspace context sync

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

## [Unreleased]

### Planned

- Project initialization wizard (interactive `init` command)
- More project templates: SaaS, AI app, API-only, landing page
- Engineering journey example
- Agents guide documentation
- Project memory guide
- GitHub Actions CI/CD examples
- Windows (PowerShell) installation support

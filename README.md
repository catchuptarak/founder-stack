# Claude Founder Kit

**Turn ideas into software products with AI assistance — whether you can code or not.**

Claude Founder Kit is an open-source toolkit for [Claude Code](https://claude.ai/code) that provides skills, agents, templates and guided workflows covering the entire product development lifecycle: from idea validation through architecture, development, security, deployment and growth.

---

## Who this is for

| Person | How it helps |
|---|---|
| **Non-technical founder** | Translate business ideas into working products without needing to write code yourself |
| **Technical founder** | Accelerate development with engineering guardrails, architecture reviews and specialized AI agents |
| **Solo developer / indie hacker** | Move faster with a full team's worth of AI assistance |
| **Early-stage startup team** | Shared workflows for product, engineering and design |
| **Product manager** | Write better specifications and bridge the gap with engineering |

---

## What's included

- **20 skills** covering idea evaluation, MVP definition, architecture design, database design, API design, feature development, code review, testing, refactoring, security auditing, AI engineering, UX review, performance auditing, growth planning, deployment and more
- **10 specialized agents** (startup advisor, product manager, software architect, staff engineer, security engineer, AI engineer, frontend engineer, devops engineer, growth advisor, technical writer)
- **10 capability packs** — install only what you need by role or workflow
- **5 project templates** (SaaS, AI application, API-only, existing repo integration, new project)
- **Two operating modes** — Founder Mode (plain English) and Engineering Mode (technical depth)
- **Project memory system** — context persists across Claude Code sessions
- **Project initialization scripts** — `init-project.sh` for new projects, `integrate-project.sh` for existing repos
- **Installation scripts** for macOS, Linux and Windows (bash + manual)

---

## Quick start

### Prerequisites

- [Claude Code](https://claude.ai/code) installed (`npm install -g @anthropic-ai/claude-code`)
- An [Anthropic account](https://console.anthropic.com) with API access

### Install (global — recommended)

```bash
git clone https://github.com/your-org/claude-founder-kit.git ~/.claude-founder-kit
cd ~/.claude-founder-kit && ./install.sh
```

### Start a new project

```bash
mkdir my-product && cd my-product
~/.claude-founder-kit/init-project.sh .   # initialize project context
claude                                     # start Claude Code
# Then type: /founder-start
```

### Integrate into an existing project

```bash
cd my-existing-project
~/.claude-founder-kit/integrate-project.sh .  # auto-detect stack, create context
claude
# Then type: /arch-design  (to understand the existing architecture)
```

### Install only what you need (capability packs)

```bash
./install.sh --list-packs           # see available packs
./install.sh --pack=ai-engineering  # install AI engineering pack only
```

---

## Operating modes

### Founder Mode
*For non-technical founders and product people.*

- Claude communicates in plain English
- Explains what it is about to do and why
- Recommends sensible defaults
- Flags risks and costs before acting
- Asks for approval before consequential steps

### Engineering Mode
*For developers and technical founders.*

- Detailed architectural analysis
- Trade-off documentation
- Code-level recommendations
- Advanced configuration support

Switch modes at any time: tell Claude "switch to Founder Mode" or "switch to Engineering Mode".

---

## Skill reference

| Skill | Description |
|---|---|
| `/founder-start` | Onboard and set up your project |
| `/idea-eval` | Validate a business idea |
| `/mvp-define` | Define your minimum viable product |
| `/product-spec` | Write a feature specification |
| `/product-roadmap` | Build a Now/Next/Later roadmap |
| `/stack-select` | Choose the right technology stack |
| `/arch-design` | Design or review system architecture |
| `/database-design` | Design a database schema |
| `/api-design` | Design a REST API specification |
| `/feature-dev` | Plan and build a feature |
| `/code-review` | Review code quality and security |
| `/bug-investigate` | Diagnose and fix a bug |
| `/test-write` | Write unit and integration tests |
| `/refactor` | Improve code structure without changing behavior |
| `/security-audit` | Comprehensive security review |
| `/ai-feature` | Build an AI-powered feature |
| `/ux-review` | Review UI/UX for usability and conversion |
| `/performance-audit` | Identify performance bottlenecks |
| `/growth-plan` | Build a user acquisition strategy |
| `/deploy-guide` | Plan and execute deployment |

---

## Repository structure

```
claude-founder-kit/
├── CLAUDE.md                        # Core instructions for Claude
├── CONTRIBUTING.md                  # How to contribute
├── SECURITY.md                      # Security policy
├── install.sh                       # Global installation script
├── uninstall.sh                     # Uninstall script
├── validate.sh                      # Validate installation
├── init-project.sh                  # Initialize a new project
├── integrate-project.sh             # Integrate into an existing project
├── skills/                          # 20 reusable skill definitions
│   ├── founder-start/SKILL.md
│   ├── idea-eval/SKILL.md
│   ├── mvp-define/SKILL.md
│   ├── product-spec/SKILL.md
│   ├── product-roadmap/SKILL.md
│   ├── stack-select/SKILL.md
│   ├── arch-design/SKILL.md
│   ├── database-design/SKILL.md
│   ├── api-design/SKILL.md
│   ├── feature-dev/SKILL.md
│   ├── code-review/SKILL.md
│   ├── bug-investigate/SKILL.md
│   ├── test-write/SKILL.md
│   ├── refactor/SKILL.md
│   ├── security-audit/SKILL.md
│   ├── ai-feature/SKILL.md
│   ├── ux-review/SKILL.md
│   ├── performance-audit/SKILL.md
│   ├── growth-plan/SKILL.md
│   └── deploy-guide/SKILL.md
├── packs/                           # 10 capability packs
│   ├── founder-essentials.sh
│   ├── product-management.sh
│   ├── software-engineering.sh
│   ├── backend-engineering.sh
│   ├── frontend-engineering.sh
│   ├── ai-engineering.sh
│   ├── security.sh
│   ├── devops-deployment.sh
│   ├── growth-business.sh
│   └── design-ux.sh
├── .claude/
│   └── agents/                      # 10 specialized AI agents
│       ├── startup-advisor.md
│       ├── product-manager.md
│       ├── software-architect.md
│       ├── staff-engineer.md
│       ├── security-engineer.md
│       ├── ai-engineer.md
│       ├── devops-engineer.md
│       ├── technical-writer.md
│       ├── frontend-engineer.md
│       └── growth-advisor.md
├── templates/                       # Project starter templates
│   ├── new-project/                 # Empty project initialization
│   ├── saas/                        # SaaS application
│   ├── ai-app/                      # AI-powered application
│   ├── api-only/                    # Backend API
│   └── existing-repo/               # Existing project integration
├── docs/                            # Documentation
│   ├── getting-started.md
│   ├── installation-guide.md
│   ├── capability-packs.md
│   ├── founder-mode.md
│   ├── engineering-mode.md
│   ├── skills-guide.md
│   ├── agents-guide.md
│   ├── creating-skills.md
│   ├── project-memory.md
│   ├── example-founder-journey.md
│   └── example-engineering-journey.md
└── examples/                        # Worked examples
    ├── task-manager/                # Non-technical founder
    └── ai-research-tool/            # Technical founder
```

---

## Documentation

| Guide | Description |
|---|---|
| [Getting started](docs/getting-started.md) | Installation and first steps |
| [Installation guide](docs/installation-guide.md) | All installation methods including packs |
| [Capability packs](docs/capability-packs.md) | Install by role or workflow |
| [Founder Mode guide](docs/founder-mode.md) | Complete walkthrough for non-technical founders |
| [Engineering Mode guide](docs/engineering-mode.md) | Technical depth and advanced usage |
| [Skills guide](docs/skills-guide.md) | Reference for all available skills |
| [Agents guide](docs/agents-guide.md) | Reference for all specialized agents |
| [Creating skills](docs/creating-skills.md) | How to build your own skills |
| [Project memory](docs/project-memory.md) | How context persists across sessions |
| [Founder journey example](docs/example-founder-journey.md) | End-to-end example for non-technical founders |
| [Engineering journey example](docs/example-engineering-journey.md) | End-to-end example for developers |

---

## Contributing

Contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting a pull request.

---

## License

MIT License — Copyright (c) 2026 Tharak Sreedharan. See [LICENSE](LICENSE) for details.

---

## Security

Please do not report security vulnerabilities as public issues. See [SECURITY.md](SECURITY.md).

---

## Author

Created and maintained by [Tharak Sreedharan](https://github.com/catchuptarak).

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

- **18 skills** covering idea evaluation, MVP definition, architecture design, feature development, code review, security auditing, AI engineering, deployment and more
- **9 specialized agents** (startup advisor, product manager, software architect, security engineer, AI engineer, etc.)
- **5 project templates** (SaaS, AI application, API-only, landing page, existing repo integration)
- **Two operating modes** — Founder Mode (plain English) and Engineering Mode (technical depth)
- **Project memory system** — context persists across Claude Code sessions
- **Installation scripts** for macOS, Linux and Windows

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
claude  # starts Claude Code
# Then type: /founder-start
```

### Integrate into an existing project

```bash
cd my-existing-project
claude
# Then type: /founder-start existing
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
| `/stack-select` | Choose the right technology stack |
| `/arch-design` | Design or review system architecture |
| `/feature-dev` | Plan and build a feature |
| `/code-review` | Review code quality and security |
| `/bug-investigate` | Diagnose and fix a bug |
| `/security-audit` | Comprehensive security review |
| `/ai-feature` | Build an AI-powered feature |
| `/deploy-guide` | Plan and execute deployment |

---

## Repository structure

```
claude-founder-kit/
├── CLAUDE.md                   # Core instructions for Claude
├── CONTRIBUTING.md             # How to contribute
├── SECURITY.md                 # Security policy
├── install.sh                  # Global installation script
├── uninstall.sh                # Uninstall script
├── validate.sh                 # Validate installation
├── skills/                     # Reusable skill definitions
│   ├── founder-start/SKILL.md
│   ├── idea-eval/SKILL.md
│   ├── mvp-define/SKILL.md
│   ├── product-spec/SKILL.md
│   ├── stack-select/SKILL.md
│   ├── arch-design/SKILL.md
│   ├── feature-dev/SKILL.md
│   ├── code-review/SKILL.md
│   ├── bug-investigate/SKILL.md
│   ├── security-audit/SKILL.md
│   ├── ai-feature/SKILL.md
│   └── deploy-guide/SKILL.md
├── .claude/
│   ├── agents/                 # Specialized AI agents
│   └── commands/               # Reusable command definitions
├── templates/                  # Project starter templates
│   ├── new-project/            # Empty project initialization
│   ├── saas/                   # SaaS application
│   ├── ai-app/                 # AI-powered application
│   ├── api-only/               # Backend API
│   └── existing-repo/          # Existing project integration
├── docs/                       # Detailed documentation
│   ├── getting-started.md
│   ├── founder-mode.md
│   ├── engineering-mode.md
│   ├── skills-guide.md
│   ├── agents-guide.md
│   ├── creating-skills.md
│   ├── project-memory.md
│   ├── example-founder-journey.md
│   └── example-engineering-journey.md
└── examples/                   # Complete worked examples
    ├── task-manager/           # Non-technical founder example
    └── ai-research-tool/       # Technical founder example
```

---

## Documentation

| Guide | Description |
|---|---|
| [Getting started](docs/getting-started.md) | Installation and first steps |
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

MIT License — see [LICENSE](LICENSE) for details.

---

## Security

Please do not report security vulnerabilities as public issues. See [SECURITY.md](SECURITY.md).

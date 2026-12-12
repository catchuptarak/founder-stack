# Installation Guide

This guide covers all installation methods for Claude Founder Kit.

---

## Prerequisites

1. **Claude Code** — `npm install -g @anthropic-ai/claude-code`
2. **Anthropic account** with API access — [console.anthropic.com](https://console.anthropic.com)
3. **Git** (for the recommended install method)

---

## Method 1: Global installation (recommended)

Install once — works across all your projects.

```bash
git clone https://github.com/your-org/claude-founder-kit.git ~/.claude-founder-kit
cd ~/.claude-founder-kit
./install.sh
```

This copies skills to `~/.claude/skills/` and agents to `~/.claude/agents/`. Both are automatically available in every project you work on.

**Verify the installation:**
```bash
./validate.sh --installed
```

---

## Method 2: Install a specific capability pack

Install only the skills and agents you need.

```bash
# See available packs
./install.sh --list-packs

# Install a specific pack
./install.sh --pack=founder-essentials
./install.sh --pack=ai-engineering
./install.sh --pack=security
```

**Available packs:**

| Pack | Contents |
|---|---|
| `founder-essentials` | Onboarding, idea validation, MVP, product spec, roadmap |
| `product-management` | Specs, roadmap, UX review, idea evaluation |
| `software-engineering` | Feature dev, debugging, code review, testing, refactoring |
| `backend-engineering` | Architecture, database design, API design, performance |
| `frontend-engineering` | Stack selection, UX review, frontend agent |
| `ai-engineering` | LLM integration, RAG, agents, prompt engineering |
| `security` | Security audit, vulnerability detection |
| `devops-deployment` | Deployment planning, CI/CD, monitoring |
| `growth-business` | Growth planning, go-to-market, acquisition |
| `design-ux` | UX review, accessibility, product specs |

---

## Method 3: Project-level installation

Install into a specific project only (not globally available).

```bash
cd /path/to/your-project
git clone https://github.com/your-org/claude-founder-kit.git .claude-founder-kit
./.claude-founder-kit/install.sh --skills-only  # Installs to ~/.claude/ — global
```

Or to keep skills local to the project, copy manually:
```bash
mkdir -p .claude/skills .claude/agents
cp -r .claude-founder-kit/skills/security-audit .claude/skills/
cp .claude-founder-kit/.claude/agents/security-engineer.md .claude/agents/
```

---

## Method 4: Manual installation

Copy specific files directly.

```bash
# Single skill
mkdir -p ~/.claude/skills/security-audit
cp skills/security-audit/SKILL.md ~/.claude/skills/security-audit/

# Single agent
cp .claude/agents/startup-advisor.md ~/.claude/agents/
```

---

## Method 5: Updating an existing installation

```bash
cd ~/.claude-founder-kit
git pull
./install.sh
```

The installer creates backups of existing files before overwriting (`filename.bak.YYYYMMDD-HHMMSS`).

---

## Method 6: Uninstalling

```bash
cd ~/.claude-founder-kit
./uninstall.sh           # Remove all skills and agents
./uninstall.sh --dry-run # Preview what would be removed

# Remove specific pack
./uninstall.sh --pack=ai-engineering
```

This removes globally installed files only. Project-level `.claude/` directories are not touched.

To remove project context:
```bash
rm -rf /path/to/project/.claude
```

---

## Idempotency

All installation operations are safe to run multiple times:
- Running `./install.sh` twice does not corrupt anything
- Existing files are backed up before overwriting
- Running on an already-installed system produces the same result

---

## Project initialization

After installing globally, initialize individual projects:

**New project:**
```bash
mkdir my-product && cd my-product
./init-project.sh .
# Then: claude → /founder-start
```

**Existing project:**
```bash
cd my-existing-project
./integrate-project.sh .
# Then: claude → /arch-design
```

Both scripts support `--dry-run` to preview changes.

---

## Windows

The installation scripts are bash-based. On Windows:

1. Use **WSL2** (Windows Subsystem for Linux) — recommended
2. Or use **Git Bash** (included with Git for Windows)
3. Or copy files manually using the Method 4 approach

```powershell
# PowerShell alternative (manual copy)
New-Item -ItemType Directory -Force "$env:USERPROFILE\.claude\skills\founder-start"
Copy-Item "skills\founder-start\SKILL.md" "$env:USERPROFILE\.claude\skills\founder-start\"
```

---

## Validation

Always validate after installation:

```bash
./validate.sh           # Full validation
./validate.sh --repo    # Repository files only
./validate.sh --installed  # Installed files only
```

A clean installation shows all checks passing with no errors.

#!/usr/bin/env bash
# Claude Founder Kit — Global Installation Script
# Installs skills and agents globally to ~/.claude/
# Safe to run multiple times (idempotent)
#
# Usage:
#   ./install.sh              # Install everything
#   ./install.sh --dry-run    # Preview what would be installed
#   ./install.sh --skills-only
#   ./install.sh --agents-only

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${HOME}/.claude"
SKILLS_DIR="${CLAUDE_DIR}/skills"
AGENTS_DIR="${CLAUDE_DIR}/agents"
DRY_RUN=false
SKILLS_ONLY=false
AGENTS_ONLY=false
BACKUP_SUFFIX=".bak.$(date +%Y%m%d-%H%M%S)"

# Parse flags
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=true ;;
    --skills-only) SKILLS_ONLY=true ;;
    --agents-only) AGENTS_ONLY=true ;;
  esac
done

# ─── Helpers ────────────────────────────────────────────────────────────────

info()    { echo "  ✓ $*"; }
warn()    { echo "  ⚠ $*" >&2; }
heading() { echo; echo "━━ $*"; }
dryrun()  { echo "  [dry-run] $*"; }

backup_if_exists() {
  local target="$1"
  if [[ -f "$target" && "$DRY_RUN" == "false" ]]; then
    cp "$target" "${target}${BACKUP_SUFFIX}"
    info "Backed up $(basename "$target")"
  fi
}

install_skill() {
  local name="$1"
  local src="${SCRIPT_DIR}/skills/${name}/SKILL.md"
  local dst_dir="${SKILLS_DIR}/${name}"
  local dst="${dst_dir}/SKILL.md"

  if [[ ! -f "$src" ]]; then
    warn "Skill not found: $name — skipping"
    return
  fi

  if [[ "$DRY_RUN" == "true" ]]; then
    dryrun "Would install skill: $name → ${dst}"
    return
  fi

  mkdir -p "$dst_dir"
  if [[ -f "$dst" ]]; then
    backup_if_exists "$dst"
  fi
  cp "$src" "$dst"
  info "Installed skill: $name"
}

install_agent() {
  local name="$1"
  local src="${SCRIPT_DIR}/.claude/agents/${name}"
  local dst="${AGENTS_DIR}/${name}"

  if [[ ! -f "$src" ]]; then
    warn "Agent not found: $name — skipping"
    return
  fi

  if [[ "$DRY_RUN" == "true" ]]; then
    dryrun "Would install agent: $name → ${dst}"
    return
  fi

  mkdir -p "$AGENTS_DIR"
  if [[ -f "$dst" ]]; then
    backup_if_exists "$dst"
  fi
  cp "$src" "$dst"
  info "Installed agent: $(basename "$name" .md)"
}

# ─── Pre-flight checks ───────────────────────────────────────────────────────

echo
echo "Claude Founder Kit — Installer"
echo "================================"

if ! command -v claude &>/dev/null; then
  warn "Claude Code CLI not found in PATH."
  warn "Install it first: npm install -g @anthropic-ai/claude-code"
  warn "Continuing installation anyway — skills will be ready when Claude is installed."
fi

if [[ "$DRY_RUN" == "true" ]]; then
  echo "  Mode: DRY RUN (nothing will be changed)"
fi

echo "  Installing to: $CLAUDE_DIR"
echo "  Source:        $SCRIPT_DIR"

# ─── Create directories ──────────────────────────────────────────────────────

if [[ "$DRY_RUN" == "false" ]]; then
  mkdir -p "$SKILLS_DIR" "$AGENTS_DIR"
fi

# ─── Install skills ──────────────────────────────────────────────────────────

if [[ "$AGENTS_ONLY" == "false" ]]; then
  heading "Installing Skills"

  SKILLS=(
    "founder-start"
    "idea-eval"
    "mvp-define"
    "product-spec"
    "stack-select"
    "arch-design"
    "feature-dev"
    "code-review"
    "bug-investigate"
    "security-audit"
    "ai-feature"
    "deploy-guide"
  )

  for skill in "${SKILLS[@]}"; do
    install_skill "$skill"
  done
fi

# ─── Install agents ──────────────────────────────────────────────────────────

if [[ "$SKILLS_ONLY" == "false" ]]; then
  heading "Installing Agents"

  AGENTS=(
    "startup-advisor.md"
    "product-manager.md"
    "software-architect.md"
    "staff-engineer.md"
    "security-engineer.md"
    "ai-engineer.md"
    "devops-engineer.md"
    "technical-writer.md"
  )

  for agent in "${AGENTS[@]}"; do
    install_agent "$agent"
  done
fi

# ─── Summary ─────────────────────────────────────────────────────────────────

heading "Installation Complete"

if [[ "$DRY_RUN" == "true" ]]; then
  echo "  Dry run complete. Run without --dry-run to apply changes."
else
  echo "  Skills installed to: $SKILLS_DIR"
  echo "  Agents installed to: $AGENTS_DIR"
  echo
  echo "  To get started, open a new project directory and run:"
  echo "    claude"
  echo "    /founder-start"
  echo
  echo "  For help: https://github.com/your-org/claude-founder-kit"
fi
echo

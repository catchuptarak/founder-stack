#!/usr/bin/env bash
# Claude Founder Kit — Global Installation Script
# Installs skills and agents globally to ~/.claude/
# Safe to run multiple times (idempotent)
#
# Usage:
#   ./install.sh                           # Install everything
#   ./install.sh --dry-run                 # Preview what would be installed
#   ./install.sh --skills-only             # Skills only
#   ./install.sh --agents-only             # Agents only
#   ./install.sh --pack=founder-essentials # Install a specific capability pack
#   ./install.sh --list-packs              # List available capability packs
#
# Capability packs:
#   founder-essentials    software-engineering   backend-engineering
#   frontend-engineering  ai-engineering         security
#   devops-deployment     growth-business        product-management
#   design-ux

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${HOME}/.claude"
SKILLS_DIR="${CLAUDE_DIR}/skills"
AGENTS_DIR="${CLAUDE_DIR}/agents"
PACKS_DIR="${SCRIPT_DIR}/packs"
DRY_RUN=false
SKILLS_ONLY=false
AGENTS_ONLY=false
LIST_PACKS=false
PACK_NAME=""
BACKUP_SUFFIX=".bak.$(date +%Y%m%d-%H%M%S)"

for arg in "$@"; do
  case "$arg" in
    --dry-run)       DRY_RUN=true ;;
    --skills-only)   SKILLS_ONLY=true ;;
    --agents-only)   AGENTS_ONLY=true ;;
    --list-packs)    LIST_PACKS=true ;;
    --pack=*)        PACK_NAME="${arg#--pack=}" ;;
    --help|-h)
      echo "Usage: $0 [options]"
      echo "  --dry-run              Preview without changing anything"
      echo "  --skills-only          Install skills only"
      echo "  --agents-only          Install agents only"
      echo "  --pack=<name>          Install a specific capability pack"
      echo "  --list-packs           List available capability packs"
      exit 0
      ;;
  esac
done

# ─── Helpers ─────────────────────────────────────────────────────────────────

info()    { echo "  ✓ $*"; }
warn()    { echo "  ⚠ $*" >&2; }
heading() { echo; echo "━━ $*"; }
dryrun()  { echo "  [dry-run] $*"; }

backup_if_exists() {
  local target="$1"
  if [[ -f "$target" && "$DRY_RUN" == "false" ]]; then
    cp "$target" "${target}${BACKUP_SUFFIX}"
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

# ─── All available skills and agents ─────────────────────────────────────────

ALL_SKILLS=(
  "founder-start"
  "idea-eval"
  "mvp-define"
  "product-spec"
  "product-roadmap"
  "stack-select"
  "arch-design"
  "database-design"
  "api-design"
  "feature-dev"
  "code-review"
  "bug-investigate"
  "test-write"
  "refactor"
  "security-audit"
  "ai-feature"
  "deploy-guide"
  "growth-plan"
  "ux-review"
  "performance-audit"
)

ALL_AGENTS=(
  "startup-advisor.md"
  "product-manager.md"
  "software-architect.md"
  "staff-engineer.md"
  "security-engineer.md"
  "ai-engineer.md"
  "devops-engineer.md"
  "technical-writer.md"
  "frontend-engineer.md"
  "growth-advisor.md"
)

# ─── List packs ───────────────────────────────────────────────────────────────

if [[ "$LIST_PACKS" == "true" ]]; then
  echo
  echo "Claude Founder Kit — Available Capability Packs"
  echo "================================================="
  echo
  for pack_file in "${PACKS_DIR}"/*.sh; do
    [[ -f "$pack_file" ]] || continue
    pack_id=$(basename "$pack_file" .sh)
    # Source pack to get name/description
    PACK_SKILLS=()
    PACK_AGENTS=()
    # shellcheck disable=SC1090
    source "$pack_file"
    echo "  ${pack_id}"
    echo "    ${PACK_DESCRIPTION}"
    echo "    Skills: ${PACK_SKILLS[*]:-none}"
    echo "    Agents: ${PACK_AGENTS[*]:-none}"
    echo
  done
  exit 0
fi

# ─── Pack installation ────────────────────────────────────────────────────────

if [[ -n "$PACK_NAME" ]]; then
  PACK_FILE="${PACKS_DIR}/${PACK_NAME}.sh"
  if [[ ! -f "$PACK_FILE" ]]; then
    echo "  ✗ Pack not found: $PACK_NAME"
    echo "  Run ./install.sh --list-packs to see available packs"
    exit 1
  fi

  PACK_SKILLS=()
  PACK_AGENTS=()
  # shellcheck disable=SC1090
  source "$PACK_FILE"

  echo
  echo "Claude Founder Kit — Installing Pack: ${PACK_NAME}"
  echo "================================================="
  echo "  ${PACK_DESCRIPTION}"
  [[ "$DRY_RUN" == "true" ]] && echo "  Mode: DRY RUN"
  echo "  Installing to: $CLAUDE_DIR"

  if [[ "$DRY_RUN" == "false" ]]; then
    mkdir -p "$SKILLS_DIR" "$AGENTS_DIR"
  fi

  if [[ ${#PACK_SKILLS[@]} -gt 0 ]]; then
    heading "Installing Skills"
    for skill in "${PACK_SKILLS[@]}"; do
      install_skill "$skill"
    done
  fi

  if [[ ${#PACK_AGENTS[@]} -gt 0 ]]; then
    heading "Installing Agents"
    for agent in "${PACK_AGENTS[@]}"; do
      install_agent "$agent"
    done
  fi

  heading "Pack Installation Complete"
  if [[ "$DRY_RUN" == "true" ]]; then
    echo "  Dry run complete. Run without --dry-run to apply changes."
  else
    echo "  Pack '${PACK_NAME}' installed."
  fi
  echo
  exit 0
fi

# ─── Full installation ─────────────────────────────────────────────────────────

echo
echo "Claude Founder Kit — Installer"
echo "================================"

if ! command -v claude &>/dev/null; then
  warn "Claude Code CLI not found in PATH."
  warn "Install it first: npm install -g @anthropic-ai/claude-code"
  warn "Continuing installation anyway — skills will be ready when Claude Code is installed."
fi

[[ "$DRY_RUN" == "true" ]] && echo "  Mode: DRY RUN (nothing will be changed)"
echo "  Installing to: $CLAUDE_DIR"
echo "  Source:        $SCRIPT_DIR"

if [[ "$DRY_RUN" == "false" ]]; then
  mkdir -p "$SKILLS_DIR" "$AGENTS_DIR"
fi

if [[ "$AGENTS_ONLY" == "false" ]]; then
  heading "Installing Skills (${#ALL_SKILLS[@]} total)"

  for skill in "${ALL_SKILLS[@]}"; do
    install_skill "$skill"
  done
fi

if [[ "$SKILLS_ONLY" == "false" ]]; then
  heading "Installing Agents (${#ALL_AGENTS[@]} total)"

  for agent in "${ALL_AGENTS[@]}"; do
    install_agent "$agent"
  done
fi

# ─── Summary ──────────────────────────────────────────────────────────────────

heading "Installation Complete"

if [[ "$DRY_RUN" == "true" ]]; then
  echo "  Dry run complete. Run without --dry-run to apply changes."
else
  echo "  ${#ALL_SKILLS[@]} skills installed to: $SKILLS_DIR"
  echo "  ${#ALL_AGENTS[@]} agents installed to: $AGENTS_DIR"
  echo
  echo "  To start a new project:"
  echo "    mkdir my-product && cd my-product"
  echo "    claude"
  echo "    /founder-start"
  echo
  echo "  To initialize project context:"
  echo "    ${SCRIPT_DIR}/init-project.sh /path/to/project"
  echo
  echo "  To integrate into an existing project:"
  echo "    ${SCRIPT_DIR}/integrate-project.sh /path/to/project"
  echo
  echo "  To install a specific capability pack:"
  echo "    ${SCRIPT_DIR}/install.sh --list-packs"
  echo "    ${SCRIPT_DIR}/install.sh --pack=founder-essentials"
fi
echo

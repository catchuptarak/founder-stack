# Getting Started

## What is Claude Code?

[Claude Code](https://claude.ai/code) is an AI coding assistant from Anthropic that runs in your terminal. It can read your code, write new code, run commands, search the web and answer questions about your project.

Unlike a chat interface, Claude Code works directly in your project directory — it can see your files, run your tests and help you build real software.

## What is Claude Founder Kit?

Claude Founder Kit is a toolkit for Claude Code that helps you build software products from scratch. It provides:

- **Skills** — commands you can call to do specific things (validate your idea, design your architecture, review your code)
- **Agents** — specialized AI personas with deep expertise in specific areas
- **Templates** — starter project structures and context files
- **Memory system** — context that persists across sessions so Claude remembers your project

## Prerequisites

1. **Node.js** (v18 or later) — [Download](https://nodejs.org)
2. **An Anthropic account** — [Sign up](https://console.anthropic.com)
3. **API access** — Add a payment method in the Anthropic console to enable API calls

## Step 1: Install Claude Code

```bash
npm install -g @anthropic-ai/claude-code
```

Verify it installed:

```bash
claude --version
```

## Step 2: Set your API key

```bash
# macOS / Linux
export ANTHROPIC_API_KEY="your-api-key-here"

# Or add to your shell profile (~/.zshrc or ~/.bashrc)
echo 'export ANTHROPIC_API_KEY="your-api-key-here"' >> ~/.zshrc
```

Get your API key from [console.anthropic.com](https://console.anthropic.com).

## Step 3: Install Claude Founder Kit

```bash
git clone https://github.com/your-org/claude-founder-kit.git ~/.claude-founder-kit
cd ~/.claude-founder-kit
./install.sh
```

This installs the skills and agents globally to `~/.claude/`, making them available in every project.

## Step 4: Start a project

```bash
# Create a new project
mkdir my-product && cd my-product
claude

# In Claude Code, type:
/founder-start
```

Claude will ask you a few questions and set up your project.

## For non-technical founders

If you've never written code before, that's completely fine. When you run `/founder-start`, tell Claude that — it will switch into Founder Mode and explain everything in plain English.

You'll be able to:
- Describe your idea in plain English
- Get a recommendation on what to build
- See a plan before anything gets built
- Approve each step before it happens

## For developers

If you're a developer, run `/founder-start` and choose "Engineering Mode". You'll get technical depth, architecture analysis and code-level recommendations.

You can also jump straight to any skill:

```bash
claude
/arch-design      # Design system architecture
/security-audit   # Run a security audit
/code-review      # Review recent changes
```

## What it costs

Claude Code is billed per API call to Anthropic. For typical usage building a product:

- Light use (1-2 hours/day): ~$2-10/month
- Moderate use (4-6 hours/day): ~$10-40/month
- Heavy use (all day): ~$40-100/month

You can set a monthly spending limit in the [Anthropic console](https://console.anthropic.com) to avoid surprises.

## Next steps

- [Founder Mode guide](founder-mode.md) — step-by-step for non-technical founders
- [Engineering Mode guide](engineering-mode.md) — technical depth and advanced usage
- [Skills reference](skills-guide.md) — all available skills
- [End-to-end founder example](example-founder-journey.md)

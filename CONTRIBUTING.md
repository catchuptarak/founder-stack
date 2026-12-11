# Contributing to Claude Founder Kit

Thank you for your interest in contributing.

## Ways to contribute

- **Fix a bug** — open an issue describing the problem, then submit a PR with the fix
- **Improve a skill** — existing skills can always be more useful, clearer or more robust
- **Add a new skill** — if you have a workflow that would benefit other founders, contribute it
- **Improve documentation** — fix unclear explanations, add examples, update outdated content
- **Report issues** — open a GitHub issue describing what's wrong or what could be better

## Development setup

```bash
git clone https://github.com/your-org/claude-founder-kit.git
cd claude-founder-kit
./validate.sh --repo      # Validate all files pass checks
./install.sh --dry-run    # Preview global installation
```

## Skill contribution guidelines

1. **Read [Creating Skills](docs/creating-skills.md)** before writing a new skill
2. **Validate your skill** passes `./validate.sh --repo`
3. **Test on a real project** — run the skill at least once against a real or example project
4. **No proprietary content** — skills must be generic and reusable, not tied to a specific company or codebase
5. **No hardcoded credentials** — skills must never store or assume credential values
6. **Adapt to operating mode** — good skills behave differently for Founder Mode vs Engineering Mode
7. **Document the skill** in `docs/skills-guide.md`

## Pull request process

1. Fork the repository
2. Create a branch: `git checkout -b feat/my-new-skill`
3. Make your changes
4. Run `./validate.sh --repo` and fix any errors
5. Submit a PR with a clear description of what changed and why

## Code of conduct

Be respectful and constructive. We're here to help founders build products.

## Security vulnerabilities

Do not report security vulnerabilities as public issues. See [SECURITY.md](SECURITY.md).

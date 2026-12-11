# Security Policy

## Reporting a vulnerability

Please do **not** report security vulnerabilities as public GitHub issues.

Send a description of the vulnerability to [security@your-org.example.com](mailto:security@your-org.example.com).

Include:
- Description of the vulnerability
- Steps to reproduce
- Potential impact
- Your suggested fix (if you have one)

We will respond within 5 business days.

## Security principles in this toolkit

Claude Founder Kit is designed with the following security principles:

**No credential exposure**
Skills and agents never store, log or transmit API keys, passwords or any other secrets. All sensitive values must come from environment variables.

**Explicit approval for consequential actions**
The toolkit is designed to pause and ask for human approval before any action with significant consequences — deploying to production, pushing to a remote repository, spending money, sending external communications.

**Least-privilege tool permissions**
Each skill declares only the tools it needs in its `allowed-tools` frontmatter.

**Security-first workflows**
Security reviews are built into the standard development workflow, not bolted on at the end. The `/security-audit` skill is designed to run before launch.

## Using this toolkit securely

1. **Keep your API keys in environment variables.** Never put them in files that get committed to git.
2. **Keep `.env` files out of git.** Check that `.gitignore` excludes `.env` and similar files.
3. **Review before approving.** When Claude asks for approval before an action, read the description carefully.
4. **Keep the toolkit updated.** Pull the latest version regularly to get security improvements.

## Supported versions

| Version | Supported |
|---|---|
| Latest | Yes |
| Previous minor | Bug fixes only |
| Older | No |

# Claude Code Starter Kit

A reusable set of Claude Code slash commands, agents, and MCP configuration for common engineering workflows. Install once globally and use in every project.

## What's included

### Slash commands

| Command | Description |
|---------|-------------|
| `/create-pr` | Analyzes your branch diff, drafts a structured PR (title + body), confirms with you, then creates it via `gh` |
| `/review-pr [number]` | No arg: reviews local diff. With PR number: fetches the PR, runs a full analysis, offers to post inline GitHub comments |
| `/implement-ticket <number>` | Fetches a GitHub Issue, explores the codebase, produces a step-by-step implementation plan, implements after your approval |
| `/security-review` | Audits the current branch diff for OWASP Top 10 vulnerabilities and hardcoded secrets |
| `/run-verify` | Detects project type, starts the app, exercises the changed feature, runs tests, reports pass/fail |

### Agents

| Agent | Description |
|-------|-------------|
| `pr-reviewer` | Deep PR analysis sub-agent — correctness, security, test coverage, code quality |
| `ticket-implementer` | Plans before coding — reads ticket + codebase, produces an implementation plan before touching files |

### MCP server

The [GitHub MCP server](https://github.com/modelcontextprotocol/servers/tree/main/src/github) is wired up globally, giving Claude native access to the GitHub API for creating PRs, reading issues, posting review comments, and more.

---

## Installation

### Prerequisites
- [Claude Code](https://claude.ai/code) installed
- [GitHub CLI (`gh`)](https://cli.github.com/) installed and authenticated (`gh auth login`)
- `jq` installed for settings merging (`brew install jq`)
- A GitHub Personal Access Token with `repo` scope

### Install

```bash
git clone https://github.com/<your-username>/claude-starter-kit.git
cd claude-starter-kit
bash install.sh
```

### Set your GitHub token

```bash
export GITHUB_TOKEN=ghp_your_token_here
```

Add to `~/.zshrc` or `~/.bashrc` to persist across sessions.

### Verify

Restart Claude Code, then in any session type `/create-pr` — you should see the command execute.

---

## Updating

To update your installed commands after pulling changes:

```bash
git pull
bash install.sh
```

The install script is idempotent — it backs up your existing `CLAUDE.md` before overwriting.

---

## Repo structure

```
claude-starter-kit/
├── commands/               # Slash command prompts (copied to ~/.claude/commands/)
│   ├── create-pr.md
│   ├── review-pr.md
│   ├── implement-ticket.md
│   ├── security-review.md
│   └── run-verify.md
├── agents/                 # Sub-agent definitions (copied to ~/.claude/agents/)
│   ├── pr-reviewer.md
│   └── ticket-implementer.md
├── CLAUDE.md               # Global context file (copied to ~/.claude/CLAUDE.md)
├── settings-snippet.json   # MCP server + permissions to merge into ~/.claude/settings.json
├── install.sh              # Installation script
└── README.md
```

---

## Adding your own commands

1. Create a new `.md` file in `commands/` with a clear instruction set
2. Use `$ARGUMENTS` where you want user-provided input to be inserted
3. Run `bash install.sh` to deploy it to `~/.claude/commands/`
4. Type `/<filename-without-extension>` in any Claude Code session

See the [Claude Code documentation](https://docs.anthropic.com/en/docs/claude-code) for more on custom slash commands and agents.

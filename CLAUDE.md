# Global Claude Code Configuration

This file is loaded by Claude Code at the start of every session across all projects.

## Available global tools

These slash commands and agents are installed globally and work in any project.

### Slash commands
| Command | Usage | What it does |
|---------|-------|--------------|
| `/create-pr` | `/create-pr` | Analyzes branch diff, drafts a structured PR, confirms with you, then creates it via `gh` |
| `/review-pr` | `/review-pr` or `/review-pr 42` | Reviews local diff or a GitHub PR by number; can post inline comments |
| `/implement-ticket` | `/implement-ticket 123` | Fetches GitHub Issue #123, explores codebase, produces an implementation plan, then implements after your approval |
| `/security-review` | `/security-review` | Audits the current branch diff for OWASP Top 10 vulnerabilities and hardcoded secrets |
| `/run-verify` | `/run-verify` | Detects project type, starts the app, exercises the changed feature, runs tests, reports pass/fail |

### Agents (spawnable sub-agents)
| Agent | When to use |
|-------|-------------|
| `pr-reviewer` | Deep, independent PR analysis — correctness, security, tests, quality |
| `ticket-implementer` | Plan before coding — reads ticket + codebase, produces step-by-step plan before touching files |

## Conventions (defaults — override in project CLAUDE.md)

**Branch naming**
- `feat/<slug>` — new features
- `fix/<slug>` — bug fixes
- `chore/<slug>` — maintenance, dependency updates, config changes

**PR title format**
`<type>(<scope>): <short imperative summary>`
Types: `feat` | `fix` | `chore` | `refactor` | `docs` | `test` | `perf`

**Commit message format**
Same as PR title format for the first line. Add a blank line and body for context when the why isn't obvious.

## GitHub MCP server
The GitHub MCP server is configured globally. It provides native GitHub API access for tools like creating PRs, fetching issues, and posting review comments. Requires `GITHUB_TOKEN` to be set in the environment.

## Project-level overrides
If a project has its own `.claude/CLAUDE.md` or `CLAUDE.md`, those settings take precedence over this file. Check them first when working in an unfamiliar project.

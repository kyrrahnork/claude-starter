#!/usr/bin/env bash
# install.sh — Deploy Claude Code starter kit to ~/.claude/
# Run from the root of this repo: bash install.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
SETTINGS="$CLAUDE_DIR/settings.json"

echo "Claude Code Starter Kit — Install"
echo "=================================="
echo "Repo:   $REPO_DIR"
echo "Target: $CLAUDE_DIR"
echo ""

# --- Commands ---
echo "Installing slash commands..."
mkdir -p "$CLAUDE_DIR/commands"
cp "$REPO_DIR/commands/"*.md "$CLAUDE_DIR/commands/"
echo "  Copied $(ls "$REPO_DIR/commands/"*.md | wc -l | tr -d ' ') commands to $CLAUDE_DIR/commands/"

# --- Agents ---
echo "Installing agents..."
mkdir -p "$CLAUDE_DIR/agents"
cp "$REPO_DIR/agents/"*.md "$CLAUDE_DIR/agents/"
echo "  Copied $(ls "$REPO_DIR/agents/"*.md | wc -l | tr -d ' ') agents to $CLAUDE_DIR/agents/"

# --- CLAUDE.md ---
echo "Installing global CLAUDE.md..."
if [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then
  echo "  Existing CLAUDE.md found — backing up to $CLAUDE_DIR/CLAUDE.md.bak"
  cp "$CLAUDE_DIR/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md.bak"
fi
cp "$REPO_DIR/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
echo "  Done."

# --- settings.json (merge MCP + permissions) ---
echo "Updating $SETTINGS..."

# Ensure settings.json exists and is valid JSON
if [ ! -f "$SETTINGS" ] || [ ! -s "$SETTINGS" ]; then
  echo "{}" > "$SETTINGS"
fi

# Check for jq
if ! command -v jq &>/dev/null; then
  echo ""
  echo "  WARNING: jq not found. Cannot auto-merge settings.json."
  echo "  Please manually merge the contents of settings-snippet.json into $SETTINGS"
  echo "  Install jq with: brew install jq"
else
  SNIPPET="$REPO_DIR/settings-snippet.json"
  MERGED=$(jq -s '
    .[0] as $existing |
    .[1] as $snippet |
    $existing
    | .mcpServers = (($existing.mcpServers // {}) + $snippet.mcpServers)
    | .permissions.allow = (
        (($existing.permissions.allow // []) + $snippet.permissions.allow) | unique
      )
  ' "$SETTINGS" "$SNIPPET")
  echo "$MERGED" > "$SETTINGS"
  echo "  Merged MCP server and permissions into $SETTINGS"
fi

echo ""
echo "Installation complete!"
echo ""
echo "Next steps:"
echo "  1. Set your GitHub token:  export GITHUB_TOKEN=<your-token>"
echo "     Add to ~/.zshrc or ~/.bashrc to persist it."
echo "  2. Verify gh CLI auth:     gh auth status"
echo "  3. Restart Claude Code to pick up the new commands and agents."
echo ""
echo "Available commands (type in any Claude Code session):"
echo "  /create-pr          Draft and create a pull request"
echo "  /review-pr [num]    Review local diff or a GitHub PR"
echo "  /implement-ticket <num>  Implement a GitHub Issue"
echo "  /security-review    Audit branch for vulnerabilities"
echo "  /run-verify         Start app and verify changes work"

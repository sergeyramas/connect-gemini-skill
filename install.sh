#!/usr/bin/env bash
set -euo pipefail

# Installer for the Gemini connector for Claude Code.
# Places /gemini + /gemini-review slash commands, the `gemini` subagent,
# and the connect-gemini skill into ~/.claude.

REPO="https://github.com/sergeyramas/connect-gemini-skill"
CLAUDE_DIR="${CLAUDE_DIR:-$HOME/.claude}"
CMD_DIR="$CLAUDE_DIR/commands"
AGENT_DIR="$CLAUDE_DIR/agents"
SKILL_DIR="$CLAUDE_DIR/skills/connect-gemini"

echo "==> Installing Gemini connector into $CLAUDE_DIR"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git clone --depth 1 "$REPO" "$TMP" >/dev/null 2>&1

mkdir -p "$CMD_DIR" "$AGENT_DIR" "$SKILL_DIR"
cp "$TMP"/connector/commands/gemini.md        "$CMD_DIR/gemini.md"
cp "$TMP"/connector/commands/gemini-review.md "$CMD_DIR/gemini-review.md"
cp "$TMP"/connector/agents/gemini.md          "$AGENT_DIR/gemini.md"
cp "$TMP"/SKILL.md                            "$SKILL_DIR/SKILL.md"

echo "    commands -> $CMD_DIR/gemini.md, gemini-review.md"
echo "    agent    -> $AGENT_DIR/gemini.md"
echo "    skill    -> $SKILL_DIR/SKILL.md"

if command -v gemini >/dev/null 2>&1; then
  echo "==> gemini CLI found: $(gemini --version 2>/dev/null | head -1)"
else
  echo "!!  gemini CLI NOT found. Install it, then authenticate once:" >&2
  echo "      brew install gemini-cli   # or: npm install -g @google/gemini-cli" >&2
  echo "      gemini                     # first run -> Google OAuth in browser" >&2
fi

echo "==> Done. Restart Claude Code, then try:  /gemini Reply with: GEMINI CONNECTOR OK"

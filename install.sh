#!/usr/bin/env bash
set -euo pipefail

# crypto-legal-skill installer
# Defaults: installs to ~/.claude/ (personal scope). Pass --project to install
# into ./.claude/ instead. Pass -y to skip prompts and accept defaults.

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NONINTERACTIVE=false
SCOPE="personal"

for arg in "$@"; do
  case "$arg" in
    -y) NONINTERACTIVE=true ;;
    --project) SCOPE="project" ;;
    --agents) SCOPE="agents" ;;
    *) echo "Unknown argument: $arg" >&2; exit 1 ;;
  esac
done

if [ "$NONINTERACTIVE" = false ]; then
  echo "crypto-legal-skill installer"
  echo "Install location:"
  echo "  1) Personal (~/.claude/skills/)        [default]"
  echo "  2) Project  (./.claude/skills/)"
  echo "  3) Agents dir (./.agents/skills/)  — for non-Claude tools"
  read -rp "Choose [1-3, default 1]: " choice
  case "$choice" in
    2) SCOPE="project" ;;
    3) SCOPE="agents" ;;
    *) SCOPE="personal" ;;
  esac
fi

case "$SCOPE" in
  personal) TARGET="$HOME/.claude/skills/crypto-legal" ;;
  project)  TARGET="./.claude/skills/crypto-legal" ;;
  agents)   TARGET="./.agents/skills/crypto-legal" ;;
esac

mkdir -p "$TARGET"
cp -r "$REPO_DIR/skill/." "$TARGET/"

echo "Installed crypto-legal-skill to: $TARGET"

# Optional extras
INSTALL_EXTRAS=true
if [ "$NONINTERACTIVE" = false ]; then
  read -rp "Also install the agent + command + rule extras? [Y/n]: " extras
  if [[ "$extras" =~ ^[Nn] ]]; then
    INSTALL_EXTRAS=false
  fi
fi

if [ "$INSTALL_EXTRAS" = true ]; then
  case "$SCOPE" in
    personal)
      mkdir -p "$HOME/.claude/agents" "$HOME/.claude/commands" "$HOME/.claude/rules"
      cp "$REPO_DIR/agents/"*.md "$HOME/.claude/agents/" 2>/dev/null || true
      cp "$REPO_DIR/commands/"*.md "$HOME/.claude/commands/" 2>/dev/null || true
      cp "$REPO_DIR/rules/"*.md "$HOME/.claude/rules/" 2>/dev/null || true
      ;;
    project)
      mkdir -p "./.claude/agents" "./.claude/commands" "./.claude/rules"
      cp "$REPO_DIR/agents/"*.md "./.claude/agents/" 2>/dev/null || true
      cp "$REPO_DIR/commands/"*.md "./.claude/commands/" 2>/dev/null || true
      cp "$REPO_DIR/rules/"*.md "./.claude/rules/" 2>/dev/null || true
      ;;
    agents)
      mkdir -p "./.agents/agents" "./.agents/commands" "./.agents/rules"
      cp "$REPO_DIR/agents/"*.md "./.agents/agents/" 2>/dev/null || true
      cp "$REPO_DIR/commands/"*.md "./.agents/commands/" 2>/dev/null || true
      cp "$REPO_DIR/rules/"*.md "./.agents/rules/" 2>/dev/null || true
      ;;
  esac
  echo "Installed agent, command, and rule extras."
fi

echo "Done. Try asking Claude: \"What entity should I use to launch a Solana token?\""

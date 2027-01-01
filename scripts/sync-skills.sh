#!/usr/bin/env bash
set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_NAME="qibskills"

TARGETS=(
  "$HOME/.claude/skills/$SKILL_NAME"
  "$HOME/.config/opencode/skills/$SKILL_NAME"
  "$HOME/.codex/skills/$SKILL_NAME"
  "$HOME/.gemini/antigravity/skills/$SKILL_NAME"
)

for target in "${TARGETS[@]}"; do
  mkdir -p "$(dirname "$target")"
  if [ -L "$target" ] || [ -e "$target" ]; then
    rm -rf "$target"
  fi
  ln -s "$SOURCE_DIR" "$target"
  echo "Linked: $target -> $SOURCE_DIR"
done

echo "Done! Invoke /$SKILL_NAME in Claude Code, OpenCode, Codex CLI, or Antigravity."
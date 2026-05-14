#!/bin/bash
set -e

SKILL_NAME="learn-tutor"
SKILL_DIR="$HOME/.claude/skills/$SKILL_NAME"
RAW_URL="https://raw.githubusercontent.com/YOUR_USERNAME/YOUR_REPO/main/SKILL.md"

echo "Installing skill: $SKILL_NAME"

mkdir -p "$SKILL_DIR"
curl -fsSL "$RAW_URL" -o "$SKILL_DIR/SKILL.md"

echo ""
echo "Done. Skill '$SKILL_NAME' installed to: $SKILL_DIR"
echo "Restart Claude Code, then use /learn-tutor in any conversation."

#!/usr/bin/env bash
# Claude Code statusline installer — Linux / macOS
set -e

CLAUDE_DIR="$HOME/.claude"
SCRIPT_DEST="$CLAUDE_DIR/statusline-command.sh"
SETTINGS="$CLAUDE_DIR/settings.json"

# Require jq
if ! command -v jq &>/dev/null; then
  echo "Error: jq is required."
  echo "  Ubuntu/Debian: sudo apt install jq"
  echo "  macOS:         brew install jq"
  exit 1
fi

# 1. Copy the script
mkdir -p "$CLAUDE_DIR"
cp "$(dirname "$0")/statusline-command.sh" "$SCRIPT_DEST"
chmod +x "$SCRIPT_DEST"
echo "✓ Installed $SCRIPT_DEST"

# 2. Create settings.json if missing
[ -f "$SETTINGS" ] || echo '{}' > "$SETTINGS"

# 3. Merge statusLine key (non-destructive — existing keys untouched)
jq '. + {
  "statusLine": {
    "type": "command",
    "command": "bash ~/.claude/statusline-command.sh"
  }
}' "$SETTINGS" > "$SETTINGS.tmp" && mv "$SETTINGS.tmp" "$SETTINGS"

echo "✓ Updated $SETTINGS"
echo ""
echo "Done. Restart Claude Code to see the statusline."

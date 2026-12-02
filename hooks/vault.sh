#!/bin/sh
# The rules live in the vault, not in the plugin: that way they travel with the vault sync to every machine.
# Only the vault path differs per machine: $OBSIDIAN_VAULT or one line in ~/.claude/obsidian-vault.
VAULT="${OBSIDIAN_VAULT:-$(cat "$HOME/.claude/obsidian-vault" 2>/dev/null)}"
case "$VAULT" in "~"*) VAULT="$HOME${VAULT#\~}" ;; esac
RULES="$VAULT/CLAUDE.md"

if [ -z "$VAULT" ] || [ ! -f "$RULES" ]; then
  ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
  echo "Obsidian vault is not set up on this machine (no path in ~/.claude/obsidian-vault, or no CLAUDE.md in the vault). To set it up, the user types /obsidian-vault:setup (plugin folder with templates: $ROOT). Until then, write nothing into any vault; mention this to the user only when project notes come up."
  exit 0
fi

echo "Obsidian vault on this machine: $VAULT"
echo "Rules from $RULES, they apply to every read and write in the vault:"
echo
cat "$RULES"

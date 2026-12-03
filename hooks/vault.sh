#!/bin/sh
# The rules live in the vault, not in the plugin: that way they travel with the vault sync to every machine.
# Only the vault path differs per machine: $OBSIDIAN_VAULT or one line in ~/.claude/obsidian-vault.
VAULT="${OBSIDIAN_VAULT:-$(cat "$HOME/.claude/obsidian-vault" 2>/dev/null)}"
case "$VAULT" in "~"*) VAULT="$HOME${VAULT#\~}" ;; esac
RULES="$VAULT/CLAUDE.md"
ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
TAB=$(printf '\t')

# shortcut: escapes only backslash, quote, tab and newline; use jq or node if a rules file ever holds other control characters.
esc() { tr -d '\r' | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e "s/$TAB/\\\\t/g" | awk '{printf "%s\\n", $0}'; }

# Every session start says out loud whether the plugin works: $1 is shown to the user, $2 goes into Claude's context.
emit() {
  printf '{"systemMessage":"%s","hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' \
    "$(printf '%s' "$1" | esc | sed 's/\\n$//')" "$(printf '%s\n' "$2" | esc)"
}

fail() {
  emit "obsidian-vault is NOT active: $1 Run /obsidian-vault:setup to fix it." \
    "The obsidian-vault plugin is not working on this machine: $1 The user fixes it by typing /obsidian-vault:setup (plugin folder with templates: $ROOT). Until then, write nothing into any vault."
  exit 0
}

[ -n "$VAULT" ] || fail "no vault path is configured."
[ -d "$VAULT" ] || fail "the vault folder $VAULT does not exist (not synced to this machine yet?)."
[ -s "$RULES" ] || fail "$RULES is missing or empty."

emit "obsidian-vault: rules loaded from $RULES" \
  "Obsidian vault on this machine: $VAULT
Rules from $RULES, they apply to every read and write in the vault:

$(cat "$RULES")"

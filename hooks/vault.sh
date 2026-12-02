#!/bin/sh
# Die Regeln liegen im Vault, nicht im Plugin: so wandern sie mit dem Vault-Sync auf jedes System.
# Pro Rechner ist nur der Vault-Pfad verschieden: $OBSIDIAN_VAULT oder eine Zeile in ~/.claude/obsidian-vault.
VAULT="${OBSIDIAN_VAULT:-$(cat "$HOME/.claude/obsidian-vault" 2>/dev/null)}"
case "$VAULT" in "~"*) VAULT="$HOME${VAULT#\~}" ;; esac
RULES="$VAULT/CLAUDE.md"

if [ -z "$VAULT" ] || [ ! -f "$RULES" ]; then
  ROOT="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
  echo "Obsidian-Vault auf diesem Rechner nicht eingerichtet (kein Pfad in ~/.claude/obsidian-vault oder keine CLAUDE.md im Vault). Einrichtung: der Nutzer tippt /obsidian-vault:setup (Plugin-Ordner mit Vorlagen: $ROOT). Bis dahin nichts in einen Vault schreiben; den Nutzer nur darauf hinweisen, wenn es um Projektnotizen geht."
  exit 0
fi

echo "Obsidian-Vault auf diesem Rechner: $VAULT"
echo "Regeln aus $RULES, sie gelten für jedes Lesen und Schreiben im Vault:"
echo
cat "$RULES"

#!/bin/sh
# Self-check for hooks/vault.sh: sh test.sh (needs python3 to parse the hook's JSON)
set -e
cd "$(dirname "$0")"
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT

# run <field> : runs the hook with HOME=$T and prints systemMessage ("user") or additionalContext ("claude")
run() {
  HOME="$T" OBSIDIAN_VAULT="$VAULT_ENV" sh hooks/vault.sh | python3 -c '
import json, sys
d = json.load(sys.stdin)
print(d["systemMessage"] if sys.argv[1] == "user" else d["hookSpecificOutput"]["additionalContext"])' "$1"
}
expect() { run "$1" | grep -qF -- "$2" || { echo "FAIL: $3"; exit 1; }; }

VAULT_ENV=
expect user "NOT active: no vault path" "missing path not shown to the user"
expect claude "write nothing" "missing path not reported to Claude"

mkdir -p "$T/.claude"
echo "~/My Vault" > "$T/.claude/obsidian-vault"
expect user "does not exist" "missing vault folder not shown to the user"

mkdir -p "$T/My Vault"
: > "$T/My Vault/CLAUDE.md"
expect user "missing or empty" "empty rules file not shown to the user"

printf 'RULE-42 "quoted" back\\slash\ttab\nsecond line\n' > "$T/My Vault/CLAUDE.md"
expect user "rules loaded from" "success not shown to the user"
expect claude 'RULE-42 "quoted" back\slash' "rules not passed through intact"
expect claude "second line" "rules lost their second line"

VAULT_ENV="$T/My Vault"
rm "$T/.claude/obsidian-vault"
expect claude "RULE-42" "OBSIDIAN_VAULT ignored"

echo "OK"

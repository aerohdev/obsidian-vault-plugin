#!/bin/sh
# Self-check for hooks/vault.sh: sh test.sh
set -e
cd "$(dirname "$0")"
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT

out=$(HOME="$T" OBSIDIAN_VAULT= sh hooks/vault.sh)
echo "$out" | grep -q "not set up" || { echo "FAIL: missing vault not reported"; exit 1; }

mkdir -p "$T/.claude" "$T/My Vault"
echo "RULE-42" > "$T/My Vault/CLAUDE.md"
echo "~/My Vault" > "$T/.claude/obsidian-vault"
out=$(HOME="$T" OBSIDIAN_VAULT= sh hooks/vault.sh)
echo "$out" | grep -q "RULE-42" || { echo "FAIL: rules not loaded from path file"; exit 1; }

out=$(HOME="$T" OBSIDIAN_VAULT="$T/My Vault" sh hooks/vault.sh)
echo "$out" | grep -q "RULE-42" || { echo "FAIL: OBSIDIAN_VAULT ignored"; exit 1; }

echo "OK"

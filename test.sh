#!/bin/sh
# Selbsttest für hooks/vault.sh: sh test.sh
set -e
cd "$(dirname "$0")"
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT

out=$(HOME="$T" OBSIDIAN_VAULT= sh hooks/vault.sh)
echo "$out" | grep -q "nicht eingerichtet" || { echo "FAIL: fehlender Vault nicht gemeldet"; exit 1; }

mkdir -p "$T/.claude" "$T/My Vault"
echo "REGEL-42" > "$T/My Vault/CLAUDE.md"
echo "~/My Vault" > "$T/.claude/obsidian-vault"
out=$(HOME="$T" OBSIDIAN_VAULT= sh hooks/vault.sh)
echo "$out" | grep -q "REGEL-42" || { echo "FAIL: Regeln aus Pfaddatei nicht geladen"; exit 1; }

out=$(HOME="$T" OBSIDIAN_VAULT="$T/My Vault" sh hooks/vault.sh)
echo "$out" | grep -q "REGEL-42" || { echo "FAIL: OBSIDIAN_VAULT nicht beachtet"; exit 1; }

echo "OK"

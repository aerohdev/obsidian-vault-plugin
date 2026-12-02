# obsidian-vault

A plugin for [Claude Code](https://claude.com/claude-code) that teaches every session how to work with your [Obsidian](https://obsidian.md) vault: where the project notes live, when to read them and when to update them. The same on every machine.

## What it does

- Loads the `CLAUDE.md` file from your vault into context at the start of every session.
- Ships a template for that rules file: one note per project at `Projects/<repo folder name>.md` with the sections Status, Next step, Open questions and Decisions.
- Sets up a machine with one command: `/obsidian-vault:setup`.

## How it works

The rules live in the vault, not in the plugin. That has two consequences:

- They travel with your vault sync to every machine. You change them once in Obsidian, and every session on every machine sees the new version.
- The plugin itself is only a small `SessionStart` hook ([hooks/vault.sh](hooks/vault.sh)) and never needs an update when your rules change.

The only thing that differs per machine is the path to the vault. It is stored as one line in `~/.claude/obsidian-vault`.

## Requirements

- Claude Code
- An Obsidian vault, which is a folder of Markdown files. Obsidian does not need to be running.
- For several machines: a sync for the vault (Obsidian Sync, Git, iCloud or similar). The plugin syncs nothing.

## Installation

In Claude Code:

```text
/plugin marketplace add aerohdev/obsidian-vault-plugin
/plugin install obsidian-vault@obsidian-vault
```

Then once per machine:

```text
/obsidian-vault:setup
```

The command

1. finds your vault through Obsidian's own vault list, or asks for the path,
2. saves the path to `~/.claude/obsidian-vault`,
3. after you confirm, adds the vault to `permissions.additionalDirectories` in `~/.claude/settings.json`, so sessions can access it without asking each time,
4. creates `CLAUDE.md` and `Projects/_Template.md` in the vault if they are missing. Existing files are not overwritten.

You can also pass the path directly: `/obsidian-vault:setup ~/Documents/MyVault`

The setup takes effect from the next session.

## Vault layout

```text
MyVault/
├── CLAUDE.md            rules for Claude, loaded into every session
└── Projects/
    ├── _Template.md     template for new project notes
    └── my-project.md    one note per project, named after the repo folder
```

A project note looks like this:

```markdown
---
status: active
repo:
updated:
---

## Status
## Next step
## Open questions
## Decisions
```

Outside `Projects/`, Claude only reads and writes nothing unless you explicitly ask.

## Changing the rules

Edit `CLAUDE.md` in your vault. The whole file is loaded into context at every session start, so keep it short. The shipped version is in [vault-template/CLAUDE.md](vault-template/CLAUDE.md).

## Configuration

| What | Where |
| --- | --- |
| Vault path | one line in `~/.claude/obsidian-vault`, a leading `~` is allowed |
| Override the vault path | environment variable `OBSIDIAN_VAULT`, takes precedence over the file |
| Access without prompts | `permissions.additionalDirectories` in `~/.claude/settings.json` |

If no vault is set up on a machine, Claude writes nothing into any vault there and only points to `/obsidian-vault:setup`.

## Limits

- The hook is an `sh` script. It runs as is on macOS and Linux; on Windows it is untested.
- Claude updates notes because the rules ask for it, not through an enforced step at the end of a session. A note can therefore be left without an update.
- Keep credentials out of the vault. Anything in it can end up in a session's context.

## Uninstalling

```text
/plugin uninstall obsidian-vault@obsidian-vault
```

Afterwards, delete `~/.claude/obsidian-vault` if you like and remove the vault entry from `permissions.additionalDirectories`. Your vault is left untouched.

## Development

```bash
sh test.sh
```

The test checks the hook with a missing vault, with the path file and with `OBSIDIAN_VAULT`.

## License

[MIT](LICENSE)

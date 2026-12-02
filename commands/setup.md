---
description: Set up the Obsidian vault on this machine (path, access, rules file)
argument-hint: "[path to vault]"
---

Set up the Obsidian vault for Claude Code on this machine. Path given: `$ARGUMENTS`

1. **Determine the vault path.** If a path is given above, use it. Otherwise read Obsidian's own vault list (`obsidian.json`): macOS `~/Library/Application Support/obsidian/`, Linux `~/.config/obsidian/`, Windows `%APPDATA%\obsidian\`. With exactly one vault, propose it; with several or none, ask the user. Check that the folder exists. Do not create a vault folder without asking.
2. **Save the path.** Write the absolute path as the only line of `~/.claude/obsidian-vault`.
3. **Grant access.** Show the user the change and, after their yes, add the path to `permissions.additionalDirectories` in `~/.claude/settings.json`. Leave every other entry in that file unchanged. If the path is already listed, change nothing.
4. **Create the rules file.** If the vault has no `CLAUDE.md`, copy `vault-template/CLAUDE.md` and `vault-template/Projects/_Template.md` from the plugin folder into it. The plugin folder is named in this plugin's session-start message. Never overwrite existing files in the vault.
5. **Report.** Say in two lines what was written and that it takes effect from the next session.

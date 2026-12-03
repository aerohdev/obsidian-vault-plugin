# Rules for Claude in this vault

This file is loaded into every Claude Code session. Changes here take effect on all machines right away.

## Where things live

- `Projects/<name>.md`: exactly one note per project. `<name>` is the project's folder name (e.g. `my-project`). A project does not have to be a Git repo.
- `Projects/_Template.md`: template for new project notes.
- Everything outside `Projects/` belongs to the user. Read only there, never write, unless explicitly asked.

## Finding the note for the current project

1. Name = folder name of the session's Git root, or of the project folder itself if it is not a Git repo.
2. File = `Projects/<name>.md`.
3. If it does not exist: ask once whether to create it from the template.

## When to read

- When the user asks about status, next steps or earlier decisions.
- Before larger work in a project: read the "Status" and "Next step" sections.

## When to write

After finished work that changes the state of the project:

- Overwrite "Status" and "Next step", do not append. At most 5 lines each.
- "Decisions": add a new line at the top, format `- YYYY-MM-DD: decision, because reason`.
- "Open questions": delete resolved ones, add new ones.
- Set `updated:` in the frontmatter to today's date.

## What does not belong in the vault

- Technical details that live in the repo (README, CLAUDE.md, code). The vault holds only status, decisions and next steps.
- Credentials, tokens, customer data.

## Format

- Link to other notes as `[[Note name]]`.
- Write in the language the existing notes use.

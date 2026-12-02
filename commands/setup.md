---
description: Richtet den Obsidian-Vault auf diesem Rechner ein (Pfad, Zugriff, Regeldatei)
argument-hint: "[Pfad zum Vault]"
---

Richte den Obsidian-Vault für Claude Code auf diesem Rechner ein. Angegebener Pfad: `$ARGUMENTS`

1. **Vault-Pfad bestimmen.** Ist oben ein Pfad angegeben, nimm ihn. Sonst lies Obsidians eigene Vault-Liste (`obsidian.json`): macOS `~/Library/Application Support/obsidian/`, Linux `~/.config/obsidian/`, Windows `%APPDATA%\obsidian\`. Bei genau einem Vault schlage ihn vor, bei mehreren oder keinem frage den Nutzer. Prüfe, dass der Ordner existiert. Lege keinen Vault-Ordner an, ohne zu fragen.
2. **Pfad speichern.** Schreibe den absoluten Pfad als einzige Zeile nach `~/.claude/obsidian-vault`.
3. **Zugriff eintragen.** Zeige dem Nutzer die Änderung und trage den Pfad nach seinem Ja in `~/.claude/settings.json` unter `permissions.additionalDirectories` ein. Alle anderen Einträge der Datei bleiben unverändert. Steht der Pfad schon drin, ändere nichts.
4. **Regeldatei anlegen.** Fehlt `CLAUDE.md` im Vault, kopiere `vault-template/CLAUDE.md` und `vault-template/Projekte/_Vorlage.md` aus dem Plugin-Ordner dorthin. Der Plugin-Ordner steht in der Sessionstart-Meldung dieses Plugins. Vorhandene Dateien im Vault nie überschreiben.
5. **Melden.** Sage in zwei Zeilen, was eingetragen wurde und dass es ab der nächsten Session gilt.

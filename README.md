# obsidian-vault

Ein Plugin für [Claude Code](https://claude.com/claude-code), das jeder Session beibringt, wie sie mit deinem [Obsidian](https://obsidian.md)-Vault umgeht: wo die Projektnotizen liegen, wann sie gelesen und wann sie aktualisiert werden. Auf jedem Rechner gleich.

Regeln, Vorlagen und Meldungen des Plugins sind auf Deutsch.

## Was es macht

- Lädt beim Start jeder Session die Datei `CLAUDE.md` aus deinem Vault in den Kontext.
- Bringt eine Vorlage für diese Regeldatei mit: eine Notiz pro Projekt unter `Projekte/<Repo-Ordnername>.md` mit den Abschnitten Stand, Nächster Schritt, Offene Fragen und Entscheidungen.
- Richtet einen Rechner mit einem Befehl ein: `/obsidian-vault:setup`.

## Wie es funktioniert

Die Regeln liegen im Vault, nicht im Plugin. Das hat zwei Folgen:

- Sie wandern mit deinem Vault-Sync auf jedes System. Du änderst sie einmal in Obsidian, und jede Session auf jedem Rechner kennt die neue Fassung.
- Das Plugin selbst ist nur ein kleiner `SessionStart`-Hook ([hooks/vault.sh](hooks/vault.sh)) und muss für Regeländerungen nie aktualisiert werden.

Pro Rechner unterscheidet sich nur der Pfad zum Vault. Er steht als eine Zeile in `~/.claude/obsidian-vault`.

## Voraussetzungen

- Claude Code
- Ein Obsidian-Vault, also ein Ordner mit Markdown-Dateien. Obsidian muss dafür nicht laufen.
- Für mehrere Rechner: ein Sync für den Vault (Obsidian Sync, Git, iCloud oder ähnlich). Das Plugin synchronisiert nichts.

## Installation

In Claude Code:

```text
/plugin marketplace add aerohdev/obsidian-vault-plugin
/plugin install obsidian-vault@obsidian-vault
```

Danach einmal pro Rechner:

```text
/obsidian-vault:setup
```

Der Befehl

1. findet deinen Vault über Obsidians eigene Vault-Liste oder fragt nach dem Pfad,
2. speichert den Pfad in `~/.claude/obsidian-vault`,
3. trägt den Vault nach deiner Bestätigung in `~/.claude/settings.json` unter `permissions.additionalDirectories` ein, damit Sessions ohne Rückfrage darauf zugreifen können,
4. legt `CLAUDE.md` und `Projekte/_Vorlage.md` im Vault an, falls sie fehlen. Vorhandene Dateien werden nicht überschrieben.

Du kannst den Pfad auch direkt mitgeben: `/obsidian-vault:setup ~/Dokumente/MeinVault`

Die Einrichtung gilt ab der nächsten Session.

## Aufbau im Vault

```text
MeinVault/
├── CLAUDE.md            Regeln für Claude, wird in jeder Session geladen
└── Projekte/
    ├── _Vorlage.md      Vorlage für neue Projektnotizen
    └── mein-projekt.md  eine Notiz pro Projekt, benannt nach dem Repo-Ordner
```

Eine Projektnotiz sieht so aus:

```markdown
---
status: aktiv
repo:
aktualisiert:
---

## Stand
## Nächster Schritt
## Offene Fragen
## Entscheidungen
```

Außerhalb von `Projekte/` liest Claude nur und schreibt nichts, außer du bittest ausdrücklich darum.

## Regeln anpassen

Bearbeite `CLAUDE.md` in deinem Vault. Die Datei wird bei jedem Sessionstart vollständig in den Kontext geladen, also halte sie kurz. Die mitgelieferte Fassung steht in [vault-template/CLAUDE.md](vault-template/CLAUDE.md).

## Konfiguration

| Was | Wo |
| --- | --- |
| Vault-Pfad | eine Zeile in `~/.claude/obsidian-vault`, `~` am Anfang ist erlaubt |
| Vault-Pfad überschreiben | Umgebungsvariable `OBSIDIAN_VAULT`, hat Vorrang vor der Datei |
| Zugriff ohne Rückfrage | `permissions.additionalDirectories` in `~/.claude/settings.json` |

Ist auf einem Rechner kein Vault eingerichtet, schreibt Claude dort nichts in einen Vault und weist nur auf `/obsidian-vault:setup` hin.

## Grenzen

- Der Hook ist ein `sh`-Skript. Auf macOS und Linux läuft er direkt, unter Windows ist er ungetestet.
- Claude aktualisiert Notizen, weil die Regeln es verlangen, nicht durch einen erzwungenen Schritt am Session-Ende. Es kann also vorkommen, dass eine Notiz nicht nachgezogen wird.
- In den Vault gehören keine Zugangsdaten. Alles, was dort steht, kann in den Kontext einer Session gelangen.

## Entfernen

```text
/plugin uninstall obsidian-vault@obsidian-vault
```

Danach bei Bedarf `~/.claude/obsidian-vault` löschen und den Vault-Eintrag aus `permissions.additionalDirectories` nehmen. Dein Vault bleibt unberührt.

## Entwicklung

```bash
sh test.sh
```

Der Test prüft den Hook mit fehlendem Vault, mit Pfaddatei und mit `OBSIDIAN_VAULT`.

## Lizenz

[MIT](LICENSE)

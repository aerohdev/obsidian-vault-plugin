# Regeln für Claude in diesem Vault

Diese Datei wird in jeder Claude-Code-Session geladen. Änderungen hier gelten sofort auf allen Systemen.

## Wo was liegt

- `Projekte/<name>.md`: genau eine Notiz pro Projekt. `<name>` ist der Ordnername des Git-Repos (z. B. `mein-projekt`).
- `Projekte/_Vorlage.md`: Vorlage für neue Projektnotizen.
- Alles außerhalb von `Projekte/` gehört dem Nutzer. Dort nur lesen, nie schreiben, außer auf ausdrückliche Bitte.

## Die Notiz zum aktuellen Projekt finden

1. Name = Ordnername des Git-Root der Session.
2. Datei = `Projekte/<name>.md`.
3. Gibt es sie nicht: einmal fragen, ob sie aus der Vorlage angelegt werden soll.

## Wann lesen

- Wenn der Nutzer nach Stand, nächsten Schritten oder früheren Entscheidungen fragt.
- Vor größerer Arbeit in einem Projekt: Abschnitte „Stand“ und „Nächster Schritt“ lesen.

## Wann schreiben

Nach erledigter Arbeit, die den Projektstand ändert:

- „Stand“ und „Nächster Schritt“ überschreiben, nicht anhängen. Je höchstens 5 Zeilen.
- „Entscheidungen“: neue Zeile oben anhängen, Format `- JJJJ-MM-TT: Entscheidung, weil Grund`.
- „Offene Fragen“: erledigte löschen, neue ergänzen.
- `aktualisiert:` im Frontmatter auf das heutige Datum setzen.

## Was nicht in den Vault gehört

- Technische Details, die im Repo stehen (README, CLAUDE.md, Code). Im Vault nur Stand, Entscheidungen, nächste Schritte.
- Zugangsdaten, Tokens, Kundendaten.

## Format

- Verweise auf andere Notizen als `[[Notizname]]`.
- Sprache: Deutsch. Fachbegriffe und Bezeichner bleiben im Original.

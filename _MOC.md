---
type: map-of-content
tags: [moc, navigator, [EXPERTE_SLUG]]
status: living-document
created: YYYY-MM-DD
---

# _MOC — Map of Content

> Zentraler Navigator für das [EXPERTE]-Wissens-Vault.
> Start-Punkt für User und Sub-Agent.

## Schnell-Zugriff

- [[expert|Master-Index]] — Executive Summary + Session Log
- [[AGENT_LOOKUP|Themen-Tabelle]] — welche Files sind für welches Thema relevant
- [[CLAUDE|Claude-Instruktionen]] — wie Claude dieses Vault verwalten soll
- [[PROMPTS|Extraktions-Prompts]] — Prompts zum Wissen-Einfüllen

## Bücher

> Pro Buch eine Deep-Dive-Datei in `knowledge/books/`.

- [Noch leer — siehe PROMPTS.md Prompt 1]

## YouTube

> Pro Video eine Analyse-Datei in `knowledge/youtube/`, Transkripte in `knowledge/youtube/transcripts/`.

- [Noch leer — siehe PROMPTS.md Prompt 2 und 3]

## Frameworks

> Themen-übergreifende, aggregierte Einsichten in `knowledge/frameworks/`.

- [Noch leer — wird beim Buch/Video-Verarbeiten befüllt]

## Zitate

- [[knowledge/quotes/zitate|Zitat-Sammlung]]

## Themen-Cluster

> Wird gefüllt sobald mehr Files da sind. Siehe [[AGENT_LOOKUP]] für die Zuordnung Thema → Files.

### [THEMA 1]
- [Files]

### [THEMA 2]
- [Files]

## Workflow-Hinweise

1. Neue Quelle kommt rein → in `documents/` ablegen
2. Prompt aus `PROMPTS.md` nutzen → Claude verarbeitet sie
3. Neue Files landen in `knowledge/` mit Wikilinks zurück zu `_MOC.md` und `expert.md`
4. `AGENT_LOOKUP.md` updaten damit der Agent die neuen Files findet

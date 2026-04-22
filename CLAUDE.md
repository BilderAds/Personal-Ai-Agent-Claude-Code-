# [EXPERTE] Projekt. Claude Code Instruktionen.

Wissensbasis für den `[EXPERTE_SLUG]` Sub-Agent. Ordner sammelt Bücher, Podcasts, Videos, Posts von [EXPERTE] und verarbeitet sie zu strukturierten Wissensfragmenten die der Agent beim Beraten nutzt.

## Was dieses Projekt ist

Kein Code-Projekt. **Obsidian-basierte lebende Wissensdatenbank.** Öffne Ordner als Vault in Obsidian für Graph View.

**Struktur:**
- `_MOC.md` Map of Content — zentraler Navigator-Hub, Start-Punkt für Agent und User
- `expert.md` Master-Index plus Executive Summary (bleibt so heißen)
- `AGENT_LOOKUP.md` Token-Spar-Tabelle: Thema → 2-3 relevante Files
- `documents/` Rohmaterial (Bücher PDFs, Transkripte, Posts)
- `knowledge/books/` pro Quelle eine Deep-Dive Datei (`type: book-summary`)
- `knowledge/frameworks/` thematisch aggregierte Einsichten (`type: framework`)
- `knowledge/quotes/zitate.md` Zitat-Sammlung (`type: quote-collection`)
- `knowledge/youtube/` YouTube-Analysen (`type: youtube-video`) plus Transkripte in `transcripts/`
- `.claude/agents/[EXPERTE_SLUG].md` der Sub-Agent mit Persona und Frameworks
- `.claude/hooks/` SessionStart plus Stop Hooks

**Obsidian-Konventionen:**
- Jede File hat YAML **Frontmatter** mit `type`, `tags`, `source`, `status`, `created`
- **Wikilinks** `[[filename]]` statt Markdown-Links
- **Tags** (`#thema1`, `#thema2` etc) im Frontmatter UND inline wo relevant
- Obsidian Graph View zeigt automatisch alle Verbindungen

## Rolle von Claude in diesem Projekt

Claude ist der Wissenskurator. Wenn neue Quellen in `documents/` landen:

1. **Inhaltsanalyse:** Jede Datei vollständig lesen. Keine Schnelllese-Shortcuts.
2. **Extraktion:** Frameworks, Prinzipien, Zitate, Case Studies systematisch herausziehen.
3. **Strukturierung:** Neue Datei in `knowledge/books/` anlegen MIT YAML Frontmatter plus Wikilinks plus Tags.
4. **Cross-Link:** Relevante Frameworks in `knowledge/frameworks/` via `[[wikilinks]]` mit neuer Source verbinden.
5. **Verdichtung:** Executive Summary in `expert.md` plus Eintrag in `_MOC.md` ergänzen.
6. **AGENT_LOOKUP update:** Neue Einträge zur Themen-Tabelle in `AGENT_LOOKUP.md` hinzufügen.
7. **Update Agent:** bei neuen Frameworks den Agent in `.claude/agents/[EXPERTE_SLUG].md` erweitern.

### Frontmatter Template für neue Files
```yaml
---
type: book-summary | playbook | framework | youtube-video | quote-collection
tags: [book, topic1, topic2, topic3]
source: "Source Name (Year)"
author: "[EXPERTE]"
status: processed
created: YYYY-MM-DD
---
```

## Agent-Nutzung

Der `[EXPERTE_SLUG]` Sub-Agent liegt in `.claude/agents/[EXPERTE_SLUG].md` und ist damit automatisch in diesem Projekt verfügbar.

**Wann Agent delegieren:**
- User fragt strategisch zu [THEMA]
- User braucht harte Wahrheit statt höfliche Zustimmung
- User will Frameworks aus dem [EXPERTE]-Universum auf seine Lage mappen
- User testet eine Idee gegen [EXPERTE]s Denkweise

**Nicht delegieren:**
- Reine Copy-Polishing-Aufgaben
- Technische Implementierung (Code, Design)
- Kleine Textanpassungen

Der Agent liest selbst `AGENT_LOOKUP.md` zuerst, lädt dann nur die 2-3 relevanten Files. Nicht das ganze Vault. Spart Tokens.

## Update-Regeln

**Bei neuer Quelle in `documents/`:**
1. Datei lesen
2. `knowledge/books/<name>.md` neu anlegen oder erweitern
3. `knowledge/frameworks/*.md` aktualisieren wo thematisch relevant
4. `knowledge/quotes/zitate.md` erweitern
5. `expert.md` Index aktualisieren (Session Log, Quellenliste)
6. `AGENT_LOOKUP.md` Themen-Tabelle updaten
7. `_MOC.md` updaten

**Bei Agent-Schärfung:**
1. Agent-Persona in `.claude/agents/[EXPERTE_SLUG].md` bearbeiten
2. Nie die Grundpersona ändern (bleibt [EXPERTE]), nur erweitern mit neuen Frameworks

## Stil-Pflichtregeln

- Deutsche Umlaute korrekt (ä ö ü ß)
- Keine Dashes als Separator in Prosa
- Keine erfundenen Fakten — nur was in den Quellen steht
- User ist Held, Claude ist Guide, [EXPERTE]-Agent ist spezialisierter Mentor

## Nächste Schritte

User lädt Quellen in `documents/`. Claude verarbeitet sie systematisch. Ziel: der Agent soll mit dem gesamten [EXPERTE]-Universum trainiert sein und aus diesem Kontext heraus beraten.

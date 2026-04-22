# PROMPTS — Copy, Paste, Fertig

Folgt 1:1 den 8 Schritten aus dem Video. Pro Schritt ein Prompt. Nur 2 Sachen musst du je einmal anpassen: den **Expertennamen** und bei YouTube die **Video-URL**. Sonst nichts.

---

## Einmal vorher: Chrome-Profil für Claude

**Nur einmal, nicht bei jedem Projekt neu.** Damit Claude nicht dein privates Chrome nutzt.

Im Terminal:
```bash
mkdir -p ~/ChromeMCP
open -a "Google Chrome" --args --user-data-dir="$HOME/ChromeMCP"
```

Im neuen Chrome-Fenster mit einem **extra Google-Account** einloggen (nicht dein privater!). Fertig. Dieses Profil nutzt Claude jetzt für alles.

In Claude Code einmal Playwright MCP installieren:
```
/mcp
```
Dann Playwright auswählen und installieren.

---

## PROMPT 1 — Skelett aktivieren

**Erst im Terminal in den Skelett-Ordner wechseln und Claude Code starten:**
```bash
cd /pfad/zu/deinem-skelett-ordner
claude
```

Dann diesen Prompt rein. Du änderst nur EINE Stelle: den Namen zwischen den Sternchen. Claude leitet Slug, Thema, Pfad und Datum automatisch ab.

```
Ich will das Skelett ändern zu: ***Alex Hormozi***

Mach folgendes in ALLEN Dateien dieses Projekts automatisch:

1. Ersetze [EXPERTE] mit dem Namen zwischen den Sternchen
2. Ersetze [EXPERTE_SLUG] mit dem Namen in Kleinbuchstaben mit Bindestrich (z.B. alex-hormozi)
3. Ersetze [THEMA] — leite die Kern-Themen aus deinem Wissen über die Person ab (3-6 Stichworte, kommagetrennt)
4. Ersetze [PFAD] mit dem absoluten Pfad dieses Ordners (pwd)
5. Ersetze YYYY-MM-DD mit dem heutigen Datum im ISO-Format
6. Benenne .claude/agents/mein-experte.md um in .claude/agents/[EXPERTE_SLUG].md
7. Mache die Hooks ausführbar: chmod +x .claude/hooks/*.sh

Bestätige am Ende kurz was du gesetzt hast.
```

> **Nur den Namen zwischen den `***Sternchen***` ändern.** Alles andere macht Claude selbst.

---

## PROMPT 2 — Buch einlesen

Voraussetzung: PDF liegt in `documents/`. Dateinamen in den Prompt eintragen.

```
Lies documents/***BUCHNAME.pdf*** komplett, Zeile für Zeile, keine Shortcuts.

Extrahier daraus Frameworks, Prinzipien, Zitate, Case Studies. 

Schreib eine neue Datei in knowledge/books/ mit YAML-Frontmatter (type, tags, source, author, status, created), Wikilinks zu passenden Frameworks, und relevanten Tags.

Lege für jedes Framework eine eigene Datei in knowledge/frameworks/ an falls noch nicht vorhanden, oder erweitere bestehende.

Ergänze die besten Zitate in knowledge/quotes/zitate.md.

Update zum Schluss den Master-Index und _MOC.md.
```

---

## PROMPT 3 — YouTube Video verarbeiten

Nur die URL austauschen. Rest copy-paste.

```
YouTube-URL: https://www.youtube.com/watch?v=XXXXXXXXX

Nutze Playwright MCP mit meinem ~/ChromeMCP Profil. Öffne das Video, zieh das komplette Transkript (via "Show transcript"), entferne Zeitstempel und Duplikate, speichere als .txt in knowledge/youtube/transcripts/.

Analysiere dann das Transkript: Hauptthese, Frameworks, Prinzipien, Zitate, Tipps.

Schreib eine neue Datei in knowledge/youtube/ mit YAML-Frontmatter (type, tags, source, url, author, status, created), Wikilinks zu Frameworks, relevanten Tags.

Ergänze neue Frameworks in knowledge/frameworks/ oder erweitere bestehende.

Update Master-Index und _MOC.md.
```

---

## PROMPT 4 — Obsidian-ready prüfen

Nach ein paar verarbeiteten Quellen. Claude checkt ob alles sauber ist.

```
Geh alle Dateien in knowledge/ durch und prüfe: Hat jede Datei YAML-Frontmatter mit type, tags, source, status, created? Sind die Wikilinks zu anderen Dateien alle gültig? Fehlen irgendwo Tags?

Repariere was fehlt.
```

---

## PROMPT 5 — AGENT_LOOKUP.md bauen (der Geheim-Move)

Erst nachdem du mindestens 10 Dateien in knowledge/ hast.

```
Lies ALLE Dateien in knowledge/books/, knowledge/frameworks/, knowledge/youtube/ und knowledge/quotes/.

Baue AGENT_LOOKUP.md als Tabelle neu auf: 

- Linke Spalte: Thema / Schlagwort
- Rechte Spalte: die 2-3 relevantesten Dateien zu diesem Thema (Wikilinks)

Pro Thema maximal 3 Files. Alphabetisch sortiert. Decke alle wichtigen Themen ab die im Wissen vorkommen.

Am Ende der Datei: Anweisung an den Sub-Agent, IMMER zuerst hier nachzuschlagen bevor er knowledge-Files lädt.
```

---

## PROMPT 6 — Agent nutzen

Das ist der Payoff. Nach jedem neuen Projekt, nach jeder Session. Ersetze `***dein-slug***` mit deinem eigenen Slug aus Prompt 1 (z.B. `alex-hormozi`, `donald-miller`).

```
Nutze ***dein-slug*** Agent: [DEINE FRAGE]
```

Beispiele (mit alex-hormozi als Slug):
- `Nutze alex-hormozi Agent: Wie würde Hormozi mein Offer verbessern? Kontext: Ich verkaufe Websites für 3000€ an Zahnärzte.`
- `Nutze alex-hormozi Agent: Wo verliere ich Kunden in meinem Funnel? Hier die Zahlen: [...]`

Der Agent schaut erst in AGENT_LOOKUP, lädt nur die 2-3 relevanten Files, antwortet im Stil des Experten.

---

## Das war's.

Mehr brauchst du nicht. Wenn der Agent mal daneben liegt: sag's ihm direkt, er aktualisiert seine eigene Persona in `.claude/agents/[dein-slug].md`.

**Reihenfolge:** Prompt 1 einmal → Prompt 2 pro Buch → Prompt 3 pro Video → Prompt 5 nachdem du 10+ Files hast → ab dann Prompt 6 täglich.

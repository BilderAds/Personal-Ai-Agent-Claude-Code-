# Agent Skelett

Vorgefertigtes Skelett um dir einen eigenen Claude Code Sub-Agent aus dem Wissen eines Experten zu bauen. Bücher, YouTube-Videos, Podcasts — alles rein, strukturieren lassen, fertig. Der Agent berät dich dann token-effizient aus diesem Wissen.

Funktioniert für jeden Experten: Alex Hormozi, Donald Miller, Eugene Schwartz, Gary Vee, wen auch immer du reinpacken willst.

## Was du brauchst

- **Claude Code** — https://docs.claude.com/claude-code (kostenloser Download)
- **Obsidian** — https://obsidian.md (kostenlos, deine Wissens-Datenbank)
- **Playwright MCP** — für YouTube-Transkripte (Setup-Befehl siehe `PROMPTS.md`)
- **Eigenes Chrome-Profil für Claude** — NICHT dein privates! (Setup-Befehl siehe `PROMPTS.md`)

## Los geht's

1. Dieses Repo clonen oder runterladen
2. Ordner in deinen Projekte-Pfad verschieben und umbenennen wie du willst (z.B. "Alex Hormozi")
3. Ordner als Vault in **Obsidian** öffnen (Graph View aktivieren)
4. Im Terminal in den Ordner wechseln und **Claude Code** starten:
   ```bash
   cd "/pfad/zu/deinem/ordner"
   claude
   ```
5. `PROMPTS.md` öffnen und die Prompts der Reihe nach in Claude reinpasten

Das Skelett macht sich beim ersten Prompt selbst startklar — du musst nur den Experten-Namen einmal angeben.

## Wie der Agent arbeitet

Sobald Wissen eingefüllt ist:

1. Du fragst: `Nutze [dein-slug] Agent: Wie würde [Experte] mein Offer verbessern?`
2. Der Sub-Agent liest erst `AGENT_LOOKUP.md` → findet die 2-3 passenden Wissens-Files
3. Lädt NUR diese Files (nicht alles!) → spart ~70% Tokens
4. Antwortet dir im Stil des Experten, gestützt auf dessen echtes Wissen

## Der Trick: AGENT_LOOKUP.md

Das ist der wichtigste Teil. Ohne AGENT_LOOKUP lädt der Agent bei jeder Frage das GANZE Vault — teuer und langsam. Mit AGENT_LOOKUP schaut er zuerst in eine Tabelle `Thema → 2-3 passende Files` und lädt nur die. Spart ~70% Tokens.

**Wichtig:** Baue AGENT_LOOKUP.md erst NACHDEM du mindestens 10-15 Wissens-Files hast. Dafür gibt's einen fertigen Prompt in `PROMPTS.md`.

## Ordner-Erklärung

```
dein-skelett/
├── .claude/              # Claude Code Konfiguration
│   ├── settings.json     # Hooks-Verbindung
│   ├── agents/           # Sub-Agent Definition
│   └── hooks/            # Auto-Laden beim Start, Auto-Erinnerung beim Ende
├── .obsidian/            # Obsidian Vault Config (Graph mit Tag-Farben)
├── knowledge/            # Strukturiertes Wissen (hier wächst deine Basis)
│   ├── books/            # Ein Buch = eine .md Datei
│   ├── youtube/          # Ein Video = eine .md Datei + Transkript
│   ├── frameworks/       # Themen-übergreifende Frameworks
│   └── quotes/           # Zitat-Sammlung
├── documents/            # Rohmaterial (PDFs, Transkripte, Rohdaten)
├── sessions/             # Deine Beratungs-Sessions mit dem Agent
├── CLAUDE.md             # Haupt-Instruktionen für Claude
├── expert.md             # Master-Index + Executive Summary
├── _MOC.md               # Map of Content (Navigator)
├── AGENT_LOOKUP.md       # Token-Spar-Tabelle: Thema → 2-3 Files
└── PROMPTS.md            # Alle Prompts zum Kopieren
```

## Fragen? Verbesserungen?

Fork das Repo, mach's besser, Pull Request.

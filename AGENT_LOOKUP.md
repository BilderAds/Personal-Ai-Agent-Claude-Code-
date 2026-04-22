---
type: agent-lookup-table
tags: [lookup, sub-agent, token-optimization]
status: living-document
created: YYYY-MM-DD
---

# AGENT_LOOKUP — Thema → Files Mapping

> **Token-Spar-Tabelle für den `[EXPERTE_SLUG]` Sub-Agent.**
>
> Statt bei jeder Anfrage alle Wissens-Files zu laden (teuer, langsam), schlägt der Agent zuerst hier nach welche 2-3 Files für das aktuelle Thema relevant sind und lädt nur diese.
>
> Einsparung: ~70% Tokens gegenüber Full-Context-Load.

## Anweisung an den Sub-Agent

**IMMER zuerst hier nachschlagen, bevor du knowledge-Files lädst.**

1. Identifiziere Thema der User-Anfrage (ein oder zwei Schlagworte)
2. Finde passende Zeile(n) in der Tabelle unten
3. Lade NUR die dort verlinkten Files (max 3)
4. Falls kein Thema matcht: lade `expert.md` und max 2 `knowledge/frameworks/*` nach bestem Guess
5. Niemals das ganze `knowledge/` laden

## Themen-Tabelle

| Thema / Schlagwort | Relevante Files (max 3) |
|--------------------|--------------------------|
| [Beispiel: Pricing] | [[knowledge/books/buchname]], [[knowledge/frameworks/pricing]] |
| [Thema 2] | ... |

> **Hinweis:** Diese Tabelle ist leer. Fülle sie mit Prompt 4 aus `PROMPTS.md` sobald du mindestens 10-15 Files in `knowledge/` hast. Der Prompt lässt Claude die Tabelle automatisch aus dem vorhandenen Wissen bauen.

## Pflege

- **Bei neuer Quelle:** Thema(s) prüfen. Falls Thema schon existiert, File ergänzen (max 3 pro Thema, ersetze das am wenigsten relevante). Falls Thema neu, neue Zeile.
- **Regelmäßig:** Alle paar Wochen prüfen ob Themen-Zuordnung noch passt.

## Fallback-Regeln

Wenn kein Thema matcht:
1. `expert.md` laden (immer)
2. `_MOC.md` laden für Orientierung
3. Max 2 Files aus `knowledge/frameworks/` die vom Namen her am ehesten passen
4. NIEMALS alle `knowledge/books/` oder `knowledge/youtube/` laden

## Cross-Referenzen

- [[_MOC]] — Map of Content
- [[expert|Master-Index]]

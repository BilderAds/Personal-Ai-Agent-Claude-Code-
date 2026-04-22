#!/bin/bash
# [EXPERTE] Knowledge Update Reminder.
# Wird von Claude Code am Session-Ende ausgefuehrt.

EXPERT_FILE="[PFAD]/expert.md"

cat <<EOF
{
  "systemMessage": "Session endet. Wenn neue [EXPERTE]-Quellen verarbeitet wurden: knowledge/books und knowledge/frameworks aktualisiert, expert.md Index ergaenzt, Session Log in expert.md ergaenzt, AGENT_LOOKUP.md Themen-Tabelle erweitert. Wenn Agent geschaerft wurde: .claude/agents/[EXPERTE_SLUG].md aktualisiert. Datei: $EXPERT_FILE"
}
EOF

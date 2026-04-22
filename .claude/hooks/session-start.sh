#!/bin/bash
# [EXPERTE] Knowledge Loader.
# Wird von Claude Code beim Session-Start ausgefuehrt.
# Laedt expert.md plus eine Uebersicht der Knowledge Base.

EXPERT_FILE="[PFAD]/expert.md"
KNOWLEDGE_DIR="[PFAD]/knowledge"
DOCUMENTS_DIR="[PFAD]/documents"
LOOKUP_FILE="[PFAD]/AGENT_LOOKUP.md"

if [ ! -f "$EXPERT_FILE" ]; then
  echo "WARN: expert.md nicht gefunden unter $EXPERT_FILE" >&2
  exit 0
fi

echo "# [EXPERTE] Knowledge Base (automatisch geladen)"
echo ""
echo "Wissensbasis fuer den [EXPERTE_SLUG] Sub-Agent."
echo "Der Agent liegt unter .claude/agents/[EXPERTE_SLUG].md und wird bei strategischen Fragen delegiert."
echo ""
echo "Wichtig: Der Agent nutzt AGENT_LOOKUP.md um Token-effizient zu arbeiten."
echo ""
echo "---"
echo ""
cat "$EXPERT_FILE"
echo ""
echo "---"
echo ""
echo "## Verfuegbare Knowledge Files"
echo ""
echo "### Books und Quellen:"
if [ -d "$KNOWLEDGE_DIR/books" ]; then
  for f in "$KNOWLEDGE_DIR/books/"*.md; do
    if [ -f "$f" ]; then
      echo "- $(basename "$f")"
    fi
  done
fi
echo ""
echo "### Frameworks (thematisch):"
if [ -d "$KNOWLEDGE_DIR/frameworks" ]; then
  for f in "$KNOWLEDGE_DIR/frameworks/"*.md; do
    if [ -f "$f" ]; then
      echo "- $(basename "$f")"
    fi
  done
fi
echo ""
echo "### YouTube:"
if [ -d "$KNOWLEDGE_DIR/youtube" ]; then
  for f in "$KNOWLEDGE_DIR/youtube/"*.md; do
    if [ -f "$f" ]; then
      echo "- $(basename "$f")"
    fi
  done
fi
echo ""
echo "### Rohmaterial in documents/:"
if [ -d "$DOCUMENTS_DIR" ]; then
  ls -1 "$DOCUMENTS_DIR" 2>/dev/null | head -20 | sed 's/^/- /'
fi
echo ""
echo "---"
echo ""
echo "## AGENT_LOOKUP verfuegbar:"
if [ -f "$LOOKUP_FILE" ]; then
  echo "Ja, unter $LOOKUP_FILE. Sub-Agent soll IMMER zuerst dort nachschlagen."
else
  echo "WARN: AGENT_LOOKUP.md noch nicht angelegt. Siehe PROMPTS.md Prompt 4."
fi

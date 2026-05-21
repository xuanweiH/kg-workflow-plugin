#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="${PROJECT_ROOT:-$(pwd)}"
PLUGIN_DIR="${KG_WORKFLOW_PLUGIN_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"

cd "$PROJECT_ROOT"

if [ ! -x "$PLUGIN_DIR/scripts/kgx" ]; then
  echo "KG workflow plugin not found: $PLUGIN_DIR"
  exit 0
fi

if [ ! -f "graphify-out/graph.json" ] || [ ! -f ".gitnexus/meta.json" ]; then
  echo "KG workflow is not initialized. Run: $PLUGIN_DIR/scripts/kgx init"
  exit 0
fi

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  changed="$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')"
  if [ "${changed:-0}" -gt 8 ]; then
    echo "KG workflow may be stale: $changed changed file(s). Run: $PLUGIN_DIR/scripts/kgx update"
  else
    echo "KG workflow ready: Graphify + GitNexus indexes found."
  fi
else
  echo "KG workflow ready: Graphify + GitNexus indexes found."
fi

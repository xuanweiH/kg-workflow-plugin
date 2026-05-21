#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="${PROJECT_ROOT:-$(pwd)}"
PLUGIN_DIR="${KG_WORKFLOW_PLUGIN_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
KG_DIR="$PROJECT_ROOT/.kg-workflow"
PENDING_FILE="$KG_DIR/update.pending"

cd "$PROJECT_ROOT"

if [ ! -x "$PLUGIN_DIR/scripts/kgx" ]; then
  echo "KG workflow plugin not found: $PLUGIN_DIR"
  exit 0
fi

if [ "${KG_WORKFLOW_DRY_RUN:-0}" = "1" ]; then
  echo "KG workflow post-write hook ok."
  exit 0
fi

if [ -f ".gitnexus/meta.json" ] || [ -f "graphify-out/graph.json" ]; then
  mkdir -p "$KG_DIR"
  touch "$PENDING_FILE"
  "$PLUGIN_DIR/scripts/kgx" update >/tmp/kg-workflow-update.log 2>&1 &
  echo "KG workflow update started in background."
fi

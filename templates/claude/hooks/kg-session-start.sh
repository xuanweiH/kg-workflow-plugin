#!/usr/bin/env bash
KG_WORKFLOW_PLUGIN_DIR="${KG_WORKFLOW_PLUGIN_DIR:-{{PLUGIN_DIR}}}"
export KG_WORKFLOW_PLUGIN_DIR
exec "$KG_WORKFLOW_PLUGIN_DIR/hooks/kg-session-start.sh"

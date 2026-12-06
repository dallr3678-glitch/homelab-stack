#!/usr/bin/env bash
set -e

AGENT_NAME="${1:-antigravity-agent-1}"
WORKSPACE_DIR="$HOME/ai-sandboxes/$AGENT_NAME"

mkdir -p "$WORKSPACE_DIR"

if ! command -v sbx >/dev/null 2>&1; then
  echo "Error: Docker Sandboxes CLI (sbx) is not installed."
  exit 1
fi

sbx run agy --name "$AGENT_NAME" --workspace "$WORKSPACE_DIR"

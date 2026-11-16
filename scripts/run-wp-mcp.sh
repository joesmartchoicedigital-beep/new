#!/usr/bin/env bash
set -euo pipefail

ENV_FILE="${CLAUDE_PROJECT_DIR:-.}/.env"
if [ -f "$ENV_FILE" ]; then
  set -a
  # shellcheck disable=SC1090
  . "$ENV_FILE"
  set +a
fi

exec npx -y @automattic/mcp-wordpress-remote@latest

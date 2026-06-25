#!/bin/bash
set -euo pipefail

# Only run in Claude Code remote (web) environments — skip on local machines
# where ECC is already installed manually.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "[ECC session-start] Installing ECC skills, rules, and commands into ~/.claude/ ..."
bash "$CLAUDE_PROJECT_DIR/install.sh" --profile full

echo "[ECC session-start] Done."

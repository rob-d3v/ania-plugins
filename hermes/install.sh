#!/usr/bin/env bash
# Ania for Hermes Agent: skills (portable plugin) + the signed-in MCP server.
# Usage: bash install.sh
# Another profile: run it through that profile's alias, or with HERMES_HOME pointing at the profile folder.
set -euo pipefail
URL="https://mcp-avatar.diatech.solutions/mcp/ania?oauth=1"
HERMES="${HERMES:-hermes}"
"$HERMES" plugins install rob-d3v/ania-plugins/plugins/ania --enable
"$HERMES" mcp add ania --url "$URL" --auth oauth
echo "Now sign in (opens the Ania page in your browser):  $HERMES mcp login ania"

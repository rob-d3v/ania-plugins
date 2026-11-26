#!/usr/bin/env bash
# All Ania host-plugin checks. Run from anywhere: bash brand/plugins/tests/run-all.sh
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
step() { echo; echo "== $*"; }
run() { "$@" || { echo "FAILED: $*"; fail=1; }; }

step "Claude Code: marketplace + plugin (directory profile, strict)"
run claude plugin validate .
run claude plugin validate --profile directory --strict plugins/ania
step "Hermes: Agent Plugins v1"
if command -v hermes >/dev/null; then run hermes plugins validate plugins/ania; else echo "skip (no hermes)"; fi
step "Antigravity: agy validate --strict (+ skills in sync)"
AGY="$(ls "$HOME"/.local/share/mise/installs/antigravity-cli/latest/agy 2>/dev/null || true)"  # not the mise shim: it can hang on auto-update
if [ -n "$AGY" ] && "$AGY" --version >/dev/null 2>&1; then run "$AGY" plugin validate --strict antigravity/ania; run "$AGY" plugin validate --strict plugins/ania; else echo "skip (no agy)"; fi
run diff -r plugins/ania/skills antigravity/ania/skills
step "Omarchy: omaania manifest"
if command -v omarchy >/dev/null && [ -d "${OMAANIA:-$HOME/work/omaania}" ]; then run omarchy plugin validate "${OMAANIA:-$HOME/work/omaania}"; else echo "skip"; fi
step "JSON files parse"
run python3 -c "import json,glob,sys; [json.load(open(f)) for f in glob.glob('**/*.json', recursive=True)+glob.glob('**/.*/*.json', recursive=True)+glob.glob('**/.mcp.json', recursive=True)]; print('ok')"
step "OBS script (fake obslua)"
run luajit tests/obs_script_test.lua
step "Live MCP"
run node tests/live-mcp.mjs
echo; [ $fail = 0 ] && echo "ALL GREEN" || echo "SOME CHECKS FAILED"; exit $fail

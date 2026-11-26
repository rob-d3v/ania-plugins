#!/usr/bin/env bash
# Copies the shared parts of plugins/ania into the Antigravity package (skills, assets, README, LICENSE).
set -euo pipefail
cd "$(dirname "$0")/.."
for d in skills assets; do rm -rf "antigravity/ania/$d"; cp -r "plugins/ania/$d" "antigravity/ania/$d"; done
cp plugins/ania/README.md plugins/ania/LICENSE antigravity/ania/

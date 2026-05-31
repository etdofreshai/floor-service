#!/usr/bin/env bash
set -euo pipefail

mkdir -p /workspace /workspace/.codex
cd /workspace

if [ ! -d .git ]; then
  git init >/dev/null 2>&1 || true
  git config --global --add safe.directory /workspace || true
fi

cat > /workspace/README.floorservice.txt <<'EOF'
FloorService container is ready.

Workspace volume: /workspace
Codex home: /workspace/.codex

Run commands from a shell inside the container, for example:
  codex --version
  codex exec "your task"

This service intentionally stays alive with sleep infinity by default so Dokploy can keep a reusable Codex container attached to the AI sessions volume.
EOF

echo "FloorService ready"
echo "workspace=/workspace"
echo "codex_home=${CODEX_HOME:-/workspace/.codex}"
echo -n "codex_version="
codex --version || true

exec "$@"

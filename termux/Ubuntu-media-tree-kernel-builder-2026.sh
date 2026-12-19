#!/data/data/com.termux/files/usr/bin/bash
# Versión Termux de Ubuntu-media-tree-kernel-builder-2026. No requiere root.
set -euo pipefail
echo "Ubuntu-media-tree-kernel-builder-2026 — versión Termux"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
if [ -f "$ROOT/README.md" ]; then head -20 "$ROOT/README.md"; fi
if [ $# -gt 0 ]; then
  echo "Ejecutando: $*"
  "$@"
else
  echo "Uso: ./Ubuntu-media-tree-kernel-builder-2026.sh <comando> [args...]"
  echo "Ejemplo: ./Ubuntu-media-tree-kernel-builder-2026.sh bash $ROOT/scripts/build.sh"
fi

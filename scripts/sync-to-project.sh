#!/usr/bin/env bash
# Prepara un proyecto para los agentes. Nunca sobrescribe archivos existentes.
# Uso: scripts/sync-to-project.sh /ruta/al/proyecto
set -euo pipefail

MEMORY_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT="${1:?Uso: $0 /ruta/al/proyecto}"
[ -d "$PROJECT" ] || { echo "No existe: $PROJECT" >&2; exit 1; }

copy_if_missing() {
  local src="$1" dest="$PROJECT/$2"
  if [ -e "$dest" ]; then
    echo "• Ya existe, no se toca: $2"
  else
    mkdir -p "$(dirname "$dest")"
    cp "$src" "$dest"
    echo "✚ Creado: $2"
  fi
}

copy_if_missing "$MEMORY_DIR/templates/project-AGENTS.md"       "AGENTS.md"
copy_if_missing "$MEMORY_DIR/templates/project-CLAUDE.md"       "CLAUDE.md"
copy_if_missing "$MEMORY_DIR/.github/copilot-instructions.md"   ".github/copilot-instructions.md"
if [ -f "$PROJECT/package.json" ]; then
  copy_if_missing "$MEMORY_DIR/templates/ci-node.yml"           ".github/workflows/ci.yml"
fi

echo
echo "Ahora completa AGENTS.md del proyecto (tipo → idioma, stack, comandos)."

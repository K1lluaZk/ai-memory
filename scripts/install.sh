#!/usr/bin/env bash
# Instala la memoria global para Claude Code y Codex CLI.
# No borra nada: añade una referencia una sola vez y guarda copia .bak.
set -euo pipefail

MEMORY_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AGENTS_FILE="$MEMORY_DIR/AGENTS.md"

add_line_once() {
  local target="$1" line="$2"
  mkdir -p "$(dirname "$target")"
  if [ -f "$target" ] && grep -Fqx "$line" "$target"; then
    echo "✔ Ya configurado: $target"
    return
  fi
  if [ -f "$target" ]; then
    cp "$target" "$target.bak"
    printf '\n' >> "$target"
  fi
  printf '%s\n' "# Memoria global de Mario (ai-memory)" "$line" >> "$target"
  echo "✚ Añadido a: $target"
}

# Claude Code: import con @ruta
add_line_once "$HOME/.claude/CLAUDE.md" "@$AGENTS_FILE"

# Codex CLI: no tiene imports, se indica la ruta para que la lea
add_line_once "$HOME/.codex/AGENTS.md" "Lee y sigue siempre la memoria en: $AGENTS_FILE (y los archivos que enlaza)."

echo
echo "Listo. Para Cursor y ChatGPT pega templates/user-rules-short.md en sus ajustes (ver README)."

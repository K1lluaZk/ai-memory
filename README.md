# ai-memory

Fuente única de verdad con mis convenciones, stack, arquitectura y aprendizajes, para que mis agentes de IA
(Claude, Cursor, Copilot, ChatGPT/Codex) sepan cómo trabajo sin que tenga que repetir el contexto.

- **Empieza por [`AGENTS.md`](AGENTS.md)** — es lo que leen los agentes.
- Todo lo demás es detalle enlazado desde ahí.

## Estructura

```
ai-memory/
├── AGENTS.md                      # Fuente única de verdad (Codex, Cursor y otros lo leen directo)
├── CLAUDE.md                      # Importa AGENTS.md para Claude Code
├── .cursor/rules/ai-memory.mdc    # Regla siempre activa para Cursor
├── .github/copilot-instructions.md# Resumen para Copilot
├── profile/                       # Quién soy y cómo trabajo
├── stack/                         # Tecnologías y cómo las uso
├── conventions/                   # Idioma, git flow, commits, estilo, testing, CI/CD, reglas de seguridad
├── architecture/                  # Patrones y estructuras de carpetas
├── projects/                      # Mis proyectos
├── learnings/                     # Aprendizajes / errores a no repetir
├── templates/                     # Plantillas para proyectos nuevos
└── scripts/                       # Instalación global y sincronización con proyectos
```

## Cómo hacer que los agentes lo usen en **todos** mis proyectos

Los agentes solo leen archivos del proyecto abierto o de su configuración global. Por eso:

### 1. Clonar en una ruta fija

```bash
git clone https://github.com/K1lluaZk/ai-memory.git ~/ai-memory
```

### 2. Instalar la memoria global

```bash
# macOS / Linux / Git Bash
bash ~/ai-memory/scripts/install.sh
```
```powershell
# Windows (PowerShell)
~\ai-memory\scripts\install.ps1
```

Qué hace:

| Agente | Archivo global | Efecto |
|---|---|---|
| Claude Code | `~/.claude/CLAUDE.md` | Agrega `@~/ai-memory/AGENTS.md` (import) |
| Codex CLI | `~/.codex/AGENTS.md` | Apunta a la memoria |

No borra nada: si ya existe el archivo, solo añade la línea una vez y deja copia `.bak`.

### 3. Cursor (global)

Cursor no tiene archivo global: copia el contenido de [`templates/user-rules-short.md`](templates/user-rules-short.md)
en **Settings → Rules → User Rules**.

### 4. ChatGPT (web/app)

Pega [`templates/user-rules-short.md`](templates/user-rules-short.md) en **Personalización → Instrucciones personalizadas**,
o sube `AGENTS.md` como archivo de un Proyecto.

### 5. En cada proyecto (Copilot, Cursor y el equipo)

```bash
bash ~/ai-memory/scripts/sync-to-project.sh /ruta/al/proyecto
```

Copia al proyecto (sin sobrescribir lo que exista): `AGENTS.md` desde plantilla (Cursor y Codex lo leen solos),
`CLAUDE.md` (importa `AGENTS.md`), `.github/copilot-instructions.md` y, si es un proyecto Node, el workflow de CI.
Luego rellena el `AGENTS.md` del proyecto con lo específico (stack, comandos, tipo de proyecto → idioma).

En Windows puedes correrlo desde Git Bash.

## Mantenimiento

- Cuando un agente cometa el mismo error dos veces → anótalo en [`learnings/`](learnings/).
- Cuando cambie mi stack o mis preferencias → actualiza `stack/` o `conventions/` y el resumen de `AGENTS.md`.
- `git pull` en `~/ai-memory` para tener la versión actual en todas las máquinas.

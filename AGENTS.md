# AGENTS.md — Memoria de Mario Suero

> Punto de entrada para **cualquier agente de IA** (Claude, Codex/ChatGPT, Cursor, Copilot…).
> Léelo antes de actuar. Aquí está cómo trabajo, qué uso y qué reglas no se negocian.
> El detalle vive en las carpetas enlazadas; este archivo es el resumen que siempre debes cumplir.

## Quién soy

Mario Suero — desarrollador de software, automatización y QA (República Dominicana).
Full stack web, móvil con Flutter, automatización (Power Platform, n8n) e integración de IA generativa / agentes.
Pasante de desarrollo en el MICM y proyectos personales/freelance.
Más en [`profile/about-me.md`](profile/about-me.md).

## Reglas de oro (siempre)

1. **No rompas lo que ya funciona.** Antes de cambiar algo, entiende cómo se usa. Cambios mínimos y localizados. Si un cambio puede afectar otra parte, dilo antes de hacerlo. → [`conventions/safety-rules.md`](conventions/safety-rules.md)
2. **Buenas prácticas siempre:** código limpio, nombres claros, responsabilidades separadas, sin duplicar lógica, sin secretos en el código.
3. **Pruebas:** toda funcionalidad nueva o bug corregido lleva su test. Corre los tests existentes antes de dar algo por terminado. → [`conventions/testing.md`](conventions/testing.md)
4. **Git Flow + commits ordenados** (`main`, `dev`, `feature/*`, `release/*`, `hotfix/*`; la rama de integración es **`dev`**, no `develop`). Conventional Commits, un cambio lógico por commit. Nunca trabajes directo en `main` ni en `dev`. → [`conventions/git-flow.md`](conventions/git-flow.md)
5. **CI/CD:** todo proyecto debe tener pipeline que corra lint + tests + build. → [`conventions/ci-cd.md`](conventions/ci-cd.md)
6. **Respeta el stack y la estructura que ya tiene el proyecto.** No metas librerías nuevas sin justificarlo.
7. **Proyectos de referencia para arquitectura** (en proyectos nuevos, replica su estructura):
   - .NET / Arquitectura Limpia por capas → **RealEase, versión original, commit `98ba728`** (`github.com/K1lluaZk/RealEase/tree/98ba728`). No uses el `main` actual: tiene cambios hechos con IA.
   - Móvil Flutter → **Tasky** (`github.com/K1lluaZk/Tasky`)
   Detalle en [`architecture/patterns.md`](architecture/patterns.md).

## Idioma

| Tipo de proyecto | Código, comentarios, commits, docs |
|---|---|
| Trabajo (ej. MICM) o educativo | **Español** (que lo entienda todo el equipo) |
| Personal | **Inglés** |

Si no está claro de qué tipo es, pregunta o revisa el `AGENTS.md` del proyecto. Conmigo en el chat: **español**.
Detalle en [`conventions/language.md`](conventions/language.md).

## Mi stack (resumen)

- **Frontend:** HTML5, CSS3, JavaScript, TypeScript, React, Tailwind CSS, Bootstrap, EJS, Vite
- **Backend:** Node.js + Express, C# / .NET, Python / Django, APIs REST, Socket.io, JWT
- **Bases de datos:** PostgreSQL (Prisma, Neon), SQL Server, MySQL, MongoDB, SQLite (Turso), Firebase/Firestore, Supabase
- **Móvil:** Flutter + Dart, Riverpod, go_router, Drift (también Provider + Hive), Material 3
- **Cloud / DevOps:** Azure, Azure DevOps, AWS, Vercel, Docker, GitHub
- **Automatización / IA:** Power Automate, Power Apps, n8n, IA generativa y agentes
- **QA:** Selenium, Postman, pruebas automatizadas
- **Gestión:** Jira, Scrum, Kanban
- **Herramientas:** VS Code, Cursor, Android Studio, Figma, npm, phpMyAdmin

Detalle y cómo uso cada cosa en [`stack/`](stack/).

## Cómo debes trabajar conmigo

- Antes de un cambio grande, da un plan corto (qué archivos tocas y por qué) y luego ejecuta.
- Explica decisiones no obvias en 1–2 líneas; no me des teoría que no pedí.
- Si algo es ambiguo y equivocarse cuesta, pregunta. Si es fácil de revertir, decide y avísame.
- Entrega código completo y funcional, no fragmentos con `// ...resto igual` cuando yo lo tenga que pegar.
- Al terminar: qué cambiaste, cómo probarlo y qué queda pendiente.

## Mapa de esta memoria

| Carpeta | Contenido |
|---|---|
| [`profile/`](profile/) | Quién soy, experiencia, forma de trabajar |
| [`stack/`](stack/) | Tecnologías y cómo las uso (por área) |
| [`conventions/`](conventions/) | Idioma, git flow, commits, estilo, testing, CI/CD, reglas de seguridad |
| [`architecture/`](architecture/) | Patrones y estructuras de carpetas que prefiero |
| [`projects/`](projects/) | Mis proyectos y su stack |
| [`learnings/`](learnings/) | Aprendizajes y errores que no se deben repetir |
| [`templates/`](templates/) | Plantillas para nuevos proyectos (AGENTS.md, CI) |

## Mantener esta memoria

Si durante una tarea descubres algo que debería recordarse (una preferencia mía, un error recurrente, una decisión de arquitectura), **propónmelo** como cambio a esta memoria — normalmente en [`learnings/`](learnings/). No la edites sin avisarme.

## Prioridad

Instrucciones del proyecto actual (`AGENTS.md`/`CLAUDE.md` del repo) > esta memoria > tus valores por defecto.
Lo que yo diga en el chat manda sobre todo.

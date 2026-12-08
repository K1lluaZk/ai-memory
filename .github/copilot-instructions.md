# Instrucciones para GitHub Copilot

La fuente única de verdad es [`AGENTS.md`](../AGENTS.md). Resumen de lo que siempre aplica:

## Reglas
- **No romper lo que ya funciona.** Cambios mínimos y localizados; entiende el código antes de modificarlo.
- **Buenas prácticas:** código limpio, nombres descriptivos, separación de responsabilidades, sin secretos en el código.
- **Tests** para cada funcionalidad nueva o bug corregido.
- **Git Flow** + **Conventional Commits** (`feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `chore:`, `ci:`).
- **CI/CD** con lint + tests + build.
- Respeta el stack del proyecto; no agregues dependencias sin justificar.

## Idioma
- Proyectos de trabajo o educativos → español (código, comentarios, commits).
- Proyectos personales → inglés.

## Stack habitual
JavaScript/TypeScript, React, Tailwind, Node.js + Express, C#/.NET, Python/Django, PostgreSQL (Prisma), SQL Server, MySQL, MongoDB, SQLite, Firebase, Supabase, Flutter/Dart, Docker, Azure, Vercel.

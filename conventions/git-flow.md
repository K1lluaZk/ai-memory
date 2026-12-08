# Git Flow y commits

## Ramas

| Rama | Propósito | Sale de | Se fusiona en |
|---|---|---|---|
| `main` | Producción. Siempre estable y desplegable. Cada merge lleva tag de versión. | — | — |
| `dev` | Integración de la próxima versión | `main` | — |
| `feature/<nombre>` | Nueva funcionalidad | `dev` | `dev` |
| `release/<x.y.z>` | Preparar versión (fixes menores, versión, changelog) | `dev` | `main` **y** `dev` |
| `hotfix/<nombre>` | Arreglo urgente en producción | `main` | `main` **y** `dev` |

- La rama de integración se llama **`dev`** (no `develop`). Las PR de `dev` → `main` se fusionan con merge commit (como en RealEase).
- Nombres en kebab-case: `feature/carrito-compras`, `hotfix/login-token-expirado`.
- Si hay ticket de Jira/Azure DevOps: `feature/PROJ-123-carrito-compras`.
- **Nunca** commits directos en `main` ni `dev`: siempre vía Pull Request con CI en verde.
- Versionado **SemVer** (`vMAJOR.MINOR.PATCH`) con tag en `main`.

## Commits — Conventional Commits

```
<tipo>(<alcance opcional>): <descripción en imperativo, minúscula, sin punto>

<cuerpo opcional: el porqué del cambio>

<footer opcional: BREAKING CHANGE: ..., Refs: PROJ-123>
```

| Tipo | Cuándo |
|---|---|
| `feat` | Nueva funcionalidad |
| `fix` | Corrección de bug |
| `refactor` | Cambio interno sin alterar comportamiento |
| `test` | Añadir o corregir tests |
| `docs` | Documentación |
| `style` | Formato, sin cambio de lógica |
| `perf` | Rendimiento |
| `build` | Dependencias, build |
| `ci` | Pipelines |
| `chore` | Mantenimiento |

## Reglas
- **Un cambio lógico por commit.** No mezclar feature + refactor + formato.
- Commits pequeños y que compilen/pasen tests por sí solos.
- Descripción en el idioma del proyecto (ver [`language.md`](language.md)); el tipo siempre en inglés.
- Nada de mensajes como `fix`, `cambios`, `wip`, `update` sueltos.
- Revisar `git diff --staged` antes de commitear: sin secretos, sin `console.log` de depuración, sin archivos generados.

## Pull Requests
- Título = formato de commit.
- Descripción: qué, por qué, cómo probar, capturas si hay UI.
- CI en verde antes de fusionar. Preferir *squash* en features si hubo commits desordenados.

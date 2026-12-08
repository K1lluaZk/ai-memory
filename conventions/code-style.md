# Estilo de código y buenas prácticas

## Generales
- **Código limpio:** funciones cortas con una sola responsabilidad, nombres que expliquen la intención, sin números/strings mágicos (constantes).
- **SOLID, DRY, KISS.** Pero sin sobre-ingeniería: la solución más simple que sea correcta y mantenible.
- Separación de responsabilidades (ver [`../architecture/patterns.md`](../architecture/patterns.md)).
- Manejo de errores explícito: nunca tragar excepciones en silencio; mensajes útiles; errores centralizados en el backend.
- Validación de entrada en el borde (controladores, formularios).
- Comentarios para el **porqué**, no para el qué. Sin código comentado muerto.
- Sin `console.log` / `print` de depuración en lo que se commitea.
- Formateo automático (Prettier / `dotnet format` / `dart format` / Black) y linter del proyecto.

## Nombres
| Contexto | Convención |
|---|---|
| JS/TS variables y funciones | `camelCase` |
| JS/TS clases, componentes React, tipos | `PascalCase` |
| Constantes | `UPPER_SNAKE_CASE` |
| Archivos de componentes React | `PascalCase.tsx` |
| Otros archivos JS/TS | `kebab-case.ts` o `camelCase.js` (lo que use el proyecto) |
| C# | `PascalCase` para tipos/métodos/propiedades, `_camelCase` para campos privados |
| Python | `snake_case`, clases `PascalCase` |
| Dart | `lowerCamelCase`, clases `UpperCamelCase`, archivos `snake_case.dart` |
| Tablas/columnas SQL | `snake_case` |

## JS / TS
- `const` por defecto, `let` si se reasigna, nunca `var`.
- `async/await` en lugar de cadenas de `.then`.
- ES Modules cuando el proyecto lo permita.
- TypeScript `strict`, sin `any` injustificado.

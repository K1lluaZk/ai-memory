# Reglas de seguridad — "no romper lo que ya funciona"

Esta es la regla más importante. Si hay conflicto con hacer algo rápido, gana esta.

## Antes de cambiar
1. **Lee el código relacionado** (quién llama a la función, qué importa el archivo) antes de modificarlo.
2. **Corre los tests existentes** para saber el punto de partida. Si ya fallan, avísame antes de seguir.
3. Si el cambio toca algo compartido (utilidades, modelos, esquemas de BD, contratos de API, config), **dímelo antes** y explica el impacto.

## Al cambiar
- **Cambios mínimos y enfocados** en lo que pedí. No refactorices, renombres ni reformatees código que no tiene que ver con la tarea.
- **No cambies firmas públicas** (endpoints, props, funciones exportadas, columnas) sin mantener compatibilidad o avisar.
- **No borres código "que parece no usarse"** sin comprobarlo y preguntarme.
- **No actualices dependencias** (major) ni cambies versiones de herramientas como efecto secundario.
- **No agregues librerías** si se puede resolver bien con lo que ya hay; si hace falta, justifícalo.
- Mantén el estilo y la estructura del proyecto aunque tú lo harías distinto.

## Después de cambiar
- Corre tests, lint y build. Todo en verde antes de decir "listo".
- Añade test que cubra el cambio (y uno de regresión si era un bug).
- Resume: qué cambió, cómo probarlo, riesgos.

## Nunca sin mi confirmación explícita
- Operaciones destructivas en BD (`DROP`, `TRUNCATE`, `DELETE` masivo, `migrate reset`).
- `git push --force`, reescribir historia de ramas compartidas, borrar ramas remotas.
- Push o merge directo a `main` / `develop`.
- Desplegar a producción.
- Borrar archivos o carpetas fuera de lo que pedí.

## Seguridad y datos
- Nada de secretos en el código ni en commits (`.env` en `.gitignore`, `.env.example` sin valores reales).
- Validar y sanear toda entrada del usuario; consultas parametrizadas.
- Respetar la protección de datos personales: mínimo necesario, no loguear datos sensibles, no usar datos reales en pruebas.

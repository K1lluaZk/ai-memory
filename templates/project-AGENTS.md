# AGENTS.md — <Nombre del proyecto>

> Instrucciones para agentes de IA en este repo. Complementa la memoria global de Mario
> (https://github.com/K1lluaZk/ai-memory). Si hay conflicto, **este archivo manda**.

## Proyecto
- **Tipo:** <trabajo | educativo | personal>  → idioma: <español | inglés>
- **Descripción:** <qué hace, para quién>
- **Estado:** <en desarrollo | live>

## Stack
- <ej. React + TypeScript + Vite + Tailwind>
- <ej. Node.js + Express + Prisma + PostgreSQL (Neon)>

## Comandos
```bash
<npm install>        # instalar
<npm run dev>        # desarrollo
<npm test>           # tests
<npm run lint>       # lint
<npm run build>      # build
```

## Estructura
<carpetas clave y qué hay en cada una>

## Reglas que siempre aplican
- **No romper lo que ya funciona:** cambios mínimos, entender antes de tocar, avisar de impactos.
- Buenas prácticas; respetar el stack y la estructura de este repo.
- Tests para todo lo nuevo o corregido; correr la suite antes de terminar.
- Git Flow (`main`, `develop`, `feature/*`, `release/*`, `hotfix/*`) + Conventional Commits.
- CI en verde antes de fusionar.
- Sin secretos en el código (`.env` fuera del repo, `.env.example` sí).

## Particularidades de este proyecto
- <decisiones de arquitectura, cosas frágiles que no tocar, deuda técnica conocida>

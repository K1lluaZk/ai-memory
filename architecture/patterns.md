# Arquitectura y estructura de proyectos

Principio: separación de responsabilidades, escalabilidad y mantenibilidad. Respeta la estructura que ya tenga el proyecto.

## Node + Express (MVC / capas) — ej. NodeStock, HunterChat
```
src/
├── config/          # env, conexión BD
├── routes/          # definición de rutas
├── controllers/     # req/res, validación de entrada
├── services/        # lógica de negocio
├── models/          # modelos / repositorios / acceso a datos
├── middlewares/     # auth (JWT), errores, validación
├── views/           # EJS (si es SSR)
├── utils/
└── app.js           # app Express (exportada para tests)
server.js            # arranque (listen)
tests/
```
Controladores delgados; la lógica va en services.

## .NET — Arquitectura Limpia (ej. HumanizadorIA)
```
src/
├── Proyecto.Domain/          # entidades, reglas de negocio puras, sin dependencias
├── Proyecto.Application/     # casos de uso, DTOs, interfaces
├── Proyecto.Infrastructure/  # EF Core, APIs externas, implementaciones
└── Proyecto.API/             # controladores, DI, configuración
tests/
```
Las dependencias apuntan hacia el dominio.

## React + Vite + TS (ej. Huru)
```
src/
├── components/     # UI reutilizable
├── features/       # por funcionalidad: componentes, hooks, servicios propios
├── pages/          # vistas / rutas
├── hooks/
├── services/       # llamadas a API
├── types/
└── lib/ utils/
```

## Full stack monorepo (front + back)
```
client/   # React/Vite
server/   # Express/Prisma
```
o `apps/web` + `apps/api` si crece.

## Flutter (ej. Fluxo)
```
lib/
├── core/           # tema, constantes, servicios compartidos
├── features/<x>/   # models, providers, screens, widgets
└── main.dart
```

## Decisiones
- REST por defecto; WebSockets (Socket.io) solo para tiempo real.
- ORM (Prisma / EF Core) antes que SQL crudo, salvo consultas que lo requieran.
- Registrar decisiones importantes de un proyecto en su propio `docs/decisions/` (ADR corto: contexto, decisión, consecuencias).

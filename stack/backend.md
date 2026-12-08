# Backend

| Tecnología | Uso |
|---|---|
| Node.js + Express | Mi backend más habitual (HunterChat, NodeStock, Huru) |
| C# / ASP.NET Core + EF Core | APIs y apps con **Arquitectura Limpia por capas**. Referencia: **RealEase original** (commit `98ba728`). También HumanizadorIA |
| Python / Django | Backend y scripts |
| APIs REST | Estilo por defecto de mis APIs |
| Socket.io | Tiempo real (chat) |
| JWT | Autenticación (NodeStock) |
| Prisma ORM | Acceso a PostgreSQL en Node/TS (Huru) |
| InsForge | Backend-as-a-service (FateChat) |

## Cómo lo uso
- **Express:** estructura por capas → `routes` → `controllers` → `services` → `models/repositories`. Middlewares para auth, validación y manejo de errores centralizado.
- **.NET:** Arquitectura Limpia por capas como en la versión original de [RealEase](https://github.com/K1lluaZk/RealEase/tree/98ba728), commit `98ba728`; no uses el `main` actual, que tiene cambios hechos con IA. Capas: Domain (BaseEntity + IRepository<T>), Infrastructure (BaseRepository<T>, UnitOfWork, repositorios por entidad con excepciones propias), Persistence (DbContext + migraciones), Application (DTOs + Services con transacciones), API (controllers con validación y mensajes en español) y Web MVC (consume la API con jQuery). Detalle en [`../architecture/patterns.md`](../architecture/patterns.md#net--arquitectura-limpia-por-capas).
- **REST:** recursos en plural, verbos HTTP correctos, códigos de estado correctos, respuestas JSON consistentes, validación de entrada en el borde.
- **Auth:** JWT con expiración, contraseñas con hash (bcrypt/argon2), nunca loguear tokens ni contraseñas.
- **Config:** variables de entorno (`.env` + `.env.example` versionado, `.env` en `.gitignore`).
- Documentar/probar endpoints con **Postman** (colección en el repo cuando aplique).
- Ver patrones en [`../architecture/patterns.md`](../architecture/patterns.md).

# Backend

| Tecnología | Uso |
|---|---|
| Node.js + Express | Mi backend más habitual (HunterChat, NodeStock, Huru) |
| C# / .NET | APIs y apps con **Arquitectura Limpia** (HumanizadorIA) |
| Python / Django | Backend y scripts |
| APIs REST | Estilo por defecto de mis APIs |
| Socket.io | Tiempo real (chat) |
| JWT | Autenticación (NodeStock) |
| Prisma ORM | Acceso a PostgreSQL en Node/TS (Huru) |
| InsForge | Backend-as-a-service (FateChat) |

## Cómo lo uso
- **Express:** estructura por capas → `routes` → `controllers` → `services` → `models/repositories`. Middlewares para auth, validación y manejo de errores centralizado.
- **.NET:** Arquitectura Limpia (Domain, Application, Infrastructure, API). Inyección de dependencias nativa.
- **REST:** recursos en plural, verbos HTTP correctos, códigos de estado correctos, respuestas JSON consistentes, validación de entrada en el borde.
- **Auth:** JWT con expiración, contraseñas con hash (bcrypt/argon2), nunca loguear tokens ni contraseñas.
- **Config:** variables de entorno (`.env` + `.env.example` versionado, `.env` en `.gitignore`).
- Documentar/probar endpoints con **Postman** (colección en el repo cuando aplique).
- Ver patrones en [`../architecture/patterns.md`](../architecture/patterns.md).

# Bases de datos

| Motor | Dónde lo uso |
|---|---|
| PostgreSQL (+ Prisma, Neon) | E-commerce Huru |
| SQL Server | Entorno de trabajo / .NET |
| MySQL (+ phpMyAdmin) | Proyectos web clásicos |
| MongoDB | Documentos / esquemas flexibles |
| SQLite (+ Turso) | Apps ligeras, HunterChat |
| Firebase / Firestore | NodeStock, TicTacToe |
| Supabase | Postgres gestionado + auth |
| Hive | Almacenamiento local offline en Flutter (Fluxo) |

## Reglas
- **Cambios de esquema siempre con migraciones** (Prisma Migrate, EF Core Migrations, migraciones de Django). Nunca alterar una BD a mano sin dejar migración.
- **Nunca** ejecutar `DROP`, `TRUNCATE`, `DELETE` sin `WHERE`, ni `prisma migrate reset` contra datos reales sin mi confirmación explícita.
- Consultas parametrizadas / ORM — nunca concatenar SQL con entrada del usuario.
- Índices en columnas de búsqueda y claves foráneas.
- Datos de prueba con seeds, no con datos reales.
- Credenciales de BD solo en variables de entorno.

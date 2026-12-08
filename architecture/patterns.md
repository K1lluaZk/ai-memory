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

## .NET — Arquitectura Limpia por capas

**Proyecto de referencia: [RealEase](https://github.com/K1lluaZk/RealEase)** (ASP.NET Core + EF Core). Cuando trabajes en un proyecto .NET nuevo o con arquitectura limpia, **replica esta estructura y estos patrones**; si tienes acceso al repo, míralo antes de proponer otra cosa.

```
Proyecto.sln
├── Proyecto.Domain/            # Núcleo, sin dependencias de otras capas
│   ├── Core/BaseEntity.cs      # Entidad base
│   ├── Entities/               # Property, User, Contract, Payment, Visit…
│   ├── Models/                 # Enums y modelos de dominio (ej. UserRoles)
│   └── Repository/IRepository.cs
├── Proyecto.Application/       # Lógica de negocio
│   ├── Dtos/<Entidad>/         # Un DTO por entidad (PropertyDto, ContractDto…)
│   └── Services/               # <Entidad>Service: orquesta repositorio + UnitOfWork, mapea entidad ↔ DTO
├── Proyecto.Infrastructure/    # Acceso a datos (en RealEase la carpeta se llama "Infraestructure")
│   ├── Core/BaseRepository.cs  # Repositorio genérico BaseRepository<T, TId>: GetAll, GetById, Find, Add, Update, Remove
│   ├── Core/UnitOfWork.cs      # SaveChanges + Begin/Commit/Rollback de transacciones
│   ├── Interfaces/             # I<Entidad>Repository : IBaseRepository<T>
│   ├── Repositories/           # <Entidad>Repository : BaseRepository<T, TId> (+ consultas específicas, filtros)
│   ├── Exceptions/             # <Entidad>Exception por entidad
│   └── Models/
├── Proyecto.Persistence/       # EF Core
│   ├── Context/<Proyecto>DbContext.cs
│   └── Migrations/             # Siempre migraciones (dotnet ef)
├── Proyecto.API/               # API REST
│   ├── Controllers/            # <Entidades>Controller, delgados: llaman al Service y devuelven DTOs
│   ├── Authentication/         # Handlers de auth (ej. Bearer validado contra Supabase)
│   ├── Program.cs              # DI y configuración
│   └── Proyecto.API.http       # Peticiones de prueba
├── Proyecto.Web/               # Front MVC (Razor) que consume la API
│   ├── Controllers/ Views/ ViewsModels/
│   ├── Services/<Proyecto>ApiClient.cs   # Cliente HTTP hacia la API (el Web no toca la BD)
│   └── Security/               # Reenvío del token de usuario a la API
├── sql/                        # Scripts SQL de apoyo (migraciones aditivas)
└── Dockerfile
```

Patrones a seguir:
- **Flujo:** Controller (API) → Service (Application) → Repository + UnitOfWork (Infrastructure) → DbContext (Persistence).
- **Escrituras dentro de transacción:** `BeginTransactionAsync` → operación → `CompleteAsync` → `CommitTransactionAsync`; `RollbackTransactionAsync` si falla.
- **DTOs** en las fronteras: la API nunca expone entidades; el mapeo entidad ↔ DTO vive en el Service (`ToDto`).
- **Async** en todo el acceso a datos (`…Async`).
- **El Web consume la API** mediante un ApiClient; solo la API habla con la base de datos.
- **Config y secretos por variables de entorno** (`ConnectionStrings__DefaultConnection`, `Api__BaseUrl`); nunca credenciales en `appsettings.json`.
- **Roles y autorización** comprobados en la API antes de cada operación.

Mejoras a aplicar en proyectos **nuevos** (sin tocar RealEase si no lo pido):
- Que los Services dependan de **interfaces** (`IPropertyRepository`, `IUnitOfWork`) y no de clases concretas, para poder testearlos con mocks.
- No tragar la excepción en el `catch` (devolver `false`/`0` sin más): registrar el error o lanzar la excepción de dominio correspondiente.
- Proyecto de tests (xUnit) por capa: `Proyecto.Application.Tests`, etc.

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

## Flutter — Clean Architecture por feature

**Proyecto de referencia: [Tasky](https://github.com/K1lluaZk/Tasky)**. Para apps móviles nuevas, **replica esta estructura y estos patrones**; si tienes acceso al repo, míralo antes de proponer otra cosa.

Stack de Tasky: Riverpod (`flutter_riverpod`), go_router, Drift (SQLite local) + build_runner, uuid, intl, `flutter_lints`.

```
lib/
├── main.dart
├── app/
│   ├── app.dart                  # MaterialApp.router
│   ├── router.dart               # go_router
│   └── theme/                    # app_colors.dart, app_theme.dart
├── core/
│   ├── database/                 # app_database.dart (Drift) + .g.dart, database_provider.dart, tables/
│   ├── di/providers.dart         # TODA la inyección de dependencias con providers de Riverpod
│   ├── errors/failures.dart      # Failure base + DatabaseFailure, ValidationFailure, NotFoundFailure, ConflictFailure, UnexpectedFailure
│   └── utils/
└── features/<feature>/           # tasks, categories, events, calendar…
    ├── data/
    │   ├── datasources/          # <feature>_local_datasource.dart (habla con Drift)
    │   ├── models/               # <feature>_mapper.dart (fila de BD ↔ entidad)
    │   └── repositories/         # <feature>_repository_impl.dart
    ├── domain/
    │   ├── entities/             # Entidades puras (task.dart, task_status.dart, task_priority.dart)
    │   ├── repositories/         # Contrato abstracto <feature>_repository.dart
    │   └── usecases/             # Un caso de uso por archivo: create_, get_, get_by_id_, update_, delete_
    └── presentation/
        ├── controllers/          # <feature>_controller.dart (StateNotifier<AsyncValue<…>>)
        ├── pages/
        └── widgets/
test/                             # Espejo de lib/: core/, features/<feature>/{data,domain,presentation}, support/ (mocks)
```

Patrones a seguir:
- **Dependencias hacia dentro:** presentation → domain ← data. `domain` no importa Flutter, Drift ni nada de `data`.
- **Casos de uso** como clases con un método `call`, que reciben el repositorio por constructor y **validan las reglas** (ej. título vacío → `ValidationFailure`).
- **Errores tipados** con las clases de `core/errors/failures.dart`, mensajes al usuario en español.
- **DI con Riverpod** en `core/di/providers.dart`, en cadena: datasource → repository → usecases → controller (`StateNotifierProvider`).
- **Estado de UI** con `AsyncValue` (loading / data / error).
- **Navegación** con go_router en `app/router.dart`.
- **Tests por capa:** entidades, casos de uso, repositorios y controllers, con mocks en `test/support/`.
- **CI** (`.github/workflows/ci.yml`): `flutter pub get --enforce-lockfile`, `flutter analyze --fatal-infos`, `flutter test`, `flutter build apk --debug`, detección de código duplicado (jscpd) y escaneo de dependencias (OSV-Scanner).

Fluxo usa una variante más simple (Provider + Hive). En Fluxo respeta lo que ya tiene; en apps nuevas usa el modelo de Tasky.

## Decisiones
- REST por defecto; WebSockets (Socket.io) solo para tiempo real.
- ORM (Prisma / EF Core) antes que SQL crudo, salvo consultas que lo requieran.
- Registrar decisiones importantes de un proyecto en su propio `docs/decisions/` (ADR corto: contexto, decisión, consecuencias).

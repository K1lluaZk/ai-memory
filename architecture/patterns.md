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

**Proyecto de referencia: RealEase en su versión original**, el código escrito por mí entre febrero y abril de 2025:
commit [`98ba728`](https://github.com/K1lluaZk/RealEase/tree/98ba7283591aa7070a304b63f58886135804cdab) (20 abr 2025), carpeta `Src/RealEase/`.

> ⚠️ **No uses como referencia el estado actual de `main` en RealEase.** Los cambios desde noviembre de 2026 (reestructuración, Supabase, marketplace, .NET 10) se hicieron con IA y no reflejan mi estilo.
> Para ver el código original: `git checkout 98ba728` o https://github.com/K1lluaZk/RealEase/tree/98ba728

Stack de esa versión: ASP.NET Core Web API + ASP.NET Core MVC, EF Core con SQL Server, Swagger, jQuery.

```
src/RealEase/
├── RealEase.sln
├── RealEase.Domain/                 # Núcleo
│   ├── Core/BaseEntity.cs           # abstract class BaseEntity { int Id }
│   ├── Entities/                    # Contract, Payment, Propertie, User, Visit
│   └── Repository/IRepository.cs    # IRepository<T>: GetAllAsync, GetByIdAsync(int), FindAsync(predicate), AddAsync, Update, Remove
├── RealEase.Infraestructure/        # Proyecto RealEase.Infrastructure.csproj, namespace RealEase.Infrastructure
│   ├── Core/BaseRepository.cs       # BaseRepository<T> : IRepository<T> (usa _context y _dbSet)
│   ├── Core/UnitOfWork.cs           # CompleteAsync (SaveChanges) + Begin/Commit/RollbackTransactionAsync
│   ├── Interfaces/                  # I<Entidad>Repository: GetAllAsync, GetByIdAsync, CreateAsync, UpdateAsync, DeleteAsync
│   ├── Repositories/                # <Entidad>Repository : BaseRepository<Entidad>, I<Entidad>Repository
│   │                                #   + GetFiltered<Entidades>Async(...) con IQueryable y filtros opcionales
│   ├── Exceptions/                  # <Entidad>Exception (ej. "Contrato no encontrado.")
│   └── Models/                      # <Entidad>Model
├── RealEase.Persistence/
│   ├── Context/RealEaseDbContext.cs
│   └── Migrations/                  # EF Core
├── RealEase.Application/
│   ├── Dtos/<Entidad>/<Entidad>Dto.cs
│   └── Services/<Entidad>Service.cs # UnitOfWork + repositorio; mapeo manual entidad ↔ DTO
├── RealEase.API/
│   ├── Controllers/<Entidad>Controller.cs
│   ├── Program.cs                   # DbContext (SQL Server), Swagger, CORS para el Web, AddScoped de UnitOfWork, repos y services
│   └── RealEase.API.http
└── RealEase.Web/                    # MVC: Controllers, Views/<Entidades>/{Index,Create,Edit,Details,Delete}, ViewsModels
                                     # Las vistas consumen la API con jQuery ($.ajax)
```

### Cómo está escrito (replicar este estilo)

**Flujo:** Vista (jQuery) → API Controller → Service → Repository + UnitOfWork → DbContext.

**Repositorio por entidad.** Hereda de `BaseRepository<T>` e implementa su interfaz. El "no encontrado" se resuelve con una excepción propia:
```csharp
public async Task<Contract> GetByIdAsync(int id)
{
    return await _dbSet.FirstOrDefaultAsync(c => c.Id == id)
        ?? throw new ContractException("Contrato no encontrado.");
}
```
Los filtros usan `AsQueryable()` y aplican cada `Where` solo si el parámetro opcional tiene valor.

**Service.** Recibe `UnitOfWork` y el repositorio por constructor. Las lecturas mapean a DTO y las escrituras van en transacción:
```csharp
try
{
    await _unitOfWork.BeginTransactionAsync();
    // crear / actualizar / borrar con el repositorio
    await _unitOfWork.CompleteAsync();
    await _unitOfWork.CommitTransactionAsync();
    return contract.Id;      // o true
}
catch
{
    await _unitOfWork.RollbackTransactionAsync();
    return 0;                // o false
}
```

**API Controller.** Usa `[ApiController]` y `[Route("[controller]")]`, y las rutas de las acciones son explícitas y descriptivas:
`GetContracts`, `GetContract/{id}`, `AddContract`, `UpdateContract/{id}`, `DeleteContract/{id}`, `filter` (con `[FromQuery]`).
- Valida antes de llamar al service: `id <= 0` devuelve `BadRequest`, `!ModelState.IsValid` devuelve `BadRequest(ModelState)` y si el id de la ruta no coincide con el del body también devuelve `BadRequest`.
- Comprueba que el recurso exista: si no, devuelve `NotFound("Contrato no encontrado.")`.
- Si el service falla, devuelve `StatusCode(500, "No se pudo …")`. Si todo va bien, devuelve `Ok(new { Id, message = "… exitosamente." })`.
- Los mensajes al usuario van en **español**.

**Program.cs.** Registra con `AddScoped` el `UnitOfWork`, cada repositorio y cada service. Configura una política CORS para el origen del Web y Swagger en Development.

### Mejoras a aplicar en proyectos nuevos (sin cambiar el estilo)
- Registrar y depender de **interfaces** (`IContractRepository`, `IUnitOfWork`), no de clases concretas. El código original ya tiene las interfaces, solo falta usarlas en la DI. Esto permite testear los Services con mocks.
- En el `catch`, **registrar el error** (`ILogger`) en lugar de devolver solo `0`/`false`.
- Poner la URL de la API y los orígenes de CORS en configuración (`appsettings` o variables de entorno), no escritos a mano en las vistas.
- Connection string en variables de entorno o user-secrets, nunca credenciales en `appsettings.json`.
- Proyecto de tests xUnit para Application e Infrastructure.
- Nombres en inglés correcto en proyectos personales (`Property`, no `Propertie`).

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

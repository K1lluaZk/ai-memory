# Móvil

**Referencia para apps nuevas: [Tasky](https://github.com/K1lluaZk/Tasky)** → estructura completa en [`../architecture/patterns.md`](../architecture/patterns.md#flutter--clean-architecture-por-feature).

| Tecnología | Uso |
|---|---|
| Flutter + Dart | Framework móvil principal |
| Riverpod (`flutter_riverpod`) | Estado + inyección de dependencias (**por defecto**, como en Tasky) |
| go_router | Navegación |
| Drift + SQLite | Base de datos local tipada (Tasky), con `build_runner` |
| Provider + Hive | Variante simple usada en Fluxo (respetar en ese proyecto) |
| Material 3 | Sistema de diseño |
| Android Studio | IDE / emulador |

## Cómo lo uso
- **Clean Architecture por feature:** `features/<x>/{data,domain,presentation}` + `core/` (database, di, errors) + `app/` (router, theme).
- Apps **offline-first** cuando tiene sentido.
- Lógica fuera de los widgets: en casos de uso (domain) y controllers (presentation).
- Errores con las clases `Failure` de `core/errors/`.
- Widgets pequeños y `const` donde se pueda; tema centralizado en `app/theme/`.
- Tras cambiar tablas de Drift: `dart run build_runner build --delete-conflicting-outputs`.
- Calidad: `flutter analyze --fatal-infos` sin avisos y `flutter test` en verde antes de terminar.

# Móvil

| Tecnología | Uso |
|---|---|
| Flutter + Dart | Framework móvil principal (Fluxo) |
| Provider | Gestión de estado |
| Hive | Persistencia local, apps offline-first |
| Material 3 | Sistema de diseño |
| Android Studio | IDE / emulador |

## Cómo lo uso
- Apps **offline-first** cuando tiene sentido (Fluxo funciona 100 % sin conexión).
- Estructura por funcionalidad: `lib/features/<feature>/{models,providers,screens,widgets}` + `lib/core/` para tema, utilidades y servicios compartidos.
- Lógica fuera de los widgets: va en providers/servicios.
- Widgets pequeños y `const` donde se pueda.
- Material 3 (`useMaterial3: true`), tema centralizado.
- Tests: `flutter test` (unitarios para lógica/providers, widget tests para pantallas clave). `flutter analyze` sin warnings.

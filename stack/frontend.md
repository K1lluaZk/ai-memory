# Frontend

| Tecnología | Uso |
|---|---|
| HTML5 / CSS3 / JavaScript | Base; proyectos ligeros sin framework (ej. TicTacToe, HunterChat) |
| TypeScript | Preferido en proyectos medianos/grandes (Huru, FateChat) |
| React | SPA / e-commerce (Huru) |
| Tailwind CSS | **Estilos por defecto** en casi todos mis proyectos |
| Bootstrap | Proyectos donde ya está o se pide |
| EJS | Vistas renderizadas en servidor con Express (patrón MVC, ej. NodeStock) |
| Vite | Bundler / dev server por defecto para frontend moderno |

## Cómo lo uso
- **Tailwind primero.** No mezclar con CSS a mano salvo casos puntuales; no meter otra librería de UI sin preguntar.
- Diseño **responsive y accesible**: HTML semántico, `alt` en imágenes, labels en formularios, contraste suficiente, navegación con teclado.
- En React: componentes funcionales + hooks, componentes pequeños y reutilizables, lógica de datos separada de la UI (hooks/servicios).
- TypeScript con tipos explícitos en props, respuestas de API y modelos; evitar `any`.
- Variables de entorno de Vite con prefijo `VITE_`; nunca secretos en el frontend.
- Diseños de referencia en **Figma**.

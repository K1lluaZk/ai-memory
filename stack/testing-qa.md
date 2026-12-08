# Testing y QA

| Herramienta | Uso |
|---|---|
| Selenium | Pruebas E2E de interfaz web |
| Postman | Pruebas y colecciones de API |
| Pruebas automatizadas | Parte de mi flujo normal de desarrollo |

## Herramientas por defecto según stack
Si el proyecto ya tiene framework de tests, usa ese. Si no tiene:

| Stack | Unit / integración | E2E |
|---|---|---|
| Node / Express | Jest o Vitest + Supertest | Selenium o Playwright |
| React / Vite | Vitest + Testing Library | Selenium o Playwright |
| .NET | xUnit | Selenium |
| Python / Django | pytest / `manage.py test` | Selenium |
| Flutter | `flutter test` | `integration_test` |

Reglas de testing en [`../conventions/testing.md`](../conventions/testing.md).

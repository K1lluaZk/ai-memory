# Testing

Me gusta hacer pruebas. Un cambio sin test no está terminado.

## Reglas
- **Nueva funcionalidad → tests** del caso feliz + casos borde + errores esperados.
- **Bug corregido → test de regresión** que falle antes del fix y pase después.
- **Correr toda la suite** antes de dar la tarea por terminada, no solo el test nuevo.
- No borres ni debilites tests existentes para que "pasen". Si un test está mal, explícalo y pregúntame.
- Tests independientes entre sí, deterministas (sin depender de la hora, red real ni orden de ejecución).
- Mockear servicios externos (APIs, correo, pagos); BD de prueba o en memoria, nunca la real.
- Nombres de test descriptivos: `debe rechazar login con contraseña incorrecta` / `should reject login with wrong password` (según idioma del proyecto).
- Patrón **Arrange – Act – Assert**.

## Pirámide
1. **Unitarios** (la mayoría): lógica de negocio, servicios, utilidades.
2. **Integración**: endpoints de API con Supertest/cliente de prueba, repositorios contra BD de prueba.
3. **E2E** (pocos, flujos críticos): Selenium/Playwright — login, compra, CRUD principal.
4. **API manual/exploratoria**: colecciones de Postman.

## Cobertura
Apuntar a ≥ 80 % en lógica de negocio. La cobertura no sustituye a buenos casos de prueba.

Herramientas por stack en [`../stack/testing-qa.md`](../stack/testing-qa.md).

# Automatización e IA

| Tecnología | Uso |
|---|---|
| Power Automate | Flujos de automatización (entorno de trabajo, MICM) |
| Power Apps | Apps low-code |
| n8n | Workflows, integración de APIs vía HTTP, mover datos entre apps |
| IA generativa / agentes | Integración de LLMs en apps (HumanizadorIA) y agentes inteligentes |

## Cómo lo uso
- Antes de automatizar: analizar el proceso manual y medir qué se ahorra.
- Flujos con **manejo de errores** (ramas de fallo, reintentos, notificación) y nombres claros en cada paso/nodo.
- Credenciales en conexiones/credenciales del sistema, nunca escritas en el flujo.
- En flujos que tocan datos personales, respetar la normativa de protección de datos.
- Integración con LLMs: claves de API en el backend (nunca en el cliente), timeouts, manejo de errores y límites de costo.

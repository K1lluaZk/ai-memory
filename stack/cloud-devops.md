# Cloud, DevOps y herramientas

| Tecnología | Uso |
|---|---|
| GitHub + GitHub Actions | Repos y CI/CD de proyectos personales |
| Azure DevOps | Repos, boards y pipelines (entorno de trabajo) |
| Azure / AWS | Cloud |
| Vercel | Deploy de frontends y apps Node |
| Neon / Turso / Supabase / Firebase | BD y backend gestionados |
| Docker | Contenedores para desarrollo y despliegue (HunterChat, HumanizadorIA) |
| Jira | Gestión de tareas |
| VS Code / Cursor / Android Studio | Editores |
| npm | Gestor de paquetes por defecto en Node |

## Reglas
- `Dockerfile` multi-stage, imagen final mínima, sin secretos dentro de la imagen; `.dockerignore` siempre.
- `docker-compose.yml` para levantar app + BD en local cuando hay varios servicios.
- Respetar el gestor de paquetes del proyecto (si hay `package-lock.json` → npm). Commitear el lockfile.
- Secretos en GitHub Secrets / variables de Azure DevOps / variables de Vercel — nunca en el repo.
- Ver [`../conventions/ci-cd.md`](../conventions/ci-cd.md).

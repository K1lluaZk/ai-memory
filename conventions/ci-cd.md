# CI/CD

Todo proyecto tiene pipeline. Plataforma: **GitHub Actions** (personal) o **Azure DevOps Pipelines** (trabajo).

## CI — en cada push y Pull Request a `develop` y `main`
1. Instalar dependencias con lockfile (`npm ci`, `dotnet restore`, `pip install -r`, `flutter pub get`).
2. **Lint / análisis** (`eslint`, `dotnet format --verify-no-changes`, `ruff`/`flake8`, `flutter analyze`).
3. **Tests** con cobertura.
4. **Build** (`npm run build`, `dotnet build`, `flutter build`).
5. Si aplica: build de imagen Docker.

Un PR no se fusiona con CI en rojo.

## CD
| Rama | Destino |
|---|---|
| `develop` | Staging / preview (ej. preview de Vercel) |
| `main` (tag `vX.Y.Z`) | Producción |

- Producción solo desde `main`, nunca desde una feature.
- Migraciones de BD como paso explícito del deploy.
- Secretos en GitHub Secrets / Azure DevOps Library / variables de Vercel.

## Plantilla
Workflow base de GitHub Actions para Node en [`../templates/ci-node.yml`](../templates/ci-node.yml).

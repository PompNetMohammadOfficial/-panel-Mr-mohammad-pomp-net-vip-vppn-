# POMP NET MOHAMMAD — GitHub Actions → Railway

The workflow `.github/workflows/deploy-railway.yml` builds the Docker image on every push to `main`, then deploys that exact commit to the pre-created Railway production service.

## Required GitHub Actions secrets

Open **Settings → Secrets and variables → Actions → New repository secret** and add:

| Secret name | Value |
|---|---|
| `RAILWAY_TOKEN` | Project-scoped Railway token for the target project |
| `RAILWAY_PROJECT_ID` | Railway project ID |
| `RAILWAY_ENVIRONMENT_ID` | Production environment ID |
| `RAILWAY_SERVICE_ID` | ID of the panel service (not a database service) |

Do not put tokens or passwords in this file, workflow YAML, commits, or chat messages.

## Required Railway service setup — before the first deploy

1. Connect the destination GitHub repository and select branch `main`, or create the Railway service in the target project.
2. Set the service builder to **Dockerfile**, with Dockerfile path `Dockerfile`.
3. Attach a persistent Railway Volume to the panel service at **`/etc/x-ui` before first boot**. This is where the Jinx/3x-ui SQLite database and persisted panel secrets live. Do not mount it at `/data`.
4. Expose the service's HTTP port using Railway's generated domain. The container listens on Railway's `PORT` (default 8080).
5. Configure a strong `XUI_USERNAME` and `XUI_PASSWORD` in Railway Variables. Keep them private.
6. Confirm the Volume is attached to the correct panel service and production environment.

## How to deploy

- Automatic: push a commit to `main`.
- Manual: open **Actions → POMP NET MOHAMMAD · Build & Deploy → Run workflow**.

The Docker build job must pass before Railway deployment starts. The deploy job requires all four secrets above and fails with a clear missing-secret error if any are absent. A green Docker build alone is **not** a live deployment.

After the workflow completes, verify the Railway deployment status is **SUCCESS**, open the generated domain, test the login and subscription endpoint, then test a real VLESS connection in V2RayNG. GitHub Actions cannot prove those external runtime checks by itself.

## Data safety

The workflow does not create, delete, or replace Railway volumes or databases. Keep the existing `/etc/x-ui` volume attached to preserve users, UUIDs, inbounds, settings, and panel secrets. Never deploy a fresh empty volume over an existing production panel.

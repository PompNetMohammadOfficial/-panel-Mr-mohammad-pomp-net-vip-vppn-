# POMP NET MOHAMMAD — Railway production deployment

This repository already contains the production Dockerfile, `railway.json`, and the GitHub Actions workflow at `.github/workflows/deploy-railway.yml`.

## Verified repository and deployment snapshot — 2026-12-21

- GitHub Actions run **#115** completed successfully: [view run](https://github.com/PompNetMohammadOfficial/-panel-Mr-mohammad-pomp-net-vip-vppn-/actions/runs/50821564061).
- That CI run passed the Docker build, smoke checks, persistence checks, and the **test-environment** upgrade test for an existing legacy database.
- This is not proof that a live production database has been migrated or preserved.
- The connected Railway account currently lists **zero projects** and its personal workspace reports **zero projects**. Therefore there is no production project, environment, service, or deployment to verify yet.
- The Railway account previously returned a trial-expired restriction when project creation was attempted. Railway plan activation is still required before creating production resources.
- Live /healthz, production database preservation, subscription/QR checks, and a real V2RayNG connection remain **not tested** because no Railway production instance exists.
- The full-source integration PR is separate from this deployment guide. Do not treat this guide or a green CI run as proof that the full-source PR has been merged into main.

## Important status

A successful GitHub Actions image build is **not** a Railway deployment. The deploy job requires a real Railway project, environment, service, and an active Railway account. Do not mark the panel as deployed until the Railway deployment and live health checks succeed.

## 1. Create the Railway resources

1. Sign in to Railway and ensure the account has an active plan.
2. Create a project named **POMP NET MOHAMMAD**.
3. Deploy this GitHub repository from its `main` branch, using the repository's `Dockerfile` / `railway.json` configuration.
4. Create one service for the panel.
5. Add a persistent Railway Volume mounted at **`/etc/x-ui`**. Do this before the first production start. This path contains the panel database and persistent settings.
6. In the service's Networking settings, generate a public domain. The application listens on Railway's injected `PORT`.
7. Set a strong `XUI_USERNAME` and `XUI_PASSWORD` in Railway Variables. Never commit credentials to this repository.
8. Keep one replica unless the database/storage architecture is deliberately redesigned.

## 2. Add GitHub Actions secrets

Open the repository's **Settings → Secrets and variables → Actions** page:

https://github.com/PompNetMohammadOfficial/-panel-Mr-mohammad-pomp-net-vip-vppn-/settings/secrets/actions

Create these four **Actions secrets** using values copied from the actual Railway project/service. Do not guess IDs and do not paste secrets into issues, commits, workflow files, or chat.

| Secret name | Value source |
|---|---|
| `RAILWAY_TOKEN` | A Railway project/account token with permission to deploy |
| `RAILWAY_PROJECT_ID` | The created Railway project's ID |
| `RAILWAY_ENVIRONMENT_ID` | The target environment ID (usually production) |
| `RAILWAY_SERVICE_ID` | The panel service ID |

The IDs are only available after the corresponding Railway resources exist. A token alone is not enough.

## 3. Deploy from GitHub Actions

After all four secrets exist and are valid:

1. Open [Actions](https://github.com/PompNetMohammadOfficial/-panel-Mr-mohammad-pomp-net-vip-vppn-/actions/workflows/deploy-railway.yml).
2. Select **POMP NET MOHAMMAD · Build & Deploy**.
3. Choose **Run workflow** on `main`.
4. Confirm both **Validate Docker image** and **Deploy to Railway production** succeed.

A failed **Validate Railway secrets** step means deployment did not start. A green Docker build alone does not mean Railway is online.

## 4. Production verification before handoff

After Railway reports a successful deployment, verify all of the following against the generated public domain:

- `/healthz` responds successfully.
- The panel login page loads and valid credentials authenticate.
- The persistent volume remains mounted after a restart/redeploy.
- Existing database records, UUIDs, subscription IDs, and inbounds are preserved when upgrading an existing installation.
- Subscription and QR links resolve correctly.
- A real VLESS connection is tested in V2RayNG using the deployed public domain and the configured WS/XHTTP transport.

Do not claim database preservation or V2RayNG connectivity based only on CI tests. Those require checks against the actual production instance.

## Current blocker

If Railway reports that the trial has expired, create/deploy operations are blocked until the account plan is activated: https://railway.com/account/plans

Until the Railway project, environment, and service exist and the four GitHub Actions secrets are configured, the deploy workflow will correctly stop before running `railway up`. No fake IDs or placeholder secrets should be added.

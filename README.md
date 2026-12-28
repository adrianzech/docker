# docker

Docker Compose stacks for all servers of the homelab. [doco-cd](https://github.com/kimdre/doco-cd) deploys them from the `main` branch, so a push to `main` is a deployment.

## Structure

Every stack lives in `<server>/<stack>/`. The top-level directory decides which server it runs on:

| Directory | Purpose |
| --- | --- |
| `mgmt` | Deployment: doco-cd and 1Password Connect |
| `edge` | Traefik as the central reverse proxy |
| `git` | Forgejo, which hosts this repository |
| `apps-prod` | Production applications |
| `apps-dev` | Development and testing |

A stack directory contains:

| File | Content |
| --- | --- |
| `compose.yaml` | Services, networks and inline configuration files |
| `.doco-cd.yml` | References to the 1Password secrets and other deployment settings, only if needed |
| `README.md` | Required values and notes for this stack |

In the root, `.doco-cd.yml` maps the server directories to Docker contexts and `renovate.json` configures the image updates.

## Deployment

1. A push to `main` triggers a Forgejo webhook to doco-cd on `mgmt`. doco-cd also polls the repository every ten minutes as a fallback.
2. doco-cd finds all stacks in the server directories and reads their secrets from the 1Password vault `Docker` through 1Password Connect.
3. It deploys the changed stacks, over SSH for all servers except `mgmt`. Unchanged stacks keep running.
4. Failures and warnings are sent to Pushover.

Renovate opens pull requests for new image versions. Patch updates are merged automatically and are therefore deployed without a review.

Setup, webhook, operation, adding servers and rebuilding `mgmt` are described in [mgmt/doco-cd/README.md](mgmt/doco-cd/README.md).

## Adding a stack

1. Create `<server>/<stack>/` with a `compose.yaml` and a `README.md`.
2. If the stack needs secrets, create them in 1Password first and reference them in `.doco-cd.yml`. Never commit a secret.
3. Push to `main`. The stack is found automatically.

## Removing a stack

Deleting the directory does not stop the stack. Stop and remove it on the server as well:

```sh
docker compose -p <stack> down
```

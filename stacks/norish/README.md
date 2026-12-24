# Norish

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | Strong PostgreSQL password | `openssl rand -hex 32` |
| `MASTER_KEY` | Generated 32-byte Base64 key | `openssl rand -base64 32` |
| `OBSCURA_CDP_TOKEN` | Shared token for Norish and Obscura | `openssl rand -hex 32` |
| `OIDC_CLIENT_ID` | Authentik client ID | Authentik |
| `OIDC_CLIENT_SECRET` | Authentik client secret | Authentik |

Store the required values in Cicada `komodo/apps-prod/norish`.

Use a URL-safe database password. Cicada renders the PostgreSQL URL from the existing password. Node.js loads the URL, master key, browser token and OIDC credentials from the read-only `runtime.env` mount.

Obscura has no shell or file-secret option. Cicada delivers only `OBSCURA_CDP_TOKEN` as `/run/cicada/komodo-env/norish-obscura.env`. The Komodo Periphery on the target server needs the read-only directory bind `/run/cicada/komodo-env:/run/cicada/komodo-env:ro` to resolve this file. The token is visible in Docker container inspection and may appear in Komodo configuration logs.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Norish |
| Redirect URI (Strict Authorization) | `https://norish.zech.co/api/auth/callback/oidc` |

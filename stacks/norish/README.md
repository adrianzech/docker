# Norish

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | Strong PostgreSQL password | `openssl rand -base64 32` |
| `MASTER_KEY` | Generated 32-byte Base64 key | `openssl rand -base64 32` |
| `OBSCURA_CDP_TOKEN` | Shared token for Norish and Obscura | `openssl rand -hex 32` |
| `OIDC_CLIENT_ID` | Authentik client ID | Authentik |
| `OIDC_CLIENT_SECRET` | Authentik client secret | Authentik |

Store the required values in Cicada `komodo/apps-prod/norish`.

Obscura has no shell or file-secret option. Cicada delivers only `OBSCURA_CDP_TOKEN` as `/run/cicada/norish-obscura.env`; the token is visible in Docker container inspection and may appear in Komodo configuration logs.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Norish |
| Redirect URI (Strict Authorization) | `https://norish.zech.co/api/auth/callback/oidc` |

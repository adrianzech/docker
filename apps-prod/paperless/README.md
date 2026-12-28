# paperless

## Required values

All values are stored in 1Password under `op://Docker/Paperless/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |
| `PAPERLESS_SECRET_KEY` | Permanent key | `openssl rand -base64 64` |
| `PAPERLESS_SOCIALACCOUNT_PROVIDERS` | Complete JSON with client ID and client secret | Authentik |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Paperless-ngx |
| Redirect URI (Strict Authorization) | `https://paperless.zech.co/accounts/oidc/authentik/login/callback/` |

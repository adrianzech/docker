# dawarich

## Required values

All values are stored in 1Password under `op://Docker/Dawarich/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |
| `OIDC_CLIENT_ID` | Client ID | Authentik |
| `OIDC_CLIENT_SECRET` | Client secret | Authentik |
| `SECRET_KEY_BASE` | Permanent Rails key | `openssl rand -hex 64` |
| `SMTP_PASSWORD` | SMTP password | Mailgun |
| `SMTP_USERNAME` | SMTP user | Mailgun |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

Dawarich loads its secrets from `runtime-env` at startup.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Dawarich |
| Redirect URI (Strict Authorization) | `https://dawarich.zech.co/users/auth/openid_connect/callback` |

# Dawarich

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | Strong PostgreSQL password | `openssl rand -base64 32` |
| `SECRET_KEY_BASE` | Generated Rails secret | `openssl rand -hex 64` |
| `SMTP_SERVER` | SMTP server hostname | SMTP provider |
| `SMTP_USERNAME` | SMTP username | SMTP provider |
| `SMTP_PASSWORD` | SMTP password | SMTP provider |
| `OIDC_CLIENT_ID` | Authentik client ID | Authentik |
| `OIDC_CLIENT_SECRET` | Authentik client secret | Authentik |

Store the required values in Cicada `komodo/apps-prod/dawarich`.

The bundled Ruby dotenv CLI reads the Cicada file before the original web entrypoint checks PostgreSQL and starts Rails. Only the app receives the runtime file.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Dawarich |
| Redirect URI (Strict Authorization) | `https://dawarich.zech.co/users/auth/openid_connect/callback` |

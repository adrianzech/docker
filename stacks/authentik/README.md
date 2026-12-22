# Authentik

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | Strong PostgreSQL password | `openssl rand -base64 32` |
| `AUTHENTIK_SECRET_KEY` | Persistent Authentik secret key | `openssl rand -base64 64` |
| `AUTHENTIK_EMAIL__USERNAME` | SMTP username | SMTP provider |
| `AUTHENTIK_EMAIL__PASSWORD` | SMTP password or app password | SMTP provider |

Store the required values in Cicada `komodo/apps-prod/authentik`.

## Docker integration

| Authentik setting | Value |
| --- | --- |
| Docker URL | `http://socket-proxy:2375` |

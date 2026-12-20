# Paperless-ngx

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | Strong PostgreSQL password | `openssl rand -base64 32` |
| `PAPERLESS_SECRET_KEY` | Generated persistent secret | `openssl rand -base64 64` |
| `PAPERLESS_SOCIALACCOUNT_PROVIDERS` | Set the JSON `client_id` value to the Authentik client ID | Authentik |
| `PAPERLESS_SOCIALACCOUNT_PROVIDERS` | Set the JSON `secret` value to the Authentik client secret | Authentik |

Store these values in Cicada `komodo/apps-prod/paperless`. Store the complete existing OIDC JSON in `PAPERLESS_SOCIALACCOUNT_PROVIDERS`.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Paperless-ngx |
| Redirect URI (Strict Authorization) | `https://paperless.zech.co/accounts/oidc/authentik/login/callback/` |

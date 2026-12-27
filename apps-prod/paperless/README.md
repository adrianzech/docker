# paperless

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Paperless/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -base64 32` |
| `PAPERLESS_SECRET_KEY` | Dauerhafter Schlüssel | `openssl rand -base64 64` |
| `PAPERLESS_SOCIALACCOUNT_PROVIDERS` | Vollständiges JSON mit Client-ID und Client-Secret | Authentik |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Paperless-ngx |
| Redirect URI (Strict Authorization) | `https://paperless.zech.co/accounts/oidc/authentik/login/callback/` |

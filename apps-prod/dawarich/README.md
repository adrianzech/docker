# dawarich

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Dawarich/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -base64 32` |
| `OIDC_CLIENT_ID` | Client-ID | Authentik |
| `OIDC_CLIENT_SECRET` | Client-Secret | Authentik |
| `SECRET_KEY_BASE` | Dauerhafter Rails-Schlüssel | `openssl rand -hex 64` |
| `SMTP_PASSWORD` | SMTP-Passwort | Mailgun |
| `SMTP_USERNAME` | SMTP-Benutzer | Mailgun |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

Dawarich lädt seine Secrets beim Start aus `runtime-env`.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Dawarich |
| Redirect URI (Strict Authorization) | `https://dawarich.zech.co/users/auth/openid_connect/callback` |

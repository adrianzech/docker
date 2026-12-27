# tracearr

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Tracearr/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -hex 32` |
| `JWT_SECRET` | Dauerhafter Schlüssel | `openssl rand -hex 32` |
| `COOKIE_SECRET` | Dauerhafter Schlüssel | `openssl rand -hex 32` |
| `BETTER_AUTH_SECRET` | Dauerhafter Schlüssel | `openssl rand -hex 32` |
| `OIDC_CLIENT_ID` | Client-ID | Authentik |
| `OIDC_CLIENT_SECRET` | Client-Secret | Authentik |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

Das Datenbankpasswort steht in einer URL und darf nur URL-sichere Zeichen enthalten.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Tracearr |
| Redirect URI (Strict Authorization) | `https://tracearr.zech.co/api/v1/auth/oauth2/callback/oidc` |

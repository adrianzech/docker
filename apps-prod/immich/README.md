# immich

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Immich/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -base64 32` |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

## Authentik OIDC

Configure the Immich OpenID Connect login with the following settings.

| Immich setting | Value |
| --- | --- |
| `issuer_url` | `https://sso.zech.co/application/o/immich/` |
| `scope` | `openid email profile` |
| Button text | `Authentik` |

| Authentik setting | Value |
| --- | --- |
| Provider/application | Immich |
| Redirect URI (Strict Authorization) | `app.immich:///oauth-callback` |
| Redirect URI (Strict Authorization) | `https://photos.zech.co/auth/login` |
| Redirect URI (Strict Authorization) | `https://photos.zech.co/user-settings` |
| Launch URL | `https://photos.zech.co/auth/login?autoLaunch=1` |

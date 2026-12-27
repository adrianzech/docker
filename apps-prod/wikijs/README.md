# wikijs

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Wiki.js/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DB_PASS` | PostgreSQL-Passwort | `openssl rand -hex 32` |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

Nur bei einer neuen, leeren Datenbank braucht Wiki.js zusätzlich `ADMIN_EMAIL` und `ADMIN_PASS`.

## Authentik OIDC

Configure the Wiki.js OpenID Connect login with the following settings.

| Wiki.js setting | Value |
| --- | --- |
| Strategy | `OpenID Connect / OAuth2` |
| Display name | `Authentik` |
| Issuer | `https://sso.zech.co/application/o/wikijs/` |
| Use Discovery | Enabled |
| Scopes | `openid profile email` |
| Client ID and Client Secret | Copy from the Authentik provider into Wiki.js |
| Trust X-Forwarded-\* Proxy Headers | Enabled under **Administration → Security** |
| Site login | Assign the enabled strategy under **Administration → Login** |

| Authentik setting | Value |
| --- | --- |
| Application/provider | Wiki.js |
| Redirect URI (Strict Authorization) | Exact **Authorization Callback URL** from the Wiki.js strategy after **Apply**. It must start with `https://wiki.zech.co/`. |
| Logout URI | `https://wiki.zech.co/` |

# wikijs

## Required values

All values are stored in 1Password under `op://Docker/Wiki.js/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DB_PASS` | PostgreSQL password | `openssl rand -hex 32` |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

Only with a new, empty database, Wiki.js also needs `ADMIN_EMAIL` and `ADMIN_PASS`.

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

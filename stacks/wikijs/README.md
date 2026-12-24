## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DB_PASS` | PostgreSQL password | `openssl rand -hex 32` |
| `ADMIN_EMAIL` | Email address for the initial Wiki.js administrator | — |
| `ADMIN_PASS` | Password for the initial Wiki.js administrator | `openssl rand -hex 32` |

Store the required values in Cicada `komodo/apps-prod/wikijs`.

Wiki.js reads the database password through `DB_PASS_FILE`. Node loads the initial admin credentials directly from the read-only Cicada bootstrap file with `--env-file`.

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

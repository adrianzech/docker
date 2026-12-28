# immich

## Required values

All values are stored in 1Password under `op://Docker/Immich/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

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

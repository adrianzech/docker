# Immich

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | Strong PostgreSQL password | `openssl rand -base64 32` |

Store the password in Cicada `komodo/apps-prod/immich`.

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

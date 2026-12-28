# seerr

## Required values

All values are stored in 1Password under `op://Docker/Seerr/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

Seerr loads the database password from `runtime-env` at startup. When updating, check that the image still starts with `node dist/index.js`.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Seerr |
| Redirect URI (Strict Authorization) | `https://seerr.zech.co/login` |
| Redirect URI (Strict Authorization) | `https://seerr.zech.co//profile/settings/linked-accounts` |

Keep `ghcr.io/seerr-team/seerr:preview-new-oidc` configured until OIDC support is available in a stable Seerr image. Add the following provider to `/opt/docker/appdata/seerr/config/settings.json`, then set the client ID and secret from the Authentik provider:

```json
{
  "oidc": {
    "providers": [
      {
        "slug": "authentik",
        "name": "Authentik",
        "issuerUrl": "https://sso.zech.co/application/o/seerr/.well-known/openid-configuration",
        "clientId": "",
        "clientSecret": "",
        "logo": "https://sso.zech.co/static/dist/assets/icons/icon.png"
      }
    ]
  }
}
```

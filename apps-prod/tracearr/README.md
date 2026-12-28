# tracearr

## Required values

All values are stored in 1Password under `op://Docker/Tracearr/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -hex 32` |
| `JWT_SECRET` | Permanent key | `openssl rand -hex 32` |
| `COOKIE_SECRET` | Permanent key | `openssl rand -hex 32` |
| `BETTER_AUTH_SECRET` | Permanent key | `openssl rand -hex 32` |
| `OIDC_CLIENT_ID` | Client ID | Authentik |
| `OIDC_CLIENT_SECRET` | Client secret | Authentik |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

The database password is part of a URL and may only contain URL-safe characters.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Tracearr |
| Redirect URI (Strict Authorization) | `https://tracearr.zech.co/api/v1/auth/oauth2/callback/oidc` |

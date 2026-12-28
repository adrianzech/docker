# norish

## Required values

All values are stored in 1Password under `op://Docker/Norish/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -hex 32` |
| `OBSCURA_CDP_TOKEN` | Token shared by Norish and Obscura | `openssl rand -hex 32` |
| `MASTER_KEY` | Permanent key | `openssl rand -base64 32` |
| `OIDC_CLIENT_ID` | Client ID | Authentik |
| `OIDC_CLIENT_SECRET` | Client secret | Authentik |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

The database password is part of a URL and may only contain URL-safe characters. `OBSCURA_CDP_TOKEN` is visible in the Obscura environment because Obscura does not read files.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Norish |
| Redirect URI (Strict Authorization) | `https://norish.zech.co/api/auth/callback/oidc` |

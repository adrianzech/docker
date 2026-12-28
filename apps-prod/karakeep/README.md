# karakeep

## Required values

All values are stored in 1Password under `op://Docker/Karakeep/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `MEILI_MASTER_KEY` | Meilisearch key, letters and digits only | `openssl rand -base64 36 \| tr -dc 'A-Za-z0-9'` |
| `NEXTAUTH_SECRET` | Session key | `openssl rand -base64 36` |
| `OAUTH_CLIENT_ID` | Client ID | Authentik |
| `OAUTH_CLIENT_SECRET` | Client secret | Authentik |
| `SMTP_USER` | SMTP user | Mailgun |
| `SMTP_PASSWORD` | SMTP password | Mailgun |

Karakeep reads every file under `/run/secrets` as a variable. Meilisearch only receives its own key through `config.toml`.

## Authentik OIDC

Create an OAuth2/OpenID provider for Karakeep and set its discovery URL, client
ID, and client secret in the OAUTH variables above.

| Authentik setting | Value |
| --- | --- |
| Provider/application | Karakeep |
| Redirect URI (Strict Authorization) | `https://karakeep.zech.co/api/auth/callback/custom` |

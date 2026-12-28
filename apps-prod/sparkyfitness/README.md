# sparkyfitness

## Required values

All values are stored in 1Password under `op://Docker/SparkyFitness/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |
| `SPARKY_FITNESS_APP_DB_PASSWORD` | Password of the app's database user | `openssl rand -base64 32` |
| `SPARKY_FITNESS_API_ENCRYPTION_KEY` | Permanent key | `openssl rand -hex 32` |
| `BETTER_AUTH_SECRET` | Permanent key | `openssl rand -hex 32` |
| `SPARKY_FITNESS_OIDC_CLIENT_ID` | Client ID | Authentik |
| `SPARKY_FITNESS_OIDC_CLIENT_SECRET` | Client secret | Authentik |
| `SPARKY_FITNESS_EMAIL_USER` | SMTP user | Mailgun |
| `SPARKY_FITNESS_EMAIL_PASS` | SMTP password | Mailgun |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | SparkyFitness |
| Redirect URI (Strict Authorization) | `https://health.zech.co/api/auth/sso/callback/authentik` |

# authentik

## Required values

All values are stored in 1Password under `op://Docker/Authentik/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |
| `AUTHENTIK_SECRET_KEY` | Permanent key | `openssl rand -base64 64` |
| `AUTHENTIK_EMAIL__USERNAME` | SMTP user | Mailgun |
| `AUTHENTIK_EMAIL__PASSWORD` | SMTP password | Mailgun |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password. Changing `AUTHENTIK_SECRET_KEY` signs out all users.

## Docker integration

| Authentik setting | Value |
| --- | --- |
| Docker URL | `http://socket-proxy:2375` |

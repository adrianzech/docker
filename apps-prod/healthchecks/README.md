# healthchecks

## Required values

All values are stored in 1Password under `op://Docker/Healthchecks/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |
| `SECRET_KEY` | Permanent Django key | `openssl rand -hex 64` |
| `EMAIL_HOST_USER` | SMTP user | Mailgun |
| `EMAIL_HOST_PASSWORD` | SMTP password | Mailgun |
| `PUSHOVER_API_TOKEN` | Pushover API token | Pushover |
| `PUSHOVER_SUBSCRIPTION_URL` | Pushover subscription URL | Pushover |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

Healthchecks reads the SMTP user and the subscription URL from the secret files through `local-settings`. Databasus backs up the database over the `database-backup` network.

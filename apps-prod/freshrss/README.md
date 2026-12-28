# freshrss

## Required values

All values are stored in 1Password under `op://Docker/FreshRSS/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

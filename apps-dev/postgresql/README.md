# postgresql

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password in 1Password `op://Docker/PostgreSQL Dev/DATABASE_PASSWORD` | `openssl rand -base64 32` |

The password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

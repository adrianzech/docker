# speedtest-tracker

## Required values

All values are stored in 1Password under `op://Docker/Speedtest Tracker/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |
| `APP_KEY` | Permanent key with the prefix `base64:` | `printf 'base64:%s\n' "$(openssl rand -base64 32)"` |
| `MAIL_USERNAME` | SMTP user | Mailgun |
| `MAIL_PASSWORD` | SMTP password | Mailgun |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

# postgresql

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort in 1Password `op://Docker/PostgreSQL Dev/DATABASE_PASSWORD` | `openssl rand -base64 32` |

Das Passwort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

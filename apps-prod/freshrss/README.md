# freshrss

## Required values

Alle Werte liegen in 1Password unter `op://Docker/FreshRSS/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -base64 32` |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

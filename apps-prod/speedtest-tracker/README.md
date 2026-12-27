# speedtest-tracker

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Speedtest Tracker/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -base64 32` |
| `APP_KEY` | Dauerhafter Schlüssel mit dem Präfix `base64:` | `printf 'base64:%s\n' "$(openssl rand -base64 32)"` |
| `MAIL_USERNAME` | SMTP-Benutzer | Mailgun |
| `MAIL_PASSWORD` | SMTP-Passwort | Mailgun |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

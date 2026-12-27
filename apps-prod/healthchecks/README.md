# healthchecks

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Healthchecks/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -base64 32` |
| `SECRET_KEY` | Dauerhafter Django-Schlüssel | `openssl rand -hex 64` |
| `EMAIL_HOST_USER` | SMTP-Benutzer | Mailgun |
| `EMAIL_HOST_PASSWORD` | SMTP-Passwort | Mailgun |
| `PUSHOVER_API_TOKEN` | Pushover-API-Token | Pushover |
| `PUSHOVER_SUBSCRIPTION_URL` | Pushover-Subscription-URL | Pushover |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

SMTP-Benutzer und Subscription-URL liest Healthchecks über `local-settings` aus den Secret-Dateien. Databasus sichert die Datenbank über das Netz `database-backup`.

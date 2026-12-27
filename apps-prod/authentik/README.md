# authentik

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Authentik/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -base64 32` |
| `AUTHENTIK_SECRET_KEY` | Dauerhafter Schlüssel | `openssl rand -base64 64` |
| `AUTHENTIK_EMAIL__USERNAME` | SMTP-Benutzer | Mailgun |
| `AUTHENTIK_EMAIL__PASSWORD` | SMTP-Passwort | Mailgun |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password. Ein anderer `AUTHENTIK_SECRET_KEY` meldet alle Benutzer ab.

## Docker-Anbindung

| Authentik setting | Value |
| --- | --- |
| Docker URL | `http://socket-proxy:2375` |

# sparkyfitness

## Required values

Alle Werte liegen in 1Password unter `op://Docker/SparkyFitness/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -base64 32` |
| `SPARKY_FITNESS_APP_DB_PASSWORD` | Passwort des Datenbankbenutzers der App | `openssl rand -base64 32` |
| `SPARKY_FITNESS_API_ENCRYPTION_KEY` | Dauerhafter Schlüssel | `openssl rand -hex 32` |
| `BETTER_AUTH_SECRET` | Dauerhafter Schlüssel | `openssl rand -hex 32` |
| `SPARKY_FITNESS_OIDC_CLIENT_ID` | Client-ID | Authentik |
| `SPARKY_FITNESS_OIDC_CLIENT_SECRET` | Client-Secret | Authentik |
| `SPARKY_FITNESS_EMAIL_USER` | SMTP-Benutzer | Mailgun |
| `SPARKY_FITNESS_EMAIL_PASS` | SMTP-Passwort | Mailgun |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | SparkyFitness |
| Redirect URI (Strict Authorization) | `https://health.zech.co/api/auth/sso/callback/authentik` |

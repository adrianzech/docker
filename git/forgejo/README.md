# Forgejo

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort in 1Password `op://Docker/Forgejo/DATABASE_PASSWORD` | `openssl rand -base64 32` |

Der leere Wert `FORGEJO__database__PASSWD` entfernt ein früheres Klartextpasswort aus `app.ini`. Forgejo liest das Passwort über `PASSWD_URI` aus der Secret-Datei.

doco-cd holt dieses Repository von hier. Vor Änderungen an diesem Stack muss `main` auf dem Laptop aktuell sein.

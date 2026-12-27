# keycloak

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort in 1Password `op://Docker/Keycloak/DATABASE_PASSWORD` | `openssl rand -base64 32` |
| `KEYCLOAK_ADMIN_PASSWORD` | Erstes Administratorpasswort in 1Password `op://Docker/Keycloak/KEYCLOAK_ADMIN_PASSWORD` | `openssl rand -base64 32` |

Beide Passwörter müssen einzeilig in Base64 oder Hex sein, damit Keycloak sie unverändert aus `keycloak.conf` liest. Das Administratorpasswort gilt nur beim Anlegen des ersten Administrators, das Datenbankpasswort nur beim ersten Start mit leerem Datenordner.

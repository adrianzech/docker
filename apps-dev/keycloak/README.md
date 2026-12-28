# keycloak

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password in 1Password `op://Docker/Keycloak/DATABASE_PASSWORD` | `openssl rand -base64 32` |
| `KEYCLOAK_ADMIN_PASSWORD` | Initial administrator password in 1Password `op://Docker/Keycloak/KEYCLOAK_ADMIN_PASSWORD` | `openssl rand -base64 32` |

Both passwords must be single-line Base64 or hex so that Keycloak reads them unchanged from `keycloak.conf`. The administrator password only applies when the first administrator is created, the database password only on the first start with an empty data directory.

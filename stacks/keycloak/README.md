# Keycloak

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password in Cicada `komodo/<server>/keycloak` | `openssl rand -base64 32` |
| `KEYCLOAK_ADMIN_PASSWORD` | Initial administrator password in the same environment | `openssl rand -base64 32` |

For existing deployments, migrate the current passwords using the local `cicada-migration` tool.

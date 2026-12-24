# Keycloak

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password in Cicada `komodo/<server>/keycloak` | `openssl rand -base64 32` |
| `KEYCLOAK_ADMIN_PASSWORD` | Initial administrator password in the same environment | `openssl rand -base64 32` |

The migration tool provisions a Cicada template for `keycloak.conf` from `x-cicada.filesystems`. Use single-line Base64 or hex passwords so Keycloak reads them literally. The bootstrap password applies only when creating the initial administrator.

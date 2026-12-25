## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `REDIS_PASS` | Cicada `komodo/shared/traefik` | `openssl rand -hex 32` |
| `CF_DNS_API_TOKEN` | Cicada `komodo/edge/traefik-edge` | Cloudflare |

Cicada renders the static Traefik and Valkey configurations from the templates in the Compose metadata. Keep the shared password hexadecimal. The Valkey healthcheck authenticates from the separate read-only password file.

Validate template changes with the migration tool before deployment. For a changed template, use a new local mount name so the running proxy can keep its current config until cutover. Restart both services together after rotating the shared password.

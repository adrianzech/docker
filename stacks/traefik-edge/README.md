## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `TRAEFIK_REDIS_PASSWORD` | Shared with Traefik-KOP | `openssl rand -hex 32` |
| `CF_DNS_API_TOKEN` | DNS API token for ACME | Cloudflare |

## Update .env

```bash
sed -i "s/^TRAEFIK_REDIS_PASSWORD=.*/TRAEFIK_REDIS_PASSWORD=$(openssl rand -hex 32)/" .env
```

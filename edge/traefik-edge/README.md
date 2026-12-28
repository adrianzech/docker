# traefik-edge

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `REDIS_PASS` | Valkey password in 1Password `op://Docker/Traefik/REDIS_PASS` | `openssl rand -hex 32` |
| `CF_DNS_API_TOKEN` | API token in 1Password `op://Docker/Traefik Edge/CF_DNS_API_TOKEN` | Cloudflare |

`REDIS_PASS` must stay hexadecimal and is the same on all servers running `traefik-kop`.

The static configuration and all files under `/etc/traefik/dynamic` are defined as `configs` in `compose.yaml`. Every change to them restarts Traefik. doco-cd fetches this repository through this stack, so update `main` on the laptop before making changes.

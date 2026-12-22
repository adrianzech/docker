## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `KOP_HOSTNAME` | Unique name of the Docker host | — |
| `KOP_PROXY_NETWORK` | Overlay network of the target environment | — |
| `REDIS_PASS` | Cicada `komodo/shared/traefik`, delivered as `komodo-env/traefik-kop.env` | Traefik Edge |

The upstream agent image has no shell. Cicada delivers `REDIS_PASS` through its environment-file mount. Komodo Periphery needs `/run/cicada/komodo-env` available read-only to resolve that file.

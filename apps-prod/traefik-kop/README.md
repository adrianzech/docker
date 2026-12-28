# traefik-kop

Publishes containers labelled `kop.enable=true` to Traefik on `edge`.

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `REDIS_PASS` | Valkey password in 1Password `op://Docker/Traefik/REDIS_PASS` | Traefik Edge |

The password is the same on all servers and in `traefik-edge`. Only change it together with Edge.

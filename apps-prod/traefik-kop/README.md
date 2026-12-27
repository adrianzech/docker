# traefik-kop

Meldet die Container mit `kop.enable=true` an Traefik auf `edge`.

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `REDIS_PASS` | Valkey-Passwort in 1Password `op://Docker/Traefik/REDIS_PASS` | Traefik Edge |

Das Passwort ist auf allen Servern dasselbe wie bei `traefik-edge`. Es darf nur zusammen mit Edge geändert werden.

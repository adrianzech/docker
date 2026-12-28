# traefik-edge

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `REDIS_PASS` | Valkey-Passwort in 1Password `op://Docker/Traefik/REDIS_PASS` | `openssl rand -hex 32` |
| `CF_DNS_API_TOKEN` | API-Token in 1Password `op://Docker/Traefik Edge/CF_DNS_API_TOKEN` | Cloudflare |

`REDIS_PASS` muss hexadezimal bleiben und ist auf allen Servern mit `traefik-kop` dasselbe.

Die statische Konfiguration und alle Dateien unter `/etc/traefik/dynamic` stehen als `configs` in `compose.yaml`. Jede Änderung daran startet Traefik neu. doco-cd holt dieses Repository über diesen Stack, deshalb vor Änderungen `main` auf dem Laptop aktualisieren.

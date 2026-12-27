# teslamate

## Required values

Alle Werte liegen in 1Password unter `op://Docker/TeslaMate/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -base64 32` |
| `ENCRYPTION_KEY` | Dauerhafter Schlüssel für die Tesla-Token | `openssl rand -hex 32` |
| `GF_AUTH_GENERIC_OAUTH_CLIENT_ID` | Client-ID für Grafana | Authentik |
| `GF_AUTH_GENERIC_OAUTH_CLIENT_SECRET` | Client-Secret für Grafana | Authentik |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

Bei einem Update müssen Image, `RELEASE_VSN` und der Pfad von `env.sh` dieselbe Version nennen. Mit einem anderen `ENCRYPTION_KEY` sind die gespeicherten Tesla-Token nicht mehr lesbar.

## Grafana Authentik OAuth

| Authentik setting | Value |
| --- | --- |
| Provider/application | TeslaMate Grafana |
| Redirect URI (Strict Authorization) | `https://teslamate-grafana.zech.co/login/generic_oauth` |
| Logout URI | `https://teslamate-grafana.zech.co/logout` |

## Grafana data-directory ownership

Run this before first deployment if needed:

```bash
sudo mkdir -p /opt/docker/appdata/teslamate/grafana/ && \
sudo chown -R 472:472 /opt/docker/appdata/teslamate/grafana/
```

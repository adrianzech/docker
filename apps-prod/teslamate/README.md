# teslamate

## Required values

All values are stored in 1Password under `op://Docker/TeslaMate/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |
| `ENCRYPTION_KEY` | Permanent key for the Tesla tokens | `openssl rand -hex 32` |
| `GF_AUTH_GENERIC_OAUTH_CLIENT_ID` | Client ID for Grafana | Authentik |
| `GF_AUTH_GENERIC_OAUTH_CLIENT_SECRET` | Client secret for Grafana | Authentik |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

When updating, the image, `RELEASE_VSN` and the path of `env.sh` must all name the same version. With a different `ENCRYPTION_KEY`, the stored Tesla tokens can no longer be read.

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

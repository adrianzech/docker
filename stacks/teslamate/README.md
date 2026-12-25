# TeslaMate

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | Strong PostgreSQL password | `openssl rand -base64 32` |
| `ENCRYPTION_KEY` | Persistent TeslaMate encryption key | `openssl rand -hex 32` |
| `GF_AUTH_GENERIC_OAUTH_CLIENT_ID` | Authentik client ID for TeslaMate Grafana | Authentik |
| `GF_AUTH_GENERIC_OAUTH_CLIENT_SECRET` | Authentik client secret for TeslaMate Grafana | Authentik |

Store the required values in Cicada `komodo/apps-prod/teslamate`.

The native Elixir release config loads the existing read-only Cicada files during database migration and application startup. Keep the image tag, RELEASE_VSN and /opt/app/releases/4.6.0/env.sh target aligned on upgrades. Retain the original ENCRYPTION_KEY to decrypt existing Tesla tokens.

Grafana reads the PostgreSQL password and OAuth credentials through its built-in `GF_*__FILE` support. The datasource references the resulting password variable.

## Grafana Authentik OAuth

| Authentik setting | Value |
| --- | --- |
| Provider/application | TeslaMate Grafana |
| Redirect URI (Strict Authorization) | `https://teslamate-grafana.zech.co/login/generic_oauth` |
| Logout URI | `https://teslamate-grafana.zech.co/logout` |

## Grafana data-directory ownership

Run this before first deployment if needed:

```bash
sudo mkdir -p ../../appdata/teslamate/grafana/ && \
sudo chown -R 472:472 ../../appdata/teslamate/grafana/
```

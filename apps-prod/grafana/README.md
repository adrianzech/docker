# grafana

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `GF_AUTH_GENERIC_OAUTH_CLIENT_ID` | Authentik client ID in 1Password `op://Docker/Grafana/GF_AUTH_GENERIC_OAUTH_CLIENT_ID` | Authentik |
| `GF_AUTH_GENERIC_OAUTH_CLIENT_SECRET` | Authentik client secret in 1Password `op://Docker/Grafana/GF_AUTH_GENERIC_OAUTH_CLIENT_SECRET` | Authentik |

## Authentik OAuth

| Authentik setting | Value |
| --- | --- |
| Provider/application | Grafana |
| Redirect URI (Strict Authorization) | `https://grafana.zech.co/login/generic_oauth` |
| Logout URI | `https://grafana.zech.co/logout` |

## Data directory

The directory must be owned by the Grafana user on `apps-prod` before the first start.

```sh
sudo install -d -o 472 -g 472 /opt/docker/appdata/grafana
```

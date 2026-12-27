# grafana

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `GF_AUTH_GENERIC_OAUTH_CLIENT_ID` | Authentik-Client-ID in 1Password `op://Docker/Grafana/GF_AUTH_GENERIC_OAUTH_CLIENT_ID` | Authentik |
| `GF_AUTH_GENERIC_OAUTH_CLIENT_SECRET` | Authentik-Client-Secret in 1Password `op://Docker/Grafana/GF_AUTH_GENERIC_OAUTH_CLIENT_SECRET` | Authentik |

## Authentik OAuth

| Einstellung in Authentik | Wert |
| --- | --- |
| Provider und Anwendung | Grafana |
| Redirect-URI, Modus Strict, Typ Authorization | `https://grafana.zech.co/login/generic_oauth` |
| Logout-URI | `https://grafana.zech.co/logout` |

## Datenordner

Der Ordner muss vor dem ersten Start auf `apps-prod` dem Benutzer von Grafana gehören.

```sh
sudo install -d -o 472 -g 472 /opt/docker/appdata/grafana
```

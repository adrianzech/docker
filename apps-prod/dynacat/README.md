# dynacat

## Required values

All values are stored in 1Password under `op://Docker/Dynacat/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `FASTMAIL_CALDAV_URL` | CalDAV URL of the calendar | Fastmail |
| `FASTMAIL_USERNAME` | Username | Fastmail |
| `FASTMAIL_APP_PASSWORD` | App password with calendar access | Fastmail |
| `DYNACAT_AUTH_SECRET` | Session key | `openssl rand 64 \| openssl base64 -A` |
| `DYNACAT_OIDC_CLIENT_ID` | Client ID | Authentik |
| `DYNACAT_OIDC_CLIENT_SECRET` | Client secret | Authentik |
| `SONARR_API_KEY` | API key | Sonarr |
| `RADARR_API_KEY` | API key | Radarr |
| `FRESHRSS_UNREAD_FEED_URL` | Feed URL of the unread articles, including the token | FreshRSS |
| `FORGEJO_TOKEN` | Token with read access to repositories | Forgejo |
| `GRIDTIME_API_KEY` | API key | Gridtime |
| `PAPERLESS_API_TOKEN` | Token with read access to documents | Paperless |
| `KARAKEEP_API_KEY` | API key for the private list | Karakeep |

Dynacat loads its secrets from `runtime-env` at startup. The pages, the CSS and the CalDAV bridge are defined in `configs.yaml`. Write every `$` there as `$$`, otherwise Compose substitutes a variable. After changing `localize-de`, increase the version number in `document.head`.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Application/provider | Dynacat |
| Redirect URI (Strict Authorization) | `https://dashboard.zech.co/api/oidc/callback` |

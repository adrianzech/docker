# dynacat

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Dynacat/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `FASTMAIL_CALDAV_URL` | CalDAV-URL des Kalenders | Fastmail |
| `FASTMAIL_USERNAME` | Benutzer | Fastmail |
| `FASTMAIL_APP_PASSWORD` | App-Passwort mit Kalenderzugriff | Fastmail |
| `DYNACAT_AUTH_SECRET` | Schlüssel für Sitzungen | `openssl rand 64 \| openssl base64 -A` |
| `DYNACAT_OIDC_CLIENT_ID` | Client-ID | Authentik |
| `DYNACAT_OIDC_CLIENT_SECRET` | Client-Secret | Authentik |
| `SONARR_API_KEY` | API-Key | Sonarr |
| `RADARR_API_KEY` | API-Key | Radarr |
| `FRESHRSS_UNREAD_FEED_URL` | Feed-URL der ungelesenen Artikel mit Token | FreshRSS |
| `FORGEJO_TOKEN` | Token mit Leserecht auf Repositorys | Forgejo |
| `GRIDTIME_API_KEY` | API-Key | Gridtime |
| `PAPERLESS_API_TOKEN` | Token mit Leserecht auf Dokumente | Paperless |
| `KARAKEEP_API_KEY` | API-Key für die private Liste | Karakeep |

Dynacat lädt seine Secrets beim Start aus `runtime-env`. Die Seiten, das CSS und die CalDAV-Brücke stehen in `configs.yaml`. Dort wird jedes `$` als `$$` geschrieben, weil Compose sonst eine Variable ersetzt. Nach einer Änderung an `localize-de` die Versionsnummer in `document.head` erhöhen.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Application/provider | Dynacat |
| Redirect URI (Strict Authorization) | `https://dashboard.zech.co/api/oidc/callback` |

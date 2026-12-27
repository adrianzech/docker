# karakeep

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Karakeep/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `MEILI_MASTER_KEY` | Schlüssel für Meilisearch, nur Buchstaben und Ziffern | `openssl rand -base64 36 \| tr -dc 'A-Za-z0-9'` |
| `NEXTAUTH_SECRET` | Schlüssel für Sitzungen | `openssl rand -base64 36` |
| `OAUTH_CLIENT_ID` | Client-ID | Authentik |
| `OAUTH_CLIENT_SECRET` | Client-Secret | Authentik |
| `SMTP_USER` | SMTP-Benutzer | Mailgun |
| `SMTP_PASSWORD` | SMTP-Passwort | Mailgun |

Karakeep liest jede Datei unter `/run/secrets` als Variable. Meilisearch bekommt nur seinen Schlüssel über `config.toml`.

## Authentik OIDC

Create an OAuth2/OpenID provider for Karakeep and set its discovery URL, client
ID, and client secret in the OAUTH variables above.

| Authentik setting | Value |
| --- | --- |
| Provider/application | Karakeep |
| Redirect URI (Strict Authorization) | `https://karakeep.zech.co/api/auth/callback/custom` |

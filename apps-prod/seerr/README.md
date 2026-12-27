# seerr

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Seerr/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -base64 32` |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

Seerr lädt das Datenbankpasswort beim Start aus `runtime-env`. Bei einem Update prüfen, ob das Image weiter mit `node dist/index.js` startet.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Seerr |
| Redirect URI (Strict Authorization) | `https://seerr.zech.co/login` |
| Redirect URI (Strict Authorization) | `https://seerr.zech.co//profile/settings/linked-accounts` |

Keep `ghcr.io/seerr-team/seerr:preview-new-oidc` configured until OIDC support is available in a stable Seerr image. Add the following provider to `/opt/docker/appdata/seerr/config/settings.json`, then set the client ID and secret from the Authentik provider:

```json
{
  "oidc": {
    "providers": [
      {
        "slug": "authentik",
        "name": "Authentik",
        "issuerUrl": "https://sso.zech.co/application/o/seerr/.well-known/openid-configuration",
        "clientId": "",
        "clientSecret": "",
        "logo": "https://sso.zech.co/static/dist/assets/icons/icon.png"
      }
    ]
  }
}
```

# norish

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Norish/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -hex 32` |
| `OBSCURA_CDP_TOKEN` | Gemeinsames Token von Norish und Obscura | `openssl rand -hex 32` |
| `MASTER_KEY` | Dauerhafter Schlüssel | `openssl rand -base64 32` |
| `OIDC_CLIENT_ID` | Client-ID | Authentik |
| `OIDC_CLIENT_SECRET` | Client-Secret | Authentik |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

Das Datenbankpasswort steht in einer URL und darf nur URL-sichere Zeichen enthalten. `OBSCURA_CDP_TOKEN` ist in der Umgebung von Obscura sichtbar, weil Obscura keine Dateien liest.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Norish |
| Redirect URI (Strict Authorization) | `https://norish.zech.co/api/auth/callback/oidc` |

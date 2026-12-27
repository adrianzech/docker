# nextcloud

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Nextcloud/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL-Passwort | `openssl rand -base64 32` |
| `NEXTCLOUD_ADMIN_USER` | Administrator der ersten Installation | frei wählbar |
| `NEXTCLOUD_ADMIN_PASSWORD` | Passwort der ersten Installation | `openssl rand -base64 32` |
| `SMTP_PASSWORD` | SMTP-Passwort | Mailgun |
| `SMTP_NAME` | SMTP-Benutzer | Mailgun |
| `JWT_SECRET` | Dauerhafter Schlüssel | `openssl rand -hex 32` |

Das Datenbankpasswort gilt nur beim ersten Start mit leerem Datenordner. Bei einer bestehenden Datenbank muss es zuerst in PostgreSQL geändert werden, danach in 1Password.

`SMTP_NAME` und `JWT_SECRET` sind in der Umgebung der Container sichtbar, weil Nextcloud und Euro-Office dafür keine Dateien lesen.

## Single Sign On (SSO)

### Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Nextcloud |
| Redirect URI (Strict Authorization) | `https://cloud.zech.co/apps/user_oidc/code` |
| Logout URL | `https://cloud.zech.co/apps/user_oidc/backchannel-logout/Authentik` |

### Nextcloud configuration

Install the OpenID Connect app and allow the container to connect to the local Authentik instance:

```bash
docker exec --user www-data nextcloud-server php occ app:install user_oidc
docker exec --user www-data nextcloud-server php occ config:system:set allow_local_remote_servers --value=true --type=boolean
```

Configure the provider with the client ID and client secret from Authentik:

```bash
docker exec --user www-data nextcloud-server \
  php occ user_oidc:provider Authentik \
  --clientid='client_id' \
  --clientsecret='client_secret' \
  --discoveryuri='https://sso.zech.co/application/o/nextcloud/.well-known/openid-configuration' \
  --scope='openid profile email'
```

### Use OIDC as the default login method

```bash
docker exec --user www-data nextcloud-server php occ config:app:set --type=string --value=0 user_oidc allow_multiple_user_backends
```

### Fallback URL

`https://cloud.zech.co/login?direct=1`

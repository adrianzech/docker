# nextcloud

## Required values

All values are stored in 1Password under `op://Docker/Nextcloud/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |
| `NEXTCLOUD_ADMIN_USER` | Administrator of the initial installation | Any name |
| `NEXTCLOUD_ADMIN_PASSWORD` | Password of the initial installation | `openssl rand -base64 32` |
| `SMTP_PASSWORD` | SMTP password | Mailgun |
| `SMTP_NAME` | SMTP user | Mailgun |
| `JWT_SECRET` | Permanent key | `openssl rand -hex 32` |

The database password only applies on the first start with an empty data directory. For an existing database, change it in PostgreSQL first and then in 1Password.

`SMTP_NAME` and `JWT_SECRET` are visible in the container environment because Nextcloud and Euro-Office cannot read them from files.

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

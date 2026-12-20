## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `CICADA_DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -hex 32` |
| `CICADA_JWT_SECRET` | Session signing key | `openssl rand -base64 48` |
| `CICADA_INIT_ADMIN_PASSWORD` | Initial local administrator password | `openssl rand -hex 32` |
| `CICADA_OIDC_CLIENT_ID` | Authentik client ID | Authentik |
| `CICADA_OIDC_CLIENT_SECRET` | Authentik client secret | Authentik |

## Update .env

```bash
sed -i "s|^CICADA_DATABASE_PASSWORD=.*|CICADA_DATABASE_PASSWORD=$(openssl rand -hex 32)|" .env
sed -i "s|^CICADA_JWT_SECRET=.*|CICADA_JWT_SECRET=$(openssl rand -base64 48)|" .env
sed -i "s|^CICADA_INIT_ADMIN_PASSWORD=.*|CICADA_INIT_ADMIN_PASSWORD=$(openssl rand -hex 32)|" .env
```

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Application/provider | Cicada |
| Application slug | `cicada` |
| Client type | Confidential |
| Redirect URI (Strict Authorization) | `https://cicada.zech.co/auth/oidc/callback` |

Keep `CICADA_LOCAL_AUTH=true` until the Authentik login is linked to the existing local administrator in the profile at `https://cicada.zech.co/login?disableAutoLogin`. After verifying the linked administrator login, local authentication can be disabled.

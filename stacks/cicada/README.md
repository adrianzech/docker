## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `CICADA_DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -hex 32` |
| `CICADA_JWT_SECRET` | Session signing key | `openssl rand -base64 48` |
| `CICADA_INIT_ADMIN_PASSWORD` | Initial local administrator password | `openssl rand -hex 32` |

## Update .env

```bash
sed -i "s|^CICADA_DATABASE_PASSWORD=.*|CICADA_DATABASE_PASSWORD=$(openssl rand -hex 32)|" .env
sed -i "s|^CICADA_JWT_SECRET=.*|CICADA_JWT_SECRET=$(openssl rand -base64 48)|" .env
sed -i "s|^CICADA_INIT_ADMIN_PASSWORD=.*|CICADA_INIT_ADMIN_PASSWORD=$(openssl rand -hex 32)|" .env
```

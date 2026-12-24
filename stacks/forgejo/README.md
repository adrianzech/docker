## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password in Cicada `komodo/git/forgejo` | `openssl rand -base64 32` |

Prepare the `forgejo-server` Cicada mount with UID `1000` before deploying. It delivers the existing `DATABASE_PASSWORD` for Forgejo's native `PASSWD_URI`. The empty `PASSWD` setting clears the previous literal value in `app.ini`.

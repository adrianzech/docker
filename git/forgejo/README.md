# Forgejo

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password in 1Password `op://Docker/Forgejo/DATABASE_PASSWORD` | `openssl rand -base64 32` |

The empty `FORGEJO__database__PASSWD` removes an earlier plaintext password from `app.ini`. Forgejo reads the password from the secret file through `PASSWD_URI`.

doco-cd fetches this repository from here. Make sure `main` on the laptop is up to date before changing this stack.

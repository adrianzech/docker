# Launchpad

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `APP_SECRET` | Session signing key | `openssl rand -hex 32` |
| `DATABASE_PASSWORD` | PostgreSQL password | `openssl rand -base64 32` |
| `OIDC_CLIENT_ID` | Authentik client ID | Authentik |
| `OIDC_CLIENT_SECRET` | Authentik client secret | Authentik |
| `FORGEJO_TOKEN` | Token with read access to `adrianzech/docker` | Forgejo |
| `KOMODO_API_KEY` | API key of the Launchpad service user | Komodo |
| `KOMODO_API_SECRET` | API secret of the Launchpad service user | Komodo |
| `CICADA_API_KEY` | API key | Cicada |
| `CICADA_API_SECRET` | API secret | Cicada |
| `OPNSENSE_API_KEY` | API key for Unbound host overrides | OPNsense |
| `OPNSENSE_API_SECRET` | API secret for Unbound host overrides | OPNsense |

Store the required values in Cicada `komodo/mgmt/launchpad`. Prepare the `launchpad` mount with UID `33` and all keys, and the `launchpad-database` mount with UID `0` and only `DATABASE_PASSWORD`, before deploying.

The image is private. Set the registry provider `git.zech.co` and its account in the Komodo stack. The account needs a Forgejo token with `read:package`.

Never run a second worker against the same servers, for example a local instance. Launchpad does not manage its own stack.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Application/provider | Launchpad |
| Application slug | `launchpad` |
| Client type | Confidential |
| Redirect URI (Strict Authorization) | `https://launchpad.zech.co/auth/callback` |

Only members of the Authentik group `Admins` may use the app.

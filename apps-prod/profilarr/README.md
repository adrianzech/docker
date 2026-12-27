# profilarr

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `OIDC_CLIENT_ID` | Authentik-Client-ID in 1Password `op://Docker/Profilarr/OIDC_CLIENT_ID` | Authentik |
| `OIDC_CLIENT_SECRET` | Authentik-Client-Secret in 1Password `op://Docker/Profilarr/OIDC_CLIENT_SECRET` | Authentik |

## Authentik OIDC

| Einstellung in Authentik | Wert |
| --- | --- |
| Provider und Anwendung | Profilarr |
| Redirect-URI, Modus Strict, Typ Authorization | `https://profilarr.zech.co/auth/oidc/callback` |

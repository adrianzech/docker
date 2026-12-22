# Profilarr

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `OIDC_CLIENT_ID` | Authentik client ID | Authentik |
| `OIDC_CLIENT_SECRET` | Authentik client secret | Authentik |

Store the required values in Cicada `komodo/apps-prod/profilarr`.

## Authentik OIDC

| Authentik setting | Value |
| --- | --- |
| Provider/application | Profilarr |
| Redirect URI (Strict Authorization) | `https://profilarr.zech.co/auth/oidc/callback` |

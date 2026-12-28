# prowlarr

## Required values

None. This stack needs no secrets and no variables.

## External authentication

Prowlarr trusts the Authentik login. The file `/opt/docker/appdata/prowlarr/config/config.xml` on `apps-prod` must contain:

```xml
<AuthenticationMethod>External</AuthenticationMethod>
<AuthenticationRequired>DisabledForLocalAddresses</AuthenticationRequired>
```

The `/api` path bypasses the Authentik login so that other services can use it.

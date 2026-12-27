# prowlarr

## Required values

Keine. Dieser Stack braucht keine Secrets und keine Variablen.

## Externe Anmeldung

Prowlarr vertraut der Anmeldung über Authentik. In `/opt/docker/appdata/prowlarr/config/config.xml` auf `apps-prod` muss stehen:

```xml
<AuthenticationMethod>External</AuthenticationMethod>
<AuthenticationRequired>DisabledForLocalAddresses</AuthenticationRequired>
```

Der Pfad `/api` umgeht die Anmeldung bei Authentik, damit andere Dienste ihn nutzen können.

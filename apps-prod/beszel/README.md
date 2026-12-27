# beszel

## Required values

Keine. Dieser Stack braucht keine Secrets und keine Variablen.

## Authentik OAuth

Client-ID und Client-Secret werden in den Einstellungen von Beszel eingetragen.

| Einstellung in Authentik | Wert |
| --- | --- |
| Provider und Anwendung | Beszel |
| Redirect-URI, Modus Strict, Typ Authorization | `https://beszel.zech.co/api/oauth2-redirect` |

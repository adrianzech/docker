# free-games-claimer

## Required values

Alle Werte liegen in 1Password unter `op://Docker/Free Games Claimer/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `EG_EMAIL` | Anmeldung | Epic Games, auch für Fab |
| `EG_PASSWORD` | Passwort | Epic Games, auch für Fab |
| `EG_OTP_KEY` | TOTP-Schlüssel | Epic Games, auch für Fab |
| `UBI_EMAIL` | Anmeldung | Ubisoft |
| `UBI_PASSWORD` | Passwort | Ubisoft |
| `UBI_OTP_KEY` | TOTP-Schlüssel | Ubisoft |
| `STEAM_USERNAME` | Anmeldung | Steam |
| `STEAM_PASSWORD` | Passwort | Steam |
| `GOG_EMAIL` | Anmeldung | GOG |
| `GOG_PASSWORD` | Passwort | GOG |
| `GOG_OTP_KEY` | TOTP-Schlüssel | GOG |
| `PG_EMAIL` | Anmeldung | Amazon Prime Gaming |
| `PG_PASSWORD` | Passwort | Amazon Prime Gaming |
| `PG_OTP_KEY` | TOTP-Schlüssel | Amazon Prime Gaming |
| `NOTIFY` | Apprise-URL `pover://{user_key}@{api_token}` | Pushover |

Die App liest ihre Secrets aus `/fgc/.env`. Alle Felder müssen in 1Password vorhanden sein.

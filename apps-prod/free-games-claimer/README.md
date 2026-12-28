# free-games-claimer

## Required values

All values are stored in 1Password under `op://Docker/Free Games Claimer/<Variable>`.

| Variable | Value | Generate |
| --- | --- | --- |
| `EG_EMAIL` | Login | Epic Games, also used for Fab |
| `EG_PASSWORD` | Password | Epic Games, also used for Fab |
| `EG_OTP_KEY` | TOTP key | Epic Games, also used for Fab |
| `UBI_EMAIL` | Login | Ubisoft |
| `UBI_PASSWORD` | Password | Ubisoft |
| `UBI_OTP_KEY` | TOTP key | Ubisoft |
| `STEAM_USERNAME` | Login | Steam |
| `STEAM_PASSWORD` | Password | Steam |
| `GOG_EMAIL` | Login | GOG |
| `GOG_PASSWORD` | Password | GOG |
| `GOG_OTP_KEY` | TOTP key | GOG |
| `PG_EMAIL` | Login | Amazon Prime Gaming |
| `PG_PASSWORD` | Password | Amazon Prime Gaming |
| `PG_OTP_KEY` | TOTP key | Amazon Prime Gaming |
| `NOTIFY` | Apprise URL `pover://{user_key}@{api_token}` | Pushover |

The app reads its secrets from `/fgc/.env`. All fields must exist in 1Password.

# Healthchecks

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | Strong PostgreSQL password | `openssl rand -base64 32` |
| `SECRET_KEY` | Persistent Django secret key | `openssl rand -base64 64` |
| `EMAIL_HOST_USER` | SMTP username | SMTP provider |
| `EMAIL_HOST_PASSWORD` | SMTP password or app password | SMTP provider |
| `PUSHOVER_API_TOKEN` | Pushover API token | Pushover |
| `PUSHOVER_SUBSCRIPTION_URL` | Pushover subscription URL | Pushover |

Store the required values in Cicada `komodo/apps-prod/healthchecks`.

Healthchecks reads the SMTP username and Pushover subscription URL from the mounted secret files through `local_settings.py`.

# Speedtest Tracker

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | Strong PostgreSQL password | `openssl rand -base64 32` |
| `APP_KEY` | Generated key with the `base64:` prefix | `printf 'base64:%s\n' "$(openssl rand -base64 32)"` |
| `MAIL_HOST` | SMTP server hostname | SMTP provider |
| `MAIL_USERNAME` | SMTP username | SMTP provider |
| `MAIL_PASSWORD` | SMTP password or app password | SMTP provider |

Store the required values in Cicada `komodo/apps-prod/speedtest-tracker`.

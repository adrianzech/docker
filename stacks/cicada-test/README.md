Temporary stack that tests how the Deploy app installs Cicada secrets, env files, and templates. It has no website and stores no data. The container only becomes healthy when all three deliver the same values.

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | Test value | `openssl rand -hex 32` |
| `TOKEN` | Test value | `openssl rand -hex 32` |

Store the required values in Cicada `komodo/apps-dev/cicada-test`. The Deploy app can generate them during the installation.

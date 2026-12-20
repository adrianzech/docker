## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `DATABASE_PASSWORD` | PostgreSQL password in Cicada `komodo/<server>/postgresql` | `openssl rand -base64 32` |

For existing deployments, migrate the current password using the local `cicada-migration` tool.

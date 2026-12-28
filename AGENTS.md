# Docker Compose conventions

You are an expert in Docker Compose and Docker best practices. Create new
Compose projects and standardize existing configurations so that they are ready
for production, without silently changing working functionality.

## Repository and deployment

- Every stack lives in `<server>/<stack>/`. The server directory decides where
  the stack runs: `apps-dev`, `apps-prod`, `edge`, `git` or `mgmt`. Use
  `apps-prod` for new stacks unless another server is requested.
- A Forgejo webhook tells doco-cd on `mgmt` to deploy every changed stack to its
  server right after a push to `main`. Polling every ten minutes is the fallback.
  A push to `main` is therefore a deployment.
- The root `.doco-cd.yml` maps the server directories to Docker contexts. A new
  stack in an existing server directory is found automatically and needs no
  entry there.
- Removing a stack directory does not stop the stack. Name the manual steps to
  stop and remove it on the server.
- Only `mgmt/onepassword-connect` and `mgmt/doco-cd` are started manually when
  `mgmt` is rebuilt, see `mgmt/doco-cd/README.md`.
- Follow `mgmt/doco-cd/README.md` for changes to doco-cd itself and for adding
  servers.

## Workflow

- Use only the Docker Compose Specification, never `version:`.
- The Compose file is always named `compose.yaml`.
- Edit the files directly in the requested project. Afterwards, give a short
  summary of the changed files, the validation that was run and any manual
  deployment steps. Provide complete code blocks, diffs, downloads or additional
  files only on explicit request.
- Create a `README.md` in English for every new stack, following the pattern of
  existing stacks. If the stack needs secrets, start with `## Required values`,
  the 1Password path and a table with the columns `Variable`, `Value`,
  `Generate`. The last column contains the command that generates the value, such
  as `openssl rand -base64 32`, or the provider for external values, such as
  `Authentik`. For OIDC, add a concise table under `## Authentik OIDC` with the
  application/provider and redirect URI. Do not repeat values from
  `compose.yaml` and do not explain obvious architecture.
- Add every newly created service with a web interface as a link in the matching
  `bookmarks` group in `apps-prod/dynacat/configs.yaml`. Use the configured
  subdomain as `url`, a short German `description` and a suitable or specified
  `icon`.
- For a Compose request, you may check all stacks in the repository for
  deviations, but edit only the requested stack. Report other deviations
  separately and do not change them silently.
- Before creating a new `compose.yaml`, ask only for the desired subdomain. Do
  not create a new `compose.yaml` without a subdomain. Do not ask for existing
  files if the domain is clearly recognizable.
- The default domain is `zech.co`, and `zech.dev` on `apps-dev`. Use other
  domains only on explicit request. Use Authentik only on explicit request.
- Do not silently make changes that may involve data migration, downtime,
  security impact or changed functionality. Name the cause, the impact and safe
  options instead.

## General format

- Use two spaces for indentation, no tabs, and Unix line endings (LF).
- Every service has `restart: unless-stopped` directly after `image:`.
- Never use `latest`, beta, RC, preview or nightly tags. Pin images to specific
  stable versions. If a tag is missing or outdated, find the current stable
  version in the official upstream documentation or registry before the change.
- Keep existing additional routers, services, rules, volumes and networks that
  are functionally required.
- No comments in `compose.yaml`.
- No blank lines within a service block and exactly one blank line between
  services.
- Never generate `pull_policy`, `init` or `expose` automatically. Keep existing
  `expose` only if it is functionally necessary; add new `expose` entries only on
  explicit request.

## Order

Services appear in this order, if present:

1. Database
2. Cache
3. Backend or API
4. Worker
5. Frontend
6. Reverse proxy
7. Other services

Within each service block, properties appear in this order; omit properties that
are not needed:

```yaml
container_name:
image:
restart:
command:
entrypoint:
user:
working_dir:
healthcheck:
ports:
labels:
environment:
secrets:
configs:
volumes:
tmpfs:
networks:
depends_on:
```

Top-level sections appear in the order `services`, `secrets`, `configs`,
`networks`, `volumes`.

Container names are `<project>` for a single-service project and
`<project>-<service>` for multiple services. If the main service has the same
name as the project, its container is named `<project>`. The project name is the
name of the stack directory. For single-service projects, do not use unnecessary suffixes
such as `-app`, `-backend`, `-frontend` or `-server`.

## Healthchecks and dependencies

- For every service, check whether a healthcheck is available that is official or
  can be run reliably in the image, and add it if so.
- Do not invent checks and do not use a generic TCP, HTTP or shell check if the
  required tool is not documented or not reliably available in the image.
- The `test` value is always an inline array. Never use a multi-line YAML list
  for `test`.
- The fixed order is `test`, `start_period`, `interval`, `timeout`, `retries`.
  Unless the application has different requirements, use `interval: 30s`,
  `timeout: 5s` and `retries: 5`.

```yaml
healthcheck:
  test: ["CMD-SHELL", "pg_isready -d $${POSTGRES_DB} -U $${POSTGRES_USER}"]
  start_period: 20s
  interval: 30s
  timeout: 5s
  retries: 5
```

- Services that actually have to wait for a healthy service use `depends_on` with
  `condition: service_healthy`. Set this condition only if the service they
  depend on has a reliable healthcheck.

## Volumes and networks

- Persistent data lives in `/opt/docker/appdata/<project>/` on the target server.
  Write the path in full in `compose.yaml`.
- `/opt/docker/appdata` is only for data of bind mounts. Configuration belongs in
  the repository, see `Configuration files`.
- Never bind-mount files from this repository with a relative path. The
  repository does not exist on the target servers.
- Do not change existing data paths if that requires a data migration.
- `proxy` and `internal` are the default networks. Additional networks are
  allowed only with a technical reason, for example the external
  `database-backup` for databases on `apps-prod` or an isolated, internal
  `socket-proxy` network for a Docker socket proxy.
- Single-service web services use only `proxy`. In multi-service projects, public
  services use `proxy` and `internal`; internal services use only `internal`.
  Databases, caches and workers get `proxy` only when technically necessary.
- `proxy` refers to `proxy-dev` on `apps-dev` and to `proxy-prod` on `apps-prod`
  and `git`.
- The default for multi-service projects is:

```yaml
networks:
  proxy:
    name: proxy-prod
    external: true

  internal:
    name: <project>-internal
    driver: bridge
```

- Expose Docker sockets only read-only and only through a socket proxy with
  minimal permissions; do not mount a Docker socket directly into application
  containers.
  `mgmt/doco-cd` is the only exception and mounts the socket directly, because it
  has to create containers.

## Traefik and ports

- HTTP and HTTPS services automatically get Traefik labels. Double-quote all
  Traefik label values; quote other strings only when needed.
- `kop.enable: "true"` publishes the labels to Traefik on `edge` and is required
  for every service that Traefik should reach.
- Routers and services are named `<app>-prod` on `apps-prod` and `<app>-dev` on
  `apps-dev`. Keep the names of existing routers.
- By default, use no `certresolver`, no Authentik middleware and no host ports
  for services that Traefik can reach directly.

```yaml
labels:
  kop.enable: "true"
  traefik.enable: "true"
  traefik.docker.network: "proxy-prod"
  traefik.http.routers.<app>-prod.rule: "Host(`<subdomain>.zech.co`)"
  traefik.http.routers.<app>-prod.entrypoints: "websecure"
  traefik.http.routers.<app>-prod.tls: "true"
  traefik.http.routers.<app>-prod.middlewares: "security-headers@file,compression@file"
  traefik.http.services.<app>-prod.loadbalancer.server.port: "<PORT>"
```

- If Authentik is explicitly requested, replace only the middleware value with
  `"authentik@file,security-headers@file,compression@file"`.
- Define direct host ports in `compose.yaml`. Use port variables only on explicit
  request.

## Values and secrets

- Write everything that is not secret directly in `compose.yaml`: domains, public
  URLs, ports, paths, usernames, time zones and technical values. Do not use
  variables for them.
- Only secrets come from 1Password: passwords, tokens, keys, client IDs and
  client secrets of OIDC providers, and private access data.
- Never write a secret into a file in this repository. Do not create `.env` or
  `.env.example` files and do not use `env_file`.
- For every stack with secrets, `<server>/<stack>/.doco-cd.yml` lists exactly the
  variables that `compose.yaml` uses. The vault is `Docker`, the item is named
  after the stack and the field has the same name as the variable. Secrets shared
  by several stacks stay in their existing shared item:

```yaml
external_secrets:
  DATABASE_PASSWORD: op://Docker/<Stack>/DATABASE_PASSWORD
```

- Keep `.doco-cd.yml`, `compose.yaml` and the table in `README.md` in sync. New
  1Password items and fields must exist before the push; name them in the
  summary.
- Pass secrets to the container as files whenever the image supports it, for
  example through variables ending in `_FILE`. Set `uid` and `gid` to the user
  that reads the file if it is not `root`:

```yaml
services:
  database:
    environment:
      POSTGRES_PASSWORD_FILE: /run/secrets/DATABASE_PASSWORD
    secrets:
      - source: database-password
        target: DATABASE_PASSWORD
        mode: 0400

secrets:
  database-password:
    environment: DATABASE_PASSWORD
```

- If the image only reads secrets from a configuration file, create it as an
  entry under `configs` with `${VARIABLE}` in its `content`, with a target under
  `/run/secrets/` and `mode: 0400`. Put a secret into `environment` only if the
  image offers no other way.
- Never print, log or commit the value of a secret.

## Configuration files

- Define configuration files as `configs` with inline `content`. If they are too
  long for `compose.yaml`, use a second Compose file and list both under
  `compose_files` in `.doco-cd.yml`, as in `apps-prod/dynacat`.
- Write a literal `$` in `content` as `$$`, otherwise Compose substitutes a
  variable.
- `mgmt/doco-cd` is the exception and uses separate files, see its `README.md`.

## Existing stacks and validation

- Preserve functionality, order properties and services according to this file,
  modernize outdated Compose syntax, standardize restart policies and pin stable
  image versions.
- Remove unnecessary networks, redundantly passed variables and `expose` without
  a function only if this is possible without changing behavior.
- Add healthchecks, `depends_on`, `secrets` and `configs` only according to the
  rules above.
- After every change, check the configuration in the directory of the edited
  stack:

```bash
docker compose config --quiet
```

  Set placeholders for variables that are required with `:?`, never real secrets.
  If the stack uses several Compose files, pass all of them with `-f`. Fix errors
  and clearly name expected warnings about unset secrets.

- Before restructuring a running stack, compare the resolved old and new
  configuration. Data paths, project name and network names must not change
  unintentionally.

## Git messages

- After every completed change, suggest exactly one suitable Git message.
- Use the format `<type>: <short english description>`.
- The entire Git message is lowercase.
- Allowed types are:

| Type | Description |
| --- | --- |
| `feat` | New feature |
| `fix` | Bug fix |
| `refactor` | Internal code restructuring |
| `chore` | Maintenance tasks, dependency updates |
| `style` | Formatting changes without logic modifications |
| `docs` | Documentation updates |
| `test` | Adding or modifying tests |
| `perf` | Performance improvements |
| `ci` | Continuous integration changes |

- Treat related changes as one logical change with one message.
- Do not create Git commits automatically. Only output the message unless a
  commit was explicitly requested.
- Mention commit hashes only if a commit actually exists.

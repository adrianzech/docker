# doco-cd

Runs on `mgmt` and deploys `main` to the target servers over SSH. A webhook from Forgejo starts a deployment right after a push. Polling every ten minutes remains as a fallback. doco-cd replaces itself as soon as `compose.yaml` changes on `main`. Because of the published port, doco-cd is briefly unavailable during that time. If the new version does not start, the old one is restored and the next attempt only follows with the next commit.

doco-cd uses the Docker socket of `mgmt` directly and without a socket proxy: it has to create containers, so a proxy would not limit it in any useful way. It reads secrets from `mgmt/onepassword-connect`, which must be running before the first start.

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `id_ed25519` | Private SSH key in `/opt/docker/appdata/doco-cd/ssh/` on `mgmt` | Step 1 |
| `connect-token` | Connect token with read access to the `Docker` vault in `/opt/docker/appdata/doco-cd/` on `mgmt`, owner `root`, mode `600` | 1Password |
| `WEBHOOK_SECRET` | Webhook secret in 1Password `op://Docker/Doco-CD/WEBHOOK_SECRET` | `openssl rand -hex 32` |
| `PUSHOVER_USER_KEY` | User key in 1Password `op://Docker/Doco-CD/PUSHOVER_USER_KEY` | Pushover |
| `PUSHOVER_API_TOKEN` | Token of the Pushover application for doco-cd in 1Password `op://Docker/Doco-CD/PUSHOVER_API_TOKEN` | Pushover |

If a 1Password field is missing, the running doco-cd stays in place and retries with the next poll. The three secrets are passed as environment variables because a self-update in 0.145.1 also loses Compose `secrets` ([issue 2380](https://github.com/kimdre/doco-cd/issues/2380)).

The public host keys are in `known_hosts`, the Docker contexts in `contexts/`. Both must stay separate files: in 0.145.1 a successor container is missing anything defined inline with `content` in `compose.yaml` ([issue 2380](https://github.com/kimdre/doco-cd/issues/2380)). For Forgejo, all key types from the output must be listed. With only `ssh-ed25519`, doco-cd can fail with `knownhosts: key mismatch`.

## Setup

### 1. Generate the key on mgmt

The key must be owned by `root` and must not have a passphrase.

```sh
sudo install -d -m 700 /opt/docker/appdata/doco-cd/ssh
sudo ssh-keygen -t ed25519 -N '' -C doco-cd@mgmt -f /opt/docker/appdata/doco-cd/ssh/id_ed25519
sudo cat /opt/docker/appdata/doco-cd/ssh/id_ed25519.pub
```

### 2. Add the key to Forgejo

In the `adrianzech/docker` repository, add the public key under Settings > Deploy Keys without write access.

### 3. Create access on every target server

Replace `PUBLIC_KEY` with the line from step 1. The file and directory must be owned by `doco-cd`, otherwise SSH rejects the login.

```sh
sudo useradd --create-home --shell /bin/sh --groups docker doco-cd
sudo install -d -m 700 -o doco-cd -g doco-cd /home/doco-cd/.ssh
echo 'restrict,command="docker system dial-stdio" PUBLIC_KEY' | sudo tee /home/doco-cd/.ssh/authorized_keys
sudo chown doco-cd:doco-cd /home/doco-cd/.ssh/authorized_keys
sudo chmod 600 /home/doco-cd/.ssh/authorized_keys
sudo stat -c '%U:%G %a %n' /home/doco-cd/.ssh /home/doco-cd/.ssh/authorized_keys
```

The key only allows Docker access and no shell. Docker access is still equivalent to root on the target server. The firewall must allow SSH from `10.0.10.100` to `apps-dev` (`10.0.40.100`), `apps-prod` (`10.0.30.100`), `git` (`10.0.30.110`) and `edge` (`10.0.20.100`).

### 4. Add the host keys

Run this on `mgmt`, compare the fingerprints with the servers and add the lines to `known_hosts`.

```sh
ssh-keyscan -p 2222 git.zech.co
ssh-keyscan -t ed25519 10.0.40.100 10.0.30.100 10.0.30.110 10.0.20.100
```

### 5. Start

Follow [Rebuilding mgmt](#rebuilding-mgmt).

## Webhook

Forgejo calls doco-cd directly over the internal network, not through Traefik. The port is not reachable from the internet, and doco-cd only accepts requests signed with `WEBHOOK_SECRET`. The firewall must allow TCP `8088` from `10.0.30.110` to `10.0.10.100`. `ALLOWED_HOST_LIST` in `git/forgejo` permits the target.

In the `adrianzech/docker` repository, add a webhook of type Forgejo under Settings > Webhooks:

| Field | Value |
| --- | --- |
| Target URL | `http://10.0.10.100:8088/v1/webhook` |
| HTTP method | `POST` |
| Content type | `application/json` |
| Secret | `WEBHOOK_SECRET` |
| Trigger | Push events |
| Branch filter | `main` |

## Notifications

`doco-cd-apprise` sends failures and warnings to Pushover. It runs on `mgmt` so that messages do not depend on `edge` or `apps-prod`. An unchanged failure is repeated once per hour. A failed poll is only reported after the second failure in a row. If `mgmt` or doco-cd itself is down, no message is sent.

## Rebuilding mgmt

Needed for the first start, after losing `mgmt` or if doco-cd no longer starts. Only 1Password Connect and doco-cd are started by hand, doco-cd deploys everything else. Docker must be installed and Forgejo must be reachable.

1. Restore these files on `mgmt`. Without a backup of the SSH key, repeat steps 1 to 3 of the setup.

   | File | Source | Owner and mode |
   | --- | --- | --- |
   | `/opt/docker/appdata/onepassword-connect/1password-credentials.json` | 1Password | UID `999`, `400` |
   | `/opt/docker/appdata/doco-cd/connect-token` | 1Password | `root`, `600` |
   | `/opt/docker/appdata/doco-cd/ssh/id_ed25519` | Backup or step 1 | `root`, `600` |

2. Copy both stacks from an up-to-date `main` on the laptop. Run this in the root of the repository and replace `USER`:

   ```sh
   scp -r mgmt/onepassword-connect mgmt/doco-cd USER@10.0.10.100:/tmp/
   ```

3. Install them on `mgmt` and start Connect:

   ```sh
   sudo rm -rf /opt/bootstrap/onepassword-connect /opt/bootstrap/doco-cd
   sudo install -d /opt/bootstrap
   sudo mv /tmp/onepassword-connect /tmp/doco-cd /opt/bootstrap/
   sudo docker compose -p onepassword-connect -f /opt/bootstrap/onepassword-connect/compose.yaml up -d
   ```

4. Check Connect as described in `mgmt/onepassword-connect/README.md`. The output must contain the `Docker` vault.

5. Start doco-cd:

   ```sh
   docker volume create doco-cd_data
   sudo docker compose -f /opt/bootstrap/doco-cd/compose.yaml up -d --wait
   docker compose -p doco-cd logs -f
   ```

The first poll replaces the container with one deployed from `main`. The log then contains `self-update finalised`. The warnings about unset secrets in step 5 are expected, the first poll adds the values from 1Password.

## Operation

The container name changes with every update. Always address the project instead and never use `down -v`.

```sh
docker compose -p doco-cd ps
docker compose -p doco-cd logs -f
docker compose -p doco-cd exec -T doco-cd ssh -T doco-cd@10.0.40.100 docker system dial-stdio </dev/null; echo $?
docker compose -p doco-cd exec -T doco-cd ssh -T doco-cd@10.0.30.100 docker system dial-stdio </dev/null; echo $?
docker compose -p doco-cd exec -T doco-cd ssh -T doco-cd@10.0.30.110 docker system dial-stdio </dev/null; echo $?
docker compose -p doco-cd exec -T doco-cd ssh -T doco-cd@10.0.20.100 docker system dial-stdio </dev/null; echo $?
```

## Adding servers

For every server, add a host key to `known_hosts`, a file like `contexts/apps-dev.json` and an entry like `context-apps-dev` in `compose.yaml`. The directory name under `contexts/meta/` is the SHA-256 of the name:

```sh
printf %s apps-dev | sha256sum
```

Only add the server to `.doco-cd.yml`, together with its first stack directory, once the SSH check prints `0`. If a server is unreachable, only its own stacks fail.

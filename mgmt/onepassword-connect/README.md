# 1Password Connect

Provides doco-cd with the secrets from the 1Password vault `Docker`. Connect publishes no port and is only reachable in the internal `onepassword-connect` network.

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `1password-credentials.json` | Credentials file of the Connect server in `/opt/docker/appdata/onepassword-connect/` on `mgmt`, owner UID `999`, mode `400` | 1Password |

Do not commit this file. Keep a copy outside the `Docker` vault.

## Check the status

Connect only loads the vault after the first request with a valid token. The output must contain the `Docker` vault. Right after the first start this can take a few seconds.

```sh
IP=$(docker inspect onepassword-connect-api -f '{{(index .NetworkSettings.Networks "onepassword-connect").IPAddress}}')
sudo sed 's/^/Authorization: Bearer /' /opt/docker/appdata/doco-cd/connect-token | curl -s -H @- http://$IP:8080/v1/vaults
```

## Start without doco-cd

The containers start on their own after a reboot of `mgmt`. If they are missing, copy `compose.yaml` to `/opt/bootstrap/onepassword-connect/`:

```sh
sudo docker compose -p onepassword-connect -f /opt/bootstrap/onepassword-connect/compose.yaml up -d
```

# docker-socket-proxy

Gives doco-cd on `mgmt` access to Docker through a Unix socket, including write access. The stack runs separately from doco-cd so that a self-update does not interrupt that access.

## Required values

None.

## Start and update

doco-cd does not manage this stack. Copy `compose.yaml` to `/opt/bootstrap/docker-socket-proxy/` on `mgmt` and start it there. Copy the file again before an update.

```sh
docker volume create docker-socket
sudo docker compose -f /opt/bootstrap/docker-socket-proxy/compose.yaml up -d --wait
```

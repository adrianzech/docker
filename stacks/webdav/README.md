## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| WebDAV username | `floccus` | |
| WebDAV password | A unique password for this share | Password manager |

## Deploy

Run these commands from `stacks/webdav` on the Docker host. The `htpasswd`
utility must be installed. Enter the WebDAV password when prompted.

```bash
sudo install -d -m 0700 -o 1009 -g 1009 /opt/docker/appdata/webdav/data /opt/docker/appdata/webdav/data/floccus
sudo sh -c 'umask 077; test ! -e "$1" && htpasswd -cB "$1" floccus' sh /opt/docker/appdata/webdav/htpasswd
sudo chown 1009:1009 /opt/docker/appdata/webdav/htpasswd
docker compose --env-file /run/cicada/komodo-env/server.env config
docker compose --env-file /run/cicada/komodo-env/server.env up -d
```

## floccus

Create a WebDAV profile with server URL `https://webdav.zech.co/`, the
credentials above, and the relative file path `floccus/bookmarks.xbel` in XBEL
format. Use the same settings on each device.

Check that an unauthenticated request returns `401`, then confirm the
authenticated directory request returns `207`. The second command prompts for
the password.

```bash
curl -sS -o /dev/null -w '%{http_code}\n' https://webdav.zech.co/
curl -sS -o /dev/null -w '%{http_code}\n' -u floccus -X PROPFIND -H 'Depth: 0' https://webdav.zech.co/floccus/
```

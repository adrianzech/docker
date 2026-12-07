## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| WebDAV username | `floccus` | |
| WebDAV password | A unique password for this share | Password manager |

## Deploy

Run these commands from `stacks/webdav` on the Docker host. The `htpasswd`
utility must be installed. Enter the WebDAV password when prompted.

```bash
sudo install -d -m 0700 -o 1009 -g 1009 ../../appdata/webdav/data ../../appdata/webdav/data/floccus
sudo sh -c 'umask 077; test ! -e "$1" && htpasswd -cB "$1" floccus' sh ../../appdata/webdav/htpasswd
sudo chown 1009:1009 ../../appdata/webdav/htpasswd
docker compose --env-file /dev/null config
docker compose --env-file /dev/null up -d
```

Ensure `webdav.zech.co` resolves to Traefik from each client. Create the data
directory with the ownership shown above so rclone can write to it. Compose
blocks startup if the password file is missing.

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

Sync a test bookmark from one floccus profile and verify it appears in the
second profile.

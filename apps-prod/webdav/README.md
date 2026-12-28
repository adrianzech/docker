# webdav

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `htpasswd` | File in `/opt/docker/appdata/webdav/` on `apps-prod`, user `floccus` | `htpasswd -cB` |

## Setup

Run this on `apps-prod` before the first start. An existing `htpasswd` stays unchanged.

```sh
sudo install -d -m 0700 -o 1009 -g 1009 /opt/docker/appdata/webdav/data /opt/docker/appdata/webdav/data/floccus
sudo sh -c 'umask 077; test ! -e "$1" && htpasswd -cB "$1" floccus' sh /opt/docker/appdata/webdav/htpasswd
sudo chown 1009:1009 /opt/docker/appdata/webdav/htpasswd
```

## floccus

Create a WebDAV profile with the address `https://webdav.zech.co/`, the user from `htpasswd` and the path `floccus/bookmarks.xbel` in XBEL format. Without a login, the address responds with `401`.

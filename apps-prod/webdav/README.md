# webdav

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `htpasswd` | Datei unter `/opt/docker/appdata/webdav/` auf `apps-prod`, Benutzer `floccus` | `htpasswd -cB` |

## Einrichtung

Vor dem ersten Start auf `apps-prod` ausführen. Eine vorhandene `htpasswd` bleibt unverändert.

```sh
sudo install -d -m 0700 -o 1009 -g 1009 /opt/docker/appdata/webdav/data /opt/docker/appdata/webdav/data/floccus
sudo sh -c 'umask 077; test ! -e "$1" && htpasswd -cB "$1" floccus' sh /opt/docker/appdata/webdav/htpasswd
sudo chown 1009:1009 /opt/docker/appdata/webdav/htpasswd
```

## floccus

WebDAV-Profil mit der Adresse `https://webdav.zech.co/`, dem Benutzer aus `htpasswd` und dem Pfad `floccus/bookmarks.xbel` im Format XBEL anlegen. Ohne Anmeldung antwortet die Adresse mit `401`.

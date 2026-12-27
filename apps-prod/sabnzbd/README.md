# sabnzbd

## Required values

Keine. Dieser Stack braucht keine Secrets und keine Variablen.

## Download-Ordner

Der Container läuft mit UID und GID `1000`. Beide Ordner müssen dafür beschreibbar sein. Die Befehle ändern alle Dateien darin, also vorher die Pfade prüfen.

```sh
sudo chown -R 1000:1000 /mnt/downloads/incomplete /mnt/downloads/complete
sudo find /mnt/downloads/incomplete /mnt/downloads/complete -type d -exec chmod 775 {} \;
sudo find /mnt/downloads/incomplete /mnt/downloads/complete -type f -exec chmod 664 {} \;
```

# docker-socket-proxy

Gibt doco-cd auf `mgmt` über einen Unix-Socket Zugriff auf Docker, auch schreibend. Der Stack läuft getrennt von doco-cd, damit ein Self-Update den Zugriff nicht unterbricht.

## Required values

Keine.

## Starten und aktualisieren

doco-cd verwaltet diesen Stack nicht. `compose.yaml` nach `/opt/docker/appdata/docker-socket-proxy/` auf `mgmt` kopieren und dort starten. Vor einem Update die Datei erneut kopieren.

```sh
docker volume create docker-socket
sudo docker compose -f /opt/docker/appdata/docker-socket-proxy/compose.yaml up -d --wait
```

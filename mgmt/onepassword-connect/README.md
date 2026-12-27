# 1Password Connect

Stellt doco-cd die Secrets aus dem 1Password-Tresor `Docker` bereit. Connect veröffentlicht keinen Port und ist nur im internen Netz `onepassword-connect` erreichbar.

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `1password-credentials.json` | Zugangsdatei des Connect-Servers unter `/opt/docker/appdata/onepassword-connect/` auf `mgmt`, Eigentümer UID `999`, Modus `400` | 1Password |

Die Datei gehört nicht ins Repo. Eine Kopie außerhalb des Tresors `Docker` aufbewahren.

## Status prüfen

Connect lädt den Tresor erst nach der ersten Anfrage mit gültigem Token. Die Ausgabe muss den Tresor `Docker` enthalten. Direkt nach dem ersten Start kann das einige Sekunden dauern.

```sh
IP=$(docker inspect onepassword-connect-api -f '{{(index .NetworkSettings.Networks "onepassword-connect").IPAddress}}')
sudo sed 's/^/Authorization: Bearer /' /opt/docker/appdata/doco-cd/connect-token | curl -s -H @- http://$IP:8080/v1/vaults
```

## Start ohne doco-cd

Nach einem Neustart von `mgmt` starten die Container von selbst. Fehlen sie, `compose.yaml` nach `/opt/bootstrap/onepassword-connect/` kopieren:

```sh
sudo docker compose -p onepassword-connect -f /opt/bootstrap/onepassword-connect/compose.yaml up -d
```

# doco-cd

Läuft auf `mgmt`, liest `main` alle drei Minuten und deployt über SSH auf die Zielserver. Dieser Stack wird von Hand gestartet und aktualisiert, doco-cd verwaltet sich nicht selbst.

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `HOSTKEY_FORGEJO` | Öffentliche Hostkeys von `git.zech.co:2222`, eine Zeile je Schlüsseltyp | `ssh-keyscan -p 2222 git.zech.co` |
| `HOSTKEY_APPS_DEV` | Öffentlicher Hostkey von `10.0.40.100` | `ssh-keyscan -t ed25519 10.0.40.100` |
| `id_ed25519` | Privater SSH-Schlüssel unter `/opt/docker/appdata/doco-cd/ssh/` auf `mgmt` | Schritt 1 |

Bei Forgejo müssen alle Schlüsseltypen aus der Ausgabe eingetragen sein. Steht nur `ssh-ed25519` drin, kann doco-cd mit `knownhosts: key mismatch` abbrechen.

## Einrichtung

### 1. Schlüssel auf mgmt erzeugen

Der Schlüssel muss `root` gehören und darf keine Passphrase haben.

```sh
sudo install -d -m 700 /opt/docker/appdata/doco-cd/ssh
sudo ssh-keygen -t ed25519 -N '' -C doco-cd@mgmt -f /opt/docker/appdata/doco-cd/ssh/id_ed25519
sudo cat /opt/docker/appdata/doco-cd/ssh/id_ed25519.pub
```

### 2. Schlüssel in Forgejo eintragen

Im Repository `adrianzech/docker` unter Einstellungen > Deploy-Schlüssel den öffentlichen Schlüssel ohne Schreibrecht hinzufügen.

### 3. Zugang auf apps-dev anlegen

`PUBLIC_KEY` durch die Zeile aus Schritt 1 ersetzen.

```sh
sudo useradd --create-home --shell /bin/sh --groups docker doco-cd
sudo install -d -m 700 -o doco-cd -g doco-cd /home/doco-cd/.ssh
echo 'restrict,command="docker system dial-stdio" PUBLIC_KEY' | sudo tee /home/doco-cd/.ssh/authorized_keys
sudo chown doco-cd:doco-cd /home/doco-cd/.ssh/authorized_keys
sudo chmod 600 /home/doco-cd/.ssh/authorized_keys
```

Der Schlüssel erlaubt nur den Docker-Zugriff und keine Shell. Docker-Zugriff entspricht trotzdem Root-Rechten auf `apps-dev`. Die Firewall muss SSH von `10.0.10.100` nach `10.0.40.100` erlauben.

### 4. Hostkeys eintragen

Auf `mgmt` ausführen und die Fingerprints mit den Servern vergleichen. Die Ausgabe ersetzt die Zeilen mit `HOSTKEY_…` in `compose.yaml`.

```sh
ssh-keyscan -p 2222 git.zech.co
ssh-keyscan -t ed25519 10.0.40.100
```

### 5. Verbindung prüfen und starten

`compose.yaml` nach `/opt/docker/appdata/doco-cd/` auf `mgmt` kopieren. Den Git-Checkout unter `/opt/docker` nicht von Hand ändern, sonst bricht die Komodo-Action ab.

```sh
sudo docker compose -f /opt/docker/appdata/doco-cd/compose.yaml up -d
docker exec doco-cd ssh -T doco-cd@10.0.40.100 docker system dial-stdio </dev/null; echo $?
docker logs -f doco-cd
```

Der zweite Befehl muss `0` ausgeben. Nach einer Änderung an den Hostkeys mit `up -d --force-recreate` starten, denn Compose erkennt solche Änderungen nicht.

## Weitere Server

Für jeden Server einen Hostkey und einen Eintrag wie `context-apps-dev` ergänzen. Der Ordnername unter `contexts/meta/` ist der SHA-256 des Namens:

```sh
printf %s apps-prod | sha256sum
```

Der Socket-Proxy erlaubt nur lesenden Zugriff auf Docker von `mgmt`. Sobald doco-cd auch dort deployt, braucht er zusätzlich Schreibrechte.

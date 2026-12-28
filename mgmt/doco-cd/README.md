# doco-cd

Läuft auf `mgmt`, liest `main` alle drei Minuten und deployt über SSH auf die Zielserver. doco-cd ersetzt sich selbst, sobald sich `compose.yaml` auf `main` ändert. Startet die neue Version nicht, läuft die alte weiter, und der nächste Versuch folgt erst mit dem nächsten Commit.

Der Docker-Zugriff kommt aus `bootstrap/docker-socket-proxy`. Secrets liest doco-cd aus `mgmt/onepassword-connect`. Beide Stacks müssen vor dem ersten Start laufen.

## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `id_ed25519` | Privater SSH-Schlüssel unter `/opt/docker/appdata/doco-cd/ssh/` auf `mgmt` | Schritt 1 |
| `connect-token` | Connect-Token mit Lesezugriff auf den Tresor `Docker` unter `/opt/docker/appdata/doco-cd/` auf `mgmt`, Eigentümer `root`, Modus `600` | 1Password |

Die öffentlichen Hostkeys stehen in `known_hosts`, die Docker-Contexts in `contexts/`. Beide müssen eigene Dateien bleiben: In 0.145.1 fehlen einem Nachfolger Inhalte, die mit `content` direkt in `compose.yaml` stehen ([Fehler 2380](https://github.com/kimdre/doco-cd/issues/2380)). Bei Forgejo müssen alle Schlüsseltypen aus der Ausgabe eingetragen sein. Steht nur `ssh-ed25519` drin, kann doco-cd mit `knownhosts: key mismatch` abbrechen.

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

### 3. Zugang auf jedem Zielserver anlegen

`PUBLIC_KEY` durch die Zeile aus Schritt 1 ersetzen. Datei und Ordner müssen `doco-cd` gehören, sonst lehnt SSH die Anmeldung ab.

```sh
sudo useradd --create-home --shell /bin/sh --groups docker doco-cd
sudo install -d -m 700 -o doco-cd -g doco-cd /home/doco-cd/.ssh
echo 'restrict,command="docker system dial-stdio" PUBLIC_KEY' | sudo tee /home/doco-cd/.ssh/authorized_keys
sudo chown doco-cd:doco-cd /home/doco-cd/.ssh/authorized_keys
sudo chmod 600 /home/doco-cd/.ssh/authorized_keys
sudo stat -c '%U:%G %a %n' /home/doco-cd/.ssh /home/doco-cd/.ssh/authorized_keys
```

Der Schlüssel erlaubt nur den Docker-Zugriff und keine Shell. Docker-Zugriff entspricht trotzdem Root-Rechten auf dem Zielserver. Die Firewall muss SSH von `10.0.10.100` zu `apps-dev` (`10.0.40.100`), `apps-prod` (`10.0.30.100`), `git` (`10.0.30.110`) und `edge` (`10.0.20.100`) erlauben.

### 4. Hostkeys eintragen

Auf `mgmt` ausführen, die Fingerprints mit den Servern vergleichen und die Zeilen in `known_hosts` eintragen.

```sh
ssh-keyscan -p 2222 git.zech.co
ssh-keyscan -t ed25519 10.0.40.100 10.0.30.100 10.0.30.110 10.0.20.100
```

### 5. Starten

Nur beim ersten Start oder nach einem Ausfall nötig. `compose.yaml`, `known_hosts` und den Ordner `contexts` vorher nebeneinander nach `/opt/bootstrap/doco-cd/` auf `mgmt` kopieren.

```sh
docker volume create doco-cd_data
sudo docker compose -f /opt/bootstrap/doco-cd/compose.yaml up -d --wait
```

## Betrieb

Der Containername wechselt bei jedem Update. Deshalb immer über das Projekt gehen und niemals `down -v` verwenden.

```sh
docker compose -p doco-cd ps
docker compose -p doco-cd logs -f
docker compose -p doco-cd exec doco-cd ssh -T doco-cd@10.0.40.100 docker system dial-stdio </dev/null; echo $?
docker compose -p doco-cd exec doco-cd ssh -T doco-cd@10.0.30.100 docker system dial-stdio </dev/null; echo $?
docker compose -p doco-cd exec doco-cd ssh -T doco-cd@10.0.30.110 docker system dial-stdio </dev/null; echo $?
docker compose -p doco-cd exec doco-cd ssh -T doco-cd@10.0.20.100 docker system dial-stdio </dev/null; echo $?
```

## Weitere Server

Für jeden Server einen Hostkey in `known_hosts`, eine Datei wie `contexts/apps-dev.json` und in `compose.yaml` einen Eintrag wie `context-apps-dev` ergänzen. Der Ordnername unter `contexts/meta/` ist der SHA-256 des Namens:

```sh
printf %s apps-dev | sha256sum
```

Erst wenn die SSH-Prüfung `0` ausgibt, den Server in `.doco-cd.yml` zusammen mit dem ersten Stack-Ordner ergänzen. Ist ein Server nicht erreichbar, schlagen nur seine Stacks fehl.

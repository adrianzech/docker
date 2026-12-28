# sabnzbd

## Required values

None. This stack needs no secrets and no variables.

## Download directories

The container runs with UID and GID `1000`. Both directories must be writable for it. The commands change every file inside, so check the paths first.

```sh
sudo chown -R 1000:1000 /mnt/downloads/incomplete /mnt/downloads/complete
sudo find /mnt/downloads/incomplete /mnt/downloads/complete -type d -exec chmod 775 {} \;
sudo find /mnt/downloads/incomplete /mnt/downloads/complete -type f -exec chmod 664 {} \;
```

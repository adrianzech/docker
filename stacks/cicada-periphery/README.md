## Required values

| Variable | Value | Generate |
| --- | --- | --- |
| `CICADA_DEVICE_NAME` | Unique name of the Docker host's Cicada device | — |
| `CICADA_ONBOARDING_KEY` | Onboarding key with access to `komodo/shared/beszel` | Cicada |

After the device has registered, remove the onboarding key from its stack environment. The persisted device key remains in `../../appdata/cicada-periphery/keys`.

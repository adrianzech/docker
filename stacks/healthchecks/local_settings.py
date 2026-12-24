from os import environ
from pathlib import Path

from . import settings as _settings


def _read_secret(variable):
    value = Path(environ[variable]).read_bytes().decode("utf-8")
    if not value:
        raise ValueError(f"{variable} references an empty secret file")
    return value


_settings.MAILERS["default"]["OPTIONS"]["username"] = _read_secret("EMAIL_HOST_USER_FILE")
PUSHOVER_SUBSCRIPTION_URL = _read_secret("PUSHOVER_SUBSCRIPTION_URL_FILE")

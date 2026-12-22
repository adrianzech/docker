#!/bin/sh
set -eu

while [ "$#" -gt 0 ] && [ "$1" != -- ]; do
  name=$1
  shift
  case "$name" in
    ''|[0-9]*|*[!A-Za-z0-9_]*)
      echo 'Invalid secret variable name' >&2
      exit 1
      ;;
  esac
  file_name=${name}_FILE
  path=$(printenv "$file_name" 2>/dev/null) || path=
  if [ -z "$path" ] || [ ! -f "$path" ] || [ ! -r "$path" ] || [ ! -s "$path" ]; then
    printf 'Required secret file unavailable: %s\n' "$file_name" >&2
    exit 1
  fi
  # A sentinel preserves trailing newlines in POSIX shells.
  value=$(cat "$path" && printf '.') || exit 1
  value=${value%.}
  file_size=$(wc -c < "$path")
  value_size=$(printf '%s' "$value" | wc -c)
  if [ "$file_size" -ne "$value_size" ]; then
    printf 'Secret cannot be represented in the environment: %s\n' "$file_name" >&2
    exit 1
  fi
  if [ -z "$value" ]; then
    printf 'Required secret file empty: %s\n' "$file_name" >&2
    exit 1
  fi
  export "$name=$value"
  unset value "$file_name"
done

if [ "$#" -lt 2 ] || [ "$1" != -- ]; then
  echo 'Missing application entrypoint' >&2
  exit 1
fi
shift
exec "$@"

#!/usr/bin/env bash
set -euo pipefail

while [[ $# -gt 0 && $1 != -- ]]; do
  name=$1
  shift
  if [[ ! $name =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]]; then
    echo 'Invalid secret variable name' >&2
    exit 1
  fi
  file_name=${name}_FILE
  path=${!file_name:-}
  if [[ -z $path || ! -f $path || ! -r $path || ! -s $path ]]; then
    printf 'Required secret file unavailable: %s\n' "$file_name" >&2
    exit 1
  fi
  # Bash read preserves whitespace and trailing newlines, unlike command substitution.
  value=
  if IFS= read -r -d '' value < "$path"; then
    printf 'Secret contains a NUL byte: %s\n' "$file_name" >&2
    exit 1
  fi
  if [[ -z $value ]]; then
    printf 'Required secret file empty: %s\n' "$file_name" >&2
    exit 1
  fi
  export "$name=$value"
  unset value "$file_name"
done

if [[ $# -lt 2 || $1 != -- ]]; then
  echo 'Missing application entrypoint' >&2
  exit 1
fi
shift
exec "$@"

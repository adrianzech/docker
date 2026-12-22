#!/bin/sh
set -eu

valid_name() {
  case "$1" in
    ''|[0-9]*|*[!A-Za-z0-9_]*) return 1 ;;
    *) return 0 ;;
  esac
}

render_template() {
  rest=$1
  rendered=
  while [ "${rest#*'{{'}" != "$rest" ]; do
    prefix=${rest%%'{{'*}
    after_open=${rest#*'{{'}
    [ "${after_open#*'}}'}" != "$after_open" ] || return 1
    key=${after_open%%'}}'*}
    rest=${after_open#*'}}'}
    valid_name "$key" || return 1
    case " $loaded " in
      *" $key "*) ;;
      *) return 1 ;;
    esac
    replacement=$(printenv "$key" && printf '.') || return 1
    replacement=${replacement%.}
    replacement=${replacement%?}
    rendered=$rendered$prefix$replacement
  done
  printf '%s.' "$rendered$rest"
}

loaded=
while [ "$#" -gt 0 ] && [ "$1" != -- ]; do
  name=$1
  shift
  if [ "$name" = --expand ]; then
    if [ "$#" -lt 1 ] || ! valid_name "$1"; then
      echo 'Invalid template variable name' >&2
      exit 1
    fi
    name=$1
    shift
    template_name=${name}_TEMPLATE
    template=$(printenv "$template_name") || exit 1
    if ! value=$(render_template "$template"); then
      printf 'Invalid secret template: %s\n' "$template_name" >&2
      exit 1
    fi
    export "$name=${value%.}"
    unset value template "$template_name"
    continue
  fi
  if ! valid_name "$name"; then
    echo 'Invalid secret variable name' >&2
    exit 1
  fi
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
  loaded="$loaded $name"
  unset value "$file_name"
done

if [ "$#" -lt 2 ] || [ "$1" != -- ]; then
  echo 'Missing application entrypoint' >&2
  exit 1
fi
shift
exec "$@"

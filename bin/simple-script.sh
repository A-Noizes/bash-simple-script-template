#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

PROG_NAME="$(basename "$0")"
VERSION="0.1.0"

usage() {
  cat <<'EOF'
Usage: simple-script.sh [options]

Options:
  -h        Show this help message
  -v        Show version
  -n NAME   Greet NAME (default: Welt)
EOF
}

main() {
  local name="Welt"

  # POSIX getopts parsing (short options only)
  while getopts ":hn:v" opt; do
    case "$opt" in
      h)
        usage
        exit 0
        ;;
      v)
        echo "${PROG_NAME} ${VERSION}"
        exit 0
        ;;
      n)
        name="$OPTARG"
        ;;
      \?)
        printf "Unbekannte Option: -%s\n\n" "$OPTARG" >&2
        usage
        exit 2
        ;;
      :)
        printf "Option -%s benötigt ein Argument.\n\n" "$OPTARG" >&2
        usage
        exit 2
        ;;
    esac
  done

  shift $((OPTIND - 1))

  printf "Hallo, %s!\n" "$name"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  main "$@"
fi

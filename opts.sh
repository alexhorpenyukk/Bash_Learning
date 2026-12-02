#!/usr/bin/env bash

usage() {
  cat <<USAGE
Використання: ${0##*/} [-e ENV] [-v] [-h] файл...
  -e ENV   середовище: dev, stage або prod (за замовчуванням dev)
  -v       докладний вивід
  -h       показати цю довідку
USAGE
}

env="${APP_ENV:-dev}"
verbose=0
while getopts ":e:vh" opt; do
case "$opt" in
	e) env="$OPTARG" ;;
	v) verbose=1 ;;
	h) usage; exit 0 ;;
	:) "Option -$OPTARG reqires the value" >&2; usage >&2; exit 2 ;;
	\?) "Unknown option -$OPTARG" >&2; usage >&2; exit 2 ;;
esac
done
shift $((OPTIND - 1))

echo "env=$env verbose=$verbose"
echo "argument: $# [$*]"

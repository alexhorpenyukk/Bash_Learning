#!/usr/bin/env bash

env=dev
verbose=0

while (( $# > 0 )); do
case "$1" in
	-e|--env)     env="${2:?the second argument is required}"; shift 2 ;;
	--env=*)      env="${1##*=}"; shift ;;
	-v|--verbose) verbose=1; shift ;;
	--)           shift; break ;;
	-*)           echo "Wrong option $1" >&2; exit 2 ;;
	*)	      break ;;
esac
done
echo "env=$env verbose=$verbose залишок=[$*]"

#!/bin/sh
set -eu

color_blue=$(printf '\033[1;34m')
color_reset=$(printf '\033[0m')

if [ "$#" -ne 2 ]; then
	printf '%s\n' "usage: $0 TITLE DESCRIPTION" >&2
	exit 2
fi

printf '%s==> %s%s\n' "$color_blue" "$1" "$color_reset"
printf '    %s\n' "$2"

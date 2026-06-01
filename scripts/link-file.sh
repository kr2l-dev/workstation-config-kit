#!/bin/sh
set -eu

color_green=$(printf '\033[1;32m')
color_yellow=$(printf '\033[1;33m')
color_red=$(printf '\033[1;31m')
color_reset=$(printf '\033[0m')

if [ "$#" -ne 2 ]; then
	printf '%s%s%s\n' "$color_red" "usage: $0 SOURCE TARGET" "$color_reset" >&2
	exit 2
fi

source=$1
target=$2
backup=$target.backup

if [ -e "$target" ] || [ -L "$target" ]; then
	if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
		:
	else
		if [ -e "$backup" ] || [ -L "$backup" ]; then
			printf '%s%s%s\n' "$color_red" "$backup already exists" "$color_reset" >&2
			exit 1
		fi
		mv "$target" "$backup"
		printf '%s%s -> %s%s\n' "$color_yellow" "$target" "$backup" "$color_reset"
	fi
fi

ln -sfn "$source" "$target"
printf '%s%s -> %s%s\n' "$color_green" "$target" "$source" "$color_reset"

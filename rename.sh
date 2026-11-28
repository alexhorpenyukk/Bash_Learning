#!/usr/bin/env bash

dir="${1:-.}"
count=0
for path in "$dir"/*; do
	[ -f "$path"] || continue
	name="${path##*/}"
	new="${name,,}"
	new="${new// /_}"
	new="${new/%.jpeg/jpg}"
	[[ "$new" == "$name" ]] && continue
	echo mv -n -- "$path" "$dir/$new"
	count=$((count + 1))
done

echo "will be renamed $count"



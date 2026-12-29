#!/bin/bash

#------------------------#
#--- Tagsetter script ---#
#------------------------#

if [[ $1 == "--help" ]] then
	echo "settags.sh <artist> <album> <year> <path/to/picture>"
else
	echo "$1"
	echo "$2"
	echo "$3"
	echo "$4"
	for current in ./*; do
		if [[ -f "$current" && "$current" == *.mp3 ]]; then
			mid3v2 -D "$current"
			mid3v2 -a "$1" -A "$2" -y "$3" -p "$4" "$current"
		fi
	done

	filenumber=0

	for current in *; do
		if [[ -f "$current" && "$current" == *.mp3 ]]; then
			((filenumber++))
			echo -n "$filenumber."
			echo "$current"
			read -p "Enter title: " title
			read -p "Enter number: " number
			mid3v2 -t "$title" -T "$number" "$current"
		fi
	done
	for current in *; do
		if [[ -f "$current" && "$current" == *.mp3 ]]; then
			mid3v2 -l "$current"
		fi
	done
fi

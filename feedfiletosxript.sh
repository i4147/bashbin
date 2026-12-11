#!/data/data/com.termux/files/usr/bin/bash
while IFS= read -r line; do
	[[ -z "$line" ]] && continue
	srp.sh "$line"
done <"$@"

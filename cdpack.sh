#!/data/data/com.termux/files/usr/bin/bash
for dir in *; do
	[[ -d "$dir" ]] || continue
	(cd -- "$dir" && wheel pack .)
done

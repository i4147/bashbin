#!/data/data/com.termux/files/usr/bin/bash
for archive in *.gz; do
	[[ -f "$archive" ]] || continue
	tar -xvf "$archive" && rm -v -- "$archive"
done

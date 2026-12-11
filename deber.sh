#!/data/data/com.termux/files/usr/bin/bash
for package in *.deb; do
	[[ -f "$package" ]] || continue
	dpkg -i "$package" && rm -v -- "$package"
done

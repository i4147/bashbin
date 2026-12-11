#!/data/data/com.termux/files/usr/bin/bash
apt list --installed 2>/dev/null | grep -v "Listing..." | cut -d'/' -f1 | while read pkg; do
	issues=$(dpkg -V $pkg 2>/dev/null | grep -v " $PREFIX/share/")
	if [ ! -z "$issues" ]; then
		echo "Issues found in: $pkg"
		echo "$issues"
	fi
done

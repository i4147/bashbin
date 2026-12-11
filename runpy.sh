#!/data/data/com.termux/files/usr/bin/bash
find . -type f -name '*.py' -print | while IFS= read -r file; do
	printf 'running %s\n' "$file"
	python -I "$file"
done

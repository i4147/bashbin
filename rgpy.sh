#!/data/data/com.termux/files/usr/bin/bash
# rgpy — ripgrep restricted to top-level *.py files, skipping symlinks
#
# Usage: rgpy [rg-options...] PATTERN [PATH...]
# Examples:
#   rgpy 'def main'
#   rgpy -i 'TODO'
#   rgpy -l 'import requests' src/
#
# Behavior:
#   * Only regular files (no symlinks, no dirs) are searched.
#   * Only files directly in each PATH (no recursion into subdirs).
#   * Only files whose names end in .py are searched.

set -euo pipefail

# Forward user args verbatim; we add our own constraints around them.
exec ripgrep \
	--no-follow \
	--max-depth 1 \
	--glob '*.py' \
	--glob '!.*' \
	--type-add 'py:*.py' \
	--type py \
	"$@"

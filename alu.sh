#!/data/data/com.termux/files/usr/bin/bash
# ---------- fetch ----------
mapfile -t lines < <(apt list --upgradable 2>/dev/null)

# ---------- filter ----------
pkgs=()
for line in "${lines[@]}"; do
	[[ $line == Listing* || -z $line ]] && continue
	name=${line%%/*} # strip "/repo version arch ..."
	[[ -z $name || $name == "$line" ]] && continue
	pkgs+=("$name")
done

# ---------- output ----------
if ((${#pkgs[@]} == 0)); then
	printf 'No upgradable packages.\n'
	return 0 2>/dev/null || exit 0
fi
for name in "${pkgs[@]}"; do
	printf '   - %s\n' "$name"
done

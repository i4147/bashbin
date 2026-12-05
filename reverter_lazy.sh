#!/data/data/com.termux/files/usr/bin/bash
find ~/.local/share/nvim/lazy -maxdepth 1 -mindepth 1 -type d -exec sh -c '
  for d; do
    [ -d "$d/.git" ] || continue
    git -C "$d" checkout -- . && git -C "$d" clean -fd
  done
' sh {} +
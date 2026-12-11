#!/data/data/com.termux/files/usr/bin/bash
shellcheck -f diff "$@" | patch -p1

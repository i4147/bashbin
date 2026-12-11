#!/data/data/com.termux/files/usr/bin/bash
apt search "$@" | grep -E "^[a-zA-Z0-9]" | cut -d"/" -f1

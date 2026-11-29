#!/data/data/com.termux/files/usr/bin/bash
setopt SH_WORD_SPLIT GLOB_SUBST
unsetopt NOMATCH
xz -z -e -12 --threads=4 -v "$@"

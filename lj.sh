#!/data/data/com.termux/files/usr/bin/bash
setopt SH_WORD_SPLIT GLOB_SUBST
unsetopt NOMATCH
ls --color=always -la | awk '{printf "%-20s %-10s\n", $5, $9}'

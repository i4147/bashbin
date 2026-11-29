#!/data/data/com.termux/files/usr/bin/bash
setopt SH_WORD_SPLIT GLOB_SUBST
unsetopt NOMATCH
termux-clipboard-set "nvim --headless -c 'Lazy sync' -c qall"

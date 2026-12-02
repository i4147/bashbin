#!/data/data/com.termux/files/usr/bin/zsh
setopt SH_WORD_SPLIT GLOB_SUBST
unsetopt NOMATCH
zstd --rm --ultra -9 --progress --format=zstd "$@"

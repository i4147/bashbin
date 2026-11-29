#!/data/data/com.termux/files/usr/bin/bash
setopt SH_WORD_SPLIT GLOB_SUBST
unsetopt NOMATCH
exec /usr/bin/hunspell.sh -p "$HOME/.personal_dict" "$@"

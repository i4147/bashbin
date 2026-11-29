#!/data/data/com.termux/files/usr/bin/bash
setopt SH_WORD_SPLIT GLOB_SUBST
unsetopt NOMATCH
pip install --no-deps --no-dependencies --force-reinstall "$@"

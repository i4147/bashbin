#!/data/data/com.termux/files/usr/bin/zsh
setopt SH_WORD_SPLIT GLOB_SUBST
unsetopt NOMATCH
echo "$PYTHONNOUSERSITE"
unset PYTHONNOUSERSITE
python -c 'import site; print(site.ENABLE_USER_SITE, site.getusersitepackages())'

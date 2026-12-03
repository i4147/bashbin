#!/data/data/com.termux/files/usr/bin/zsh
setopt SH_WORD_SPLIT GLOB_SUBST
unsetopt NOMATCH
exec #!/data/data/com.termux/files/usr/bin/hunspell -p "$HOME/.personal_dict" "$@"
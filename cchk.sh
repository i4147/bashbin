#!/data/data/com.termux/files/usr/bin/bash
setopt SH_WORD_SPLIT GLOB_SUBST
unsetopt NOMATCH
cppcheck - -force - -enable = information - -checkers - report = report.txt

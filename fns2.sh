#!/data/data/com.termux/files/usr/bin/bash
fd -t f -x sh -c 'file "$1" | rg -q "ELF" && file "$1"' sh {} | rg 'not stripped'

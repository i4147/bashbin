#!/data/data/com.termux/files/usr/bin/zsh
parallel -j4 'cd -- "{}" && annot --strip .' ::: */
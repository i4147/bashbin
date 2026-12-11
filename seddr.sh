#!/data/data/com.termux/files/usr/bin/bash
:
find . -type f -exec sed -i 's/"$1"/"$2"/g' {} +

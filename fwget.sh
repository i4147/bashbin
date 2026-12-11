#!/data/data/com.termux/files/usr/bin/bash
cat urls.txt | xargs -P 8 -n 1 wget

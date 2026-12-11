#!/data/data/com.termux/files/usr/bin/bash
parallel --gnu -j-2 --eta brotli ::: "$@"

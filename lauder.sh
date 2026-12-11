#!/data/data/com.termux/files/usr/bin/bash
FNAME="$@"
ffmpeg -i "$FNAME" -af "volume=2.0" "${FNAME}_1.mp4"

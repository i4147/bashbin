#!/data/data/com.termux/files/usr/bin/bash
git log --after="2023-12-31" --reverse --format="%H" | head -n 1

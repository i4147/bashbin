#!/data/data/com.termux/files/usr/bin/bash
git log -S 100000 --all -p -- '*.bin'
git diff HEAD~10 HEAD --stat

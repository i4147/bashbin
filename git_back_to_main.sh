#!/data/data/com.termux/files/usr/bin/bash
git switch -c temp-branch
git switch main
git merge temp-branch
git branch -d temp-branch

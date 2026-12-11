#!/data/data/com.termux/files/usr/bin/bash
git rm -r --cached .github/
echo ".github/" >>.gitignore
git add .gitignore

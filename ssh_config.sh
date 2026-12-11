#!/data/data/com.termux/files/usr/bin/bash
ssh-keygen -t ed25519 -C "your_email@example.com"
cat ~/.ssh/id_ed25519.pub
gh repo clone git@github.com:dpetka2001/dotfiles.git

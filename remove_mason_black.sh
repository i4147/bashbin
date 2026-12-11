#!/data/data/com.termux/files/usr/bin/bash
nvim --headless -c "lua require('mason').setup()" -c "MasonUninstall black" -c qall

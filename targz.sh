#!/data/data/com.termux/files/usr/bin/bash
folder="$(basename "$PWD")"
tar -cf - . | gzip >"../${folder}.tar.gz"
rm -rf ./*

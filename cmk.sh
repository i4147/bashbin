#!/data/data/com.termux/files/usr/bin/bash
cmake -S . -B build -G Ninja
cmake --build build

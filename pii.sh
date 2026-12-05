#!/data/data/com.termux/files/usr/bin/bash


python -m pip install --no-deps --force-reinstall --no-compile --verbose "$@" -i https://mirror-pypi.runflare.com "$@"

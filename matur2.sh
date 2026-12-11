#!/data/data/com.termux/files/usr/bin/bash
export MATURIN_PEP517_ARGS="--target armv7-linux-androideabi"
python -m maturin build --release -v --target armv7-linux-androideabi

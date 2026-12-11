#!/data/data/com.termux/files/usr/bin/bash
python -m maturin build \
	--target armv7-linux-androideabi \
	--no-default-features \
	--strip \
	--release \
	--interpreter python3.14 \
	--verbose

#!/data/data/com.termux/files/usr/bin/bash
dpkg -S $PREFIX/bin/build* 2>/dev/null
grep -r "bin/build" $PREFIX/var/lib/dpkg/info/*.list

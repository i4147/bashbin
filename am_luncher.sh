#!/data/data/com.termux/files/usr/bin/bash
base=/system
export CLASSPATH=$base/framework/am.jar
exec am $base/bin com.android.commands.am.Am "$@"

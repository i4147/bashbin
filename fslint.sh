#!/data/data/com.termux/files/usr/bin/bash
setopt SH_WORD_SPLIT GLOB_SUBST
unsetopt NOMATCH
script_dir=$(dirname "$0")
script_dir=$(readlink -f "$script_dir")
. "$script_dir"/supprt/fslver.sh
Usage() {
	ProgName=$(basename "$0")
	echo "File system lint.
A collection of utilities to find lint on a filesystem.
To get more info on each utility run 'util --help'.
findup.sh -- find DUPlicate files
findnl.sh -- find Name Lint (problems with filenames)
findu8.sh -- find filenames with invalid utf8 encoding
findbl.sh -- find Bad Links (various problems with symlinks)
findsn.sh -- find Same Name (problems with clashing names)
finded.sh -- find Empty Directories
findid.sh -- find files with dead user IDs
findns.sh -- find Non Stripped executables
findrs.sh -- find Redundant Whitespace in files
findtf.sh -- find Temporary Files
findul.sh -- find possibly Unused Libraries
zipdir.sh -- Reclaim wasted space in ext2 directory entries"
	exit
}
for arg; do
	case "$arg" in
	-h | --help | -help)
		Usage
		;;
	-v | --version)
		Version
		;;
	esac
done
echo "-----------------------------------file name lint"
"$script_dir"/findnl.sh "$@"
echo "-------------------------------Invalid utf8 names"
"$script_dir"/findu8.sh "$@"
echo "-----------------------------------file case lint"
"$script_dir"/findsn.sh -c "$@"
echo "----------------------------------DUPlicate files"
"$script_dir"/findup.sh "$@"
echo "-----------------------------------Dangling links"
"$script_dir"/findbl.sh "$@"
echo "--------------------redundant characters in links"
"$script_dir"/findbl.sh -n "$@"
echo "------------------------------------suspect links"
"$script_dir"/findbl.sh -s "$@"
echo "--------------------------------Empty Directories"
"$script_dir"/finded.sh "$@"
echo "----------------------------------Temporary Files"
"$script_dir"/findtf.sh "$@"
echo "----------------------duplicate/conflicting Names"
if [ "$1" = "/" ]; then
	"$script_dir"/findsn.sh
else
	"$script_dir"/findsn.sh "$@"
fi
echo "------------------------------------------Bad ids"
"$script_dir"/findid.sh "$@"
echo "-------------------------Non Stripped executables"
if [ "$1" = "/" ]; then
	"$script_dir"/findns.sh
else
	"$script_dir"/findns.sh "$@"
fi

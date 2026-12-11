#!/data/data/com.termux/files/usr/bin/bash
ls -lLa $1 | grep '^[^cbt]' | (while read p x u g s m d y n; do echo "$n       $s   $m $d $y"; done)

#!/data/data/com.termux/files/usr/bin/bash
parallel -j4 'cd -- "{}" && annot --strip .' ::: */

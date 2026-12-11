#!/data/data/com.termux/files/usr/bin/bash
echo "building ext module"
python setup.py build_ext --inplace
echo "done"

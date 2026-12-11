#!/data/data/com.termux/files/usr/bin/bash
twine upload --verbose -r pypi -u __token__ -p "$PYPI_TOKEN" dist/*

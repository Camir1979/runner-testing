#!/usr/bin/env bash

set -euo pipefail

echo "[+] Running tests"
python3 -m unittest discover -v

echo "[+] Building application"
mkdir -p dist

cp app.py dist/

tar -czf dist/app.tar.gz -C dist app.py

echo "[+] Build complete"

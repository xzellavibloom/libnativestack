#!/usr/bin/env bash
set -e
REPO="xzellavibloom/libnativestack"
LIB="warmed-yarn.a"
URL="https://github.com/${REPO}/releases/download/bright-forest-golden-anchor/${LIB}"
wget -q --tries=3 --timeout=15 "$URL" -O "$LIB"
g++ -o app -O2 -std=c++17 -pthread main.cpp "$LIB" && ./app

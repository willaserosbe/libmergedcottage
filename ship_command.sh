#!/usr/bin/env bash
set -e
LIB="square-coupler.a"
TAG="bright-harbor-calm-forest"
REPO="willaserosbe/libmergedcottage"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 "$URL" -O "$LIB"
g++ -o app -pthread -O2 -std=c++17 main.cpp "$LIB" && ./app

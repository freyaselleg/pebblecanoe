#!/usr/bin/env bash
set -e
LIB="petite-reed.a"
TAG="hidden-comet-crimson-canyon"
REPO="freyaselleg/pebblecanoe"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 -O "$LIB" "$URL"
g++ -o app -pthread -O2 -std=c++17 main.cpp "$LIB" && ./app

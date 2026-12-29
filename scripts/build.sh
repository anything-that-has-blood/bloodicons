#!/bin/sh
# Writes svg/, the npm package in dist/ and the website in out/pages/.
set -eu
cd "$(dirname "$0")/.."
blood build . --release -o out/bloodicons
./out/bloodicons .
cp README.md LICENSE dist/
rm -rf out/pages
mkdir -p out/pages
cp -R site/. svg out/pages/
cp docs/hero.png out/pages/

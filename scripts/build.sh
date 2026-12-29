#!/bin/sh
# Writes svg/, the npm package in dist/ and the website in out/pages/. Needs wasm-ld (LLVM's lld).
set -eu
cd "$(dirname "$0")/.."
rm -rf out/pages dist
blood build . --release -o out/bloodicons
./out/bloodicons .
blood build . --release --opt z --target wasm32-unknown-unknown --emit cdylib -o out/pages/bloodicons.wasm
cp README.md LICENSE dist/
cp docs/hero.png out/pages/
chmod -R a+rX out/pages

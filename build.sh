#!/bin/sh
# game.js / game.wasm を再生成する。Emscripten (em++) が必要。
set -eu
cd "$(dirname "$0")"
em++ -std=gnu++98 -fpermissive -Wno-everything -O3 src/main.cpp -o game.js \
  -sWASM=1 \
  "-sEXPORTED_FUNCTIONS=['_malloc','_free']" \
  "-sEXPORTED_RUNTIME_METHODS=['ccall','cwrap','HEAP32']" \
  -sALLOW_MEMORY_GROWTH=1 \
  --no-entry
echo "built game.js / game.wasm with $(em++ --version | head -1)"

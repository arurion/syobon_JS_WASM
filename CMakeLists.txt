cmake_minimum_required(VERSION 3.10)
project(ShobonWASM)

# Emscripten前提: emcmake cmake -B build && cmake --build build
# （素のcmakeではホスト向け構成になる。emccではなくem++でリンクする）
if(NOT EMSCRIPTEN)
  message(WARNING "Emscripten toolchain not detected. Use: emcmake cmake -B build")
endif()

add_executable(game src/main.cpp)
set_target_properties(game PROPERTIES SUFFIX ".js")

target_compile_options(game PRIVATE
    "-std=gnu++98"      # 2007年当時のC++98標準を使用する
    "-fpermissive"      # 昔のルーズな文法（型の暗黙変換など）をエラーではなく「警告」で許容する
    "-Wno-everything"   # 大量に出る「警告」を全部ミュートして、本当の「エラー」だけを表示させる
)

# JSから呼ぶ関数は src/main.cpp の EMSCRIPTEN_KEEPALIVE でエクスポートされる
target_link_options(game PRIVATE
    "-O3"
    "-sWASM=1"
    "-sEXPORTED_FUNCTIONS=['_malloc','_free']"
    "-sEXPORTED_RUNTIME_METHODS=['ccall','cwrap','HEAP32']"
    "-sALLOW_MEMORY_GROWTH=1"
    "--no-entry"
)

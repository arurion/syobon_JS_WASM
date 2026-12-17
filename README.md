https://arurion.github.io/syobon_JS_WASM/  

しょぼんのアクション(Syobon no action/Syobon action/Cat Mario)をJS+WASMに移植します  
本家のソースコードなどに含まれていたものを使っています  

移植するうえで使用したモデルはGeminiとMuseです  

ちなみに部分的に改変が含まれています  
例えば、DxLibに依存していた部分などやエンドロール(内容)です  

本家のREADMEはりーどみー.txtにあるよ  

原作著作者：ちく  

I am porting Syobon no Action (Syobon action/Cat Mario) to JS+WASM.  
I am using assets and code from the original source.  

The models I used for this porting project are Gemini and Muse.  

Note that I have made some modifications to the original.  
For example, the parts that depended on DxLib and the ending credits (content).  

The original README is in "りーどみー_en.txt".  
I had Gemini translate the "readme.txt" file into other languages on its own.  
※The games are not translated at all, so plesae be careful.  

Original author: tiku（ちく）  

쇼본의 액션(Syobon no action/Syobon action/Cat Mario)을 JS+WASM으로 이식합니다.  
원작의 소스 코드 등에 포함되어 있던 것들을 사용하고 있습니다.  

이식하는 과정에서 사용한 모델은 Gemini와 Muse입니다.  

참고로 일부분에 개조된 내용이 포함되어 있습니다.  
예를 들면 DxLib에 의존하고 있던 부분이나 엔드롤(내용) 등입니다.  

원조 README는 りーどみー_ko.txt에 있어.  
"readme.txt"의 타 언어 번역은 Gemini에게 알아서 시켰어요.  
※게임은 전혀 번역 안 했으니까 주의해주세ㅛㅇ  

원작 저작자: 치쿠（ちく）  



## 出典と改変範囲 / Source and modifications

原作者：ちく（tiku）。原作配布ページのアーカイブ経由で原作ソース（`Main.cpp` / `loadg.cpp`、ver0.80期）を参照しました。原作readmeの条件「ご自由に改造なさって下さい。ただ、そのままのソースを配布するのはご遠慮下さい」に従い、原作ソース自体はこのリポジトリに同梱していません。

改変範囲: DxLib依存部分（描画・入力・音声）をCanvas/WebAudioとgetter経由のJS描画に置換、メッセージ待機の非同期化、ゲームパッド対応、エンドロールへの移植クレジット追加。ゲームロジック・ステージデータ・セリフは原作に準拠しています（「Prece Enter Key」等の原作表記もそのままです）。

Original author: tiku（ちく）. The original source was referenced via an archive of the original distribution page. Per the original readme ("feel free to modify; please refrain from redistributing the source as-is"), the original source itself is not included in this repository. Modifications: DxLib parts (rendering/input/audio) replaced with Canvas/WebAudio and JS-side rendering via getters, asynchronous message waiting, gamepad support, and port credits in the ending roll.

## ビルド / Build

Emscriptenが必要です（`emcc`ではなく`em++`でリンクします）。

```sh
./build.sh
# または CMake:
emcmake cmake -B build && cmake --build build
```

`game.js` / `game.wasm` は生成物です。現在の同梱物は Emscripten 7.0.5 で生成しました。

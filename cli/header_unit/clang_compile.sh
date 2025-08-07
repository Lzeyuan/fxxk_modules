mkdir -p gcm.cache/clang
mkdir -p build/clang

echo "build hello_print"
clang++ -std=c++23 -stdlib=libc++ \
  -Wno-pragma-system-header-outside-header \
  -x c++-system-header --precompile print -o gcm.cache/clang/print.pcm
clang++ -std=c++23 -stdlib=libc++ \
  -Wno-experimental-header-units \
  -fmodule-file=gcm.cache/clang/print.pcm \
  hello_print.cpp -o build/clang/hello_print

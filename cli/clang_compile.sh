mkdir -p gcm.cache/clang
mkdir -p build/clang

clang++ -std=c++23 -stdlib=libc++ \
  -Wno-reserved-module-identifier \
  -Wno-pragma-system-header-outside-header \
  --precompile /usr/share/libc++/v1/std.cppm -o gcm.cache/clang/std.pcm 
clang++ -std=c++23 -stdlib=libc++ \
  -fprebuilt-module-path=gcm.cache/clang \
  hello_std.cpp -o build/clang/hello_std

clang++ -std=c++23 -stdlib=libc++ \
  -Wno-pragma-system-header-outside-header \
  -x c++-system-header --precompile print -o gcm.cache/clang/print.pcm
clang++ -std=c++23 -stdlib=libc++ \
  -Wno-experimental-header-units \
  -fmodule-file=gcm.cache/clang/print.pcm \
  hello_print.cpp -o build/clang/hello_print

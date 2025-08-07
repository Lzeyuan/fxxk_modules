echo "===== clang build hello_print ====="
mkdir -p gcm.cache/clang
mkdir -p build/clang

clang++ -std=c++23 -stdlib=libc++ \
  -Wno-reserved-module-identifier \
  -Wno-pragma-system-header-outside-header \
  --precompile /usr/share/libc++/v1/std.cppm -o gcm.cache/clang/std.pcm 
clang++ -std=c++23 -stdlib=libc++ \
  -fprebuilt-module-path=gcm.cache/clang \
  hello_std.cpp -o build/clang/hello_std
echo "===== clang done ====="

echo "===== gcc build hello_print ====="
mkdir -p build/gcc

g++ -std=c++23 -fmodules -fsearch-include-path -fmodule-only -c bits/std.cc
g++ -std=c++23 -fmodules hello_std.cpp -o build/gcc/hello_std
echo "===== gcc done ====="
echo "===== clang build hello_print ====="
mkdir -p gcm.cache/clang
mkdir -p build/clang

clang++ -std=c++23 -stdlib=libc++ \
  -Wno-pragma-system-header-outside-header \
  -x c++-system-header --precompile print -o gcm.cache/clang/print.pcm
clang++ -std=c++23 -stdlib=libc++ \
  -Wno-experimental-header-units \
  -fmodule-file=gcm.cache/clang/print.pcm \
  hello_print.cpp -o build/clang/hello_print
echo "===== clang done ====="

echo "===== gcc build hello_print ====="
mkdir -p build/gcc

g++ -std=c++23 -fmodules -x c++-system-header print
g++ -std=c++23 -fmodules hello_print.cpp -o build/gcc/hello_print
echo "===== gcc done ====="
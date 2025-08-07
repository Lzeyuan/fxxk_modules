echo "===== clang build hello_print ====="
mkdir -p gcm.cache/clang
mkdir -p build/clang

clang++ -std=c++23 -stdlib=libc++ \
  -Wno-reserved-module-identifier \
  -Wno-pragma-system-header-outside-header \
  --precompile /usr/share/libc++/v1/std.cppm -o gcm.cache/clang/std.pcm 

clang++ -std=c++23 -stdlib=libc++ \
  --precompile my_module.cppm -o gcm.cache/clang/my_module.pcm

clang++ -std=c++23 -stdlib=libc++ \
  -fprebuilt-module-path=gcm.cache/clang \
  -fmodule-file=MyModule=gcm.cache/clang/my_module.pcm \
  main.cpp my_module.cpp -o build/clang/main
echo "===== clang done ====="

echo "===== gcc build hello_print ====="
mkdir -p build/gcc

g++ -std=c++23 -fmodules -fsearch-include-path -fmodule-only -c bits/std.cc
g++ -std=c++23 -fmodules my_module.cppm my_module.cpp main.cpp -o build/gcc/main
echo "===== gcc done ====="
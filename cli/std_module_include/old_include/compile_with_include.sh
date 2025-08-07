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
  main_mix.cpp my_module.cpp -o build/clang/main_mix
echo "===== clang done ====="

# 保报错巨多
echo "===== gcc build hello_print ====="
mkdir -p build/gcc

g++ -std=c++23 -fmodules -fsearch-include-path -fmodule-only -c bits/std.cc
g++ -std=c++23 -fmodules main_mix.cpp my_module.cpp my_module.cppm -o build/gcc/main_mix
echo "===== gcc done ====="
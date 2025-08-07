echo "===== clang build hello_print ====="
echo "expect: compile error"
mkdir -p gcm.cache/clang
mkdir -p build/clang

clang++ -std=c++23 -stdlib=libc++ \
  -Wno-reserved-module-identifier \
  -Wno-pragma-system-header-outside-header \
  --precompile /usr/share/libc++/v1/std.cppm -o gcm.cache/clang/std.pcm

clang++ -std=c++23 -stdlib=libc++ \
  -Wno-pragma-system-header-outside-header \
  -x c++-system-header --precompile iostream -o gcm.cache/clang/iostream.pcm

clang++ -std=c++23 -stdlib=libc++ \
  -fmodule-file=gcm.cache/clang/iostream.pcm \
  --precompile my_module_with_header_unit.cppm -o gcm.cache/clang/my_module_with_header_unit.pcm

clang++ -std=c++23 -stdlib=libc++ \
  -fprebuilt-module-path=gcm.cache/clang \
  -fmodule-file=MyModuleWithHeaderUnit=gcm.cache/clang/my_module_with_header_unit.pcm \
  main_with_header_unit.cpp -o build/clang/main_with_header_unit
echo "===== clang done ====="

echo "===== gcc build hello_print ====="
mkdir -p build/gcc

g++ -std=c++23 -fmodules -fsearch-include-path -fmodule-only -c bits/std.cc
g++ -std=c++23 -fmodules -x c++-system-header iostream
g++ -std=c++23 -fmodules main_with_header_unit.cpp my_module_with_header_unit.cppm -o build/gcc/main_with_header_unit
echo "===== gcc done ====="
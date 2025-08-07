mkdir -p build/gcc

echo "build hello_std"
g++ -std=c++23 -fmodules -fsearch-include-path -fmodule-only -c bits/std.cc
g++ -std=c++23 -fmodules hello_std.cpp -o build/gcc/hello_std

echo "build hello_print"
g++ -std=c++23 -fmodules -x c++-system-header print
g++ -std=c++23 -fmodules hello_print.cpp -o build/gcc/hello_print

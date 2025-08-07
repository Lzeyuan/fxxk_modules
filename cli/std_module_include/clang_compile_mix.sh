clang++ -std=c++23 -stdlib=libc++ \
  -fmodule-file=std=std.pcm \
  -fmodule-file=MyModule=my_module.pcm \
  -fprebuilt-module-path=. \
  main_mix.cpp std.pcm my_module.pcm -o main_mix
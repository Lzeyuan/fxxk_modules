# STD Module
目前使用了 `import std` 后，不要 `import 标准库`，也不要 `include 标准库`。
详见 `std_module_include` 里的例子，名字可能有点乱，这里说明下：
- `custom_bmi`：正常使用自定义模块编译
- `header_unit_with_std_module`：使用 `header unit` 和 `import std`
- `old_include`：使用 `include` 和 `import std`

编译各自目录的详见shell脚本。编译器版本：gcc 15, clang 20
module;

// 使用了 import std, bmi 里也不能include
// #include <iostream>

export module MyModule;

export namespace my_module {
void addAndPrint(int a, int b);
}  // namespace my_module
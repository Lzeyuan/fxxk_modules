module;

#include <iostream>  // 在这里包含传统头文件

module MyModule;

namespace my_module {
void addAndPrint(int a, int b) {
  int ret = a + b;
  std::cout << "[MyModule] addAndPrint = " << ret << std::endl;
}
}  // namespace my_module
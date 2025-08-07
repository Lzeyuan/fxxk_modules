import std;
import MyModule;

#include "utils.h"

int main() {
  std::println("[使用模块] hello world!");
  my_module::addAndPrint(1, 2);
  std::println("[使用旧版本cpp头文件] hello world!");
  utils::multipleAndPrint(1, 2);
  return 0;
}
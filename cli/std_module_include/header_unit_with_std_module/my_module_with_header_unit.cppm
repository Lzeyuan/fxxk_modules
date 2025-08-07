export module MyModuleWithHeaderUnit;

import <iostream>;

export namespace my_module_with_header_unit {
void addAndPrint(int a, int b) {
  int ret = a + b;
  std::cout << "[MyModule] addAndPrint = " << ret << std::endl;
}
}  // namespace my_module_with_header_unit
import std;
import MyModuleWithHeaderUnit;

int main() {
  std::println("[使用模块] hello world! {}", 10086);
  my_module_with_header_unit::addAndPrint(1, 2);
  return 0;
}
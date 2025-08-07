// a.cppm
module;

#include <print>
#include <expected>

export module MyModule;
export namespace my_module
{
  std::expected<int, std::string> divide(int a, int b)
  {
    if (b == 0)
    {
      return std::unexpected("Divide by zero!");
    }
    return a / b;
  }

  void printMessage()
  {
    std::println("The hidden value is {}", 42);
  }
}
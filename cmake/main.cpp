// main.cpp
#include <string>
#include <print>
#include <expected>

import MyModule;

int main()
{
    // auto result = my_module::divide(12, 6)
    //                   .transform([](int result)
    //                              { return result * 2; })
    //                   .or_else([](const std::string &error)
    //                            { return std::expected<int, std::string>{0}; });
    auto result = my_module::divide(12, 0);
    if (result)
    {
        std::println("result = {}", *result);
    }
    else
    {
        std::println("result = {}", result.error());
    }
    my_module::printMessage();
}
#pragma once
#ifndef UTILS_H_
#define UTILS_H_

#include <iostream>

namespace utils {
inline void multipleAndPrint(int a, int b) {
  int ret = a * b;
  std::cout << "mulAndPrint = " << ret << std::endl;
}
}  // namespace utils
#endif  // UTILS_H_
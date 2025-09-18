#include "utils.h"
#include <iostream>

namespace utils {
    void print_message(const std::string& msg) {
        std::cout << "Utils message: " << msg << std::endl;
    }
}
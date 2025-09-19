#include <iostream>
#include <cassert>
#include "utils.h"

int main() {
    // Simple test to verify the function doesn't crash
    utils::printMessage("Test message");
    std::cout << "All tests passed!" << std::endl;
    return 0;
}
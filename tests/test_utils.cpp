#include <iostream>
#include <cassert>
#include "../include/utils.h"

int main() {
    // Test the square function
    assert(square(0) == 0);
    assert(square(1) == 1);
    assert(square(5) == 25);
    assert(square(-3) == 9);
    
    std::cout << "All tests passed!" << std::endl;
    return 0;
}
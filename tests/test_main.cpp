#include <iostream>

int test_function() {
    // Simple test that always passes
    return 0;
}

int main() {
    int result = test_function();
    if (result == 0) {
        std::cout << "Test passed!" << std::endl;
        return 0;
    } else {
        std::cout << "Test failed!" << std::endl;
        return 1;
    }
}
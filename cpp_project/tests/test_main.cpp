#include <iostream>
#include <cassert>
#include "../src/hello_world.h"

void test_get_greeting() {
    HelloWorld hw;
    std::string greeting = hw.get_greeting();
    assert(greeting == "Hello, World!");
    std::cout << "Test passed: get_greeting() returns correct value" << std::endl;
}

int main() {
    test_get_greeting();
    std::cout << "All tests passed!" << std::endl;
    return 0;
}
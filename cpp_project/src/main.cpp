#include <iostream>
#include "hello_world.h"

int main() {
    HelloWorld hw;
    std::cout << hw.get_greeting() << std::endl;
    return 0;
}
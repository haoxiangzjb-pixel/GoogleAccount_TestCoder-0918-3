#include <iostream>
#include <utility> // Required for std::swap (though we are defining our own)

// Template function to swap two variables of the same type
template<typename T>
void my_swap(T& a, T& b) {
    T temp = std::move(a); // Use move semantics for efficiency, especially for objects
    a = std::move(b);
    b = std::move(temp);
}

int main() {
    // Example usage with integers
    int x = 10;
    int y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    my_swap(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;

    // Example usage with doubles
    double p = 5.5;
    double q = 3.3;
    std::cout << "Before swap: p = " << p << ", q = " << q << std::endl;
    my_swap(p, q);
    std::cout << "After swap: p = " << p << ", q = " << q << std::endl;

    // Example usage with strings
    std::string s1 = "Hello";
    std::string s2 = "World";
    std::cout << "Before swap: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    my_swap(s1, s2);
    std::cout << "After swap: s1 = " << s1 << ", s2 = " << s2 << std::endl;

    return 0;
}
#include <iostream>
#include <utility> // for std::swap

// Template function to swap two variables
template<typename T>
void my_swap(T& a, T& b) {
    T temp = std::move(a);
    a = std::move(b);
    b = temp;
}

// Alternative implementation using std::swap
template<typename T>
void swap_with_std(T& a, T& b) {
    std::swap(a, b);
}

// Example usage
int main() {
    int x = 5, y = 10;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    my_swap(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    
    my_swap(a, b);
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    
    return 0;
}
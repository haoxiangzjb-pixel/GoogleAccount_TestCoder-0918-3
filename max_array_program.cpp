#include <iostream>
#include <algorithm>
#include <vector>

int main() {
    // Define an example array
    std::vector<int> arr = {3, 7, 2, 9, 1, 5, 8};

    // Find the maximum element in the array
    int max_val = *std::max_element(arr.begin(), arr.end());

    // Output the maximum value
    std::cout << "Maximum value in the array: " << max_val << std::endl;

    return 0;
}
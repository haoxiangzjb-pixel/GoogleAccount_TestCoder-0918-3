#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

// Function to generate a random filename
std::string generateRandomFilename() {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1000, 9999);
    
    // Create a filename with a random number
    return "max_result_" + std::to_string(dis(gen)) + ".txt";
}

int main() {
    // Initialize an example array
    std::vector<int> arr = {15, 48, 23, 92, 67, 11, 84, 5, 33, 77};
    
    // Print the original array
    std::cout << "Array elements: ";
    for (int num : arr) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    // Find the maximum element
    int max_element = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Maximum element in the array: " << max_element << std::endl;
    
    // Generate a random filename
    std::string filename = generateRandomFilename();
    
    // Save the maximum element to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << max_element;
        file.close();
        std::cout << "Maximum element saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return 1;
    }
    
    return 0;
}
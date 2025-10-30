#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

// Function to generate a random filename
std::string generateRandomFilename() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string filename = "output_";
    
    // Use time as seed for random number generator
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    // Generate 10 random characters for the filename
    for (int i = 0; i < 10; ++i) {
        filename += charset[dis(gen)];
    }
    
    filename += ".txt";
    return filename;
}

int main() {
    int n;
    std::cout << "Enter the size of the array: ";
    std::cin >> n;
    
    if (n <= 0) {
        std::cerr << "Array size must be positive!" << std::endl;
        return 1;
    }
    
    std::vector<int> arr(n);
    std::cout << "Enter " << n << " numbers:" << std::endl;
    for (int i = 0; i < n; ++i) {
        std::cin >> arr[i];
    }
    
    // Find the maximum element
    int maxElement = *std::max_element(arr.begin(), arr.end());
    
    // Generate a random filename
    std::string filename = generateRandomFilename();
    
    // Write the maximum element to the file
    std::ofstream outFile(filename);
    if (outFile.is_open()) {
        outFile << "Maximum number in the array: " << maxElement << std::endl;
        outFile.close();
        std::cout << "Maximum number " << maxElement << " saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file for writing!" << std::endl;
        return 1;
    }
    
    return 0;
}
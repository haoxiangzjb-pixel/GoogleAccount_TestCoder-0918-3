#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::stringstream ss;
    ss << "swap_output_" << dis(gen) << extension;
    return ss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapResult(T& a, T& b, const std::string& description = "") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 打开文件并写入结果
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Result:\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Value A: " << a << "\n";
        file << "Value B: " << b << "\n";
        file.close();
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 非修改版本：保存当前值到随机文件但不交换
template<typename T>
void saveValues(T a, T b, const std::string& description = "") {
    std::string filename = generateRandomFileName(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Current Values:\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Value A: " << a << "\n";
        file << "Value B: " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

int main() {
    // 示例1：交换两个整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    saveValues(x, y, "Before swap integers");
    saveSwapResult(x, y, "After swap integers");
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 示例2：交换两个浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    saveValues(a, b, "Before swap doubles");
    saveSwapResult(a, b, "After swap doubles");
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 示例3：交换两个字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    saveValues(str1, str2, "Before swap strings");
    saveSwapResult(str1, str2, "After swap strings");
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}
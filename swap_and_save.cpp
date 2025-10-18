#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

/**
 * C++模板函数：交换两个变量的值
 * 
 * 功能：
 * 1. 使用模板函数实现通用的变量交换功能
 * 2. 生成随机文件名保存交换后的值
 * 3. 支持任意数据类型（int, double, string等）
 * 4. 提供两个版本：默认.txt扩展名和自定义扩展名
 */

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;  // 随机数生成器种子
    std::mt19937 gen(rd()); // 使用梅森旋转算法的随机数生成器
    std::uniform_int_distribution<> dis(0, 999999); // 生成0-999999之间的随机数
    
    std::ostringstream oss;
    oss << "random_file_" << dis(gen) << extension;
    return oss.str();
}

// 模板函数：交换两个变量并将它们的值保存到随机命名的文件中（默认.txt扩展名）
template<typename T>
void swapAndSaveToFile(T& a, T& b) {
    // 交换值
    swap(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 将交换后的值保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

// 模板函数重载：交换两个变量并将它们的值保存到随机命名的文件中（自定义扩展名）
template<typename T>
void swapAndSaveToFile(T& a, T& b, const std::string& extension) {
    // 交换值
    swap(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(extension);
    
    // 将交换后的值保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap (int): x = " << x << ", y = " << y << std::endl;
    swapAndSaveToFile(x, y);
    std::cout << "After swap (int): x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap (double): a = " << a << ", b = " << b << std::endl;
    swapAndSaveToFile(a, b, ".data");
    std::cout << "After swap (double): a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap (string): str1 = " << str1 << ", str2 = " << str2 << std::endl;
    swapAndSaveToFile(str1, str2, ".txt");
    std::cout << "After swap (string): str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}
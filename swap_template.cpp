#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名的辅助函数
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 模板函数：将两个变量的值交换后保存到随机命名的文件中
template<typename T>
void swapAndSaveToFile(T& a, T& b, const std::string& variableNameA = "a", const std::string& variableNameB = "b") {
    std::cout << "交换前: " << variableNameA << " = " << a << ", " << variableNameB << " = " << b << std::endl;
    
    // 执行交换
    swap(a, b);
    
    std::cout << "交换后: " << variableNameA << " = " << a << ", " << variableNameB << " = " << b << std::endl;
    
    // 生成随机文件名
    std::string fileName = generateRandomFileName(".txt");
    
    // 将结果写入文件
    std::ofstream file(fileName);
    if (file.is_open()) {
        file << "变量交换结果:\n";
        file << variableNameA << " = " << a << "\n";
        file << variableNameB << " = " << b << "\n";
        file.close();
        std::cout << "结果已保存到文件: " << fileName << std::endl;
    } else {
        std::cerr << "无法创建文件: " << fileName << std::endl;
    }
}

// 主函数 - 演示用法
int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "=== 整数交换测试 ===" << std::endl;
    swapAndSaveToFile(x, y, "x", "y");
    
    std::cout << std::endl;
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "=== 浮点数交换测试 ===" << std::endl;
    swapAndSaveToFile(a, b, "a", "b");
    
    std::cout << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "=== 字符串交换测试 ===" << std::endl;
    swapAndSaveToFile(str1, str2, "str1", "str2");
    
    return 0;
}
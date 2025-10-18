#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 通用模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 辅助函数：生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 15);
    
    std::stringstream ss;
    ss << "data_";
    for(int i = 0; i < 8; ++i) {
        ss << std::hex << dis(gen);
    }
    ss << extension;
    
    return ss.str();
}

// 模板函数：交换两个变量并将它们的值保存到随机命名的文件中
template<typename T>
void swapAndSave(T& a, T& b) {
    // 交换变量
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
        std::cerr << "Could not open file: " << filename << std::endl;
    }
}

int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    swapAndSave(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    std::cout << std::endl;
    
    // 测试浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    swapAndSave(a, b);
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    
    std::cout << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    swapAndSave(str1, str2);
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}
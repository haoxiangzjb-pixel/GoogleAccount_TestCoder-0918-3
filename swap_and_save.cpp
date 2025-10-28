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
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "random_file_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
bool saveToRandomFile(const T& a, const T& b, const std::string& prefix = "") {
    std::string filename = generateRandomFilename(".txt");
    
    // 如果提供了前缀，则在文件名中包含前缀
    if (!prefix.empty()) {
        std::random_device rd;
        std::mt19937 gen(rd());
        std::uniform_int_distribution<> dis(100000, 999999);
        std::ostringstream oss;
        oss << prefix << "_" << dis(gen) << ".txt";
        filename = oss.str();
    }
    
    std::ofstream file(filename);
    if (!file.is_open()) {
        std::cerr << "无法创建文件: " << filename << std::endl;
        return false;
    }
    
    file << "交换后的值:" << std::endl;
    file << "第一个变量: " << a << std::endl;
    file << "第二个变量: " << b << std::endl;
    
    file.close();
    std::cout << "数据已保存到文件: " << filename << std::endl;
    return true;
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "交换前 - x: " << x << ", y: " << y << std::endl;
    swapValues(x, y);
    std::cout << "交换后 - x: " << x << ", y: " << y << std::endl;
    
    // 将交换后的值保存到随机命名的文件
    saveToRandomFile(x, y, "swapped_integers");
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\n交换前 - a: " << a << ", b: " << b << std::endl;
    swapValues(a, b);
    std::cout << "交换后 - a: " << a << ", b: " << b << std::endl;
    
    // 将交换后的值保存到随机命名的文件
    saveToRandomFile(a, b, "swapped_doubles");
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\n交换前 - str1: " << str1 << ", str2: " << str2 << std::endl;
    swapValues(str1, str2);
    std::cout << "交换后 - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    // 将交换后的值保存到随机命名的文件
    saveToRandomFile(str1, str2, "swapped_strings");
    
    return 0;
}
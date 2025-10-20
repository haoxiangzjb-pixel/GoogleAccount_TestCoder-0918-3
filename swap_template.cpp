#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 9);

    std::stringstream ss;
    ss << "output_";
    
    // 生成10位随机数字作为文件名
    for(int i = 0; i < 10; ++i) {
        ss << dis(gen);
    }
    ss << extension;
    
    return ss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
std::string save_swap_result(T& a, T& b, const std::string& variable_name_a = "a", const std::string& variable_name_b = "b") {
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 将结果保存到文件
    std::ofstream file(filename);
    if(file.is_open()) {
        file << "Values after swap:\n";
        file << variable_name_a << " = " << a << "\n";
        file << variable_name_b << " = " << b << "\n";
        file.close();
        std::cout << "Results saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return "";
    }
    
    return filename;
}

// 示例使用
int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    std::string filename1 = save_swap_result(x, y, "x", "y");
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 测试浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    std::string filename2 = save_swap_result(a, b, "a", "b");
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 测试字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    std::string filename3 = save_swap_result(str1, str2, "str1", "str2");
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl << std::endl;
    
    return 0;
}
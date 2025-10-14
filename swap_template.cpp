#include <iostream>
#include <fstream>
#include <string>
#include <random>

// 模板函数，用于交换两个变量的值
template<typename T>
void mySwap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成一个随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    return "temp_swap_" + std::to_string(dis(gen)) + extension;
}

int main() {
    // 示例：交换两个整数
    int x = 10;
    int y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    mySwap(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;

    // 示例：交换两个字符串
    std::string str1 = "Hello";
    std::string str2 = "World";
    std::cout << "交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    mySwap(str1, str2);
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;

    // 将结果保存到一个随机命名的文件中
    std::string filename = generateRandomFileName(".cpp");
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "// C++ 代码：交换函数模板\n";
        file << "#include <iostream>\n";
        file << "template<typename T>\n";
        file << "void mySwap(T& a, T& b) {\n";
        file << "    T temp = a;\n";
        file << "    a = b;\n";
        file << "    b = temp;\n";
        file << "}\n\n";
        file << "int main() {\n";
        file << "    // 示例：交换两个整数\n";
        file << "    int x = " << x << ";\n";
        file << "    int y = " << y << ";\n";
        file << "    mySwap(x, y);\n";
        file << "    std::cout << \"交换后: x = \" << x << \", y = \" << y << std::endl;\n";
        file << "    return 0;\n";
        file << "}";
        file.close();
        std::cout << "代码已保存到文件: " << filename << std::endl;
    } else {
        std::cerr << "无法创建文件!" << std::endl;
    }

    return 0;
}

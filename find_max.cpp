#include <iostream>
#include <vector>
#include <algorithm>
#include <fstream>
#include <string>
#include <random>

int main() {
    // Пример массива
    std::vector<int> arr = {3, 7, 2, 9, 1};

    // Найти максимальное число
    int max_val = *std::max_element(arr.begin(), arr.end());

    // Сгенерировать случайное имя файла
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    std::string filename = "max_result_" + std::to_string(dis(gen)) + ".txt";

    // Сохранить результат в файл
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Максимальное число в массиве: " << max_val << std::endl;
        file.close();
        std::cout << "Результат сохранен в файл: " << filename << std::endl;
    } else {
        std::cerr << "Не удалось создать файл!" << std::endl;
        return 1;
    }

    return 0;
}
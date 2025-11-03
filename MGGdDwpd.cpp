#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

int main() {
    // Создаем массив с произвольными значениями
    std::vector<int> arr = {3, 7, 2, 9, 1, 5, 8, 6, 4};
    
    // Находим максимальный элемент
    int max_element = *std::max_element(arr.begin(), arr.end());
    
    std::cout << "Максимальное число в массиве: " << max_element << std::endl;
    
    // Также можем принимать пользовательский ввод
    std::cout << "Введите размер массива: ";
    int n;
    std::cin >> n;
    
    if (n > 0) {
        std::vector<int> user_arr(n);
        std::cout << "Введите " << n << " чисел: ";
        for (int i = 0; i < n; i++) {
            std::cin >> user_arr[i];
        }
        
        int user_max = *std::max_element(user_arr.begin(), user_arr.end());
        std::cout << "Максимальное число в вашем массиве: " << user_max << std::endl;
    }
    
    return 0;
}
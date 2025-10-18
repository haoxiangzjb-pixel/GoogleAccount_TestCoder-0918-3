# C++ 模板交换函数

这个项目实现了一个通用的C++模板函数，用于交换两个变量的值，并将交换后的结果保存到随机命名的文件中。

## 功能特点

1. **通用模板函数**：使用C++模板实现，可以处理任意数据类型（int, double, string等）
2. **变量交换**：实现了标准的变量交换算法
3. **随机文件名生成**：使用随机数生成器创建唯一的文件名
4. **文件保存**：将交换后的值保存到文件中
5. **扩展名支持**：支持自定义文件扩展名

## 文件说明

- `swap_and_save.cpp`：主要的C++源代码文件
- 随机生成的文件：如 `random_file_xxxxxx.txt` 或 `random_file_xxxxxx.data`

## 代码结构

```cpp
// 主要模板函数
template<typename T>
void swap(T& a, T& b);  // 交换两个变量

template<typename T>
void swapAndSaveToFile(T& a, T& b);  // 交换并保存到默认.txt文件

template<typename T>
void swapAndSaveToFile(T& a, T& b, const std::string& extension);  // 交换并保存到指定扩展名文件
```

## 编译和运行

```bash
g++ -o swap_and_save swap_and_save.cpp
./swap_and_save
```

程序会输出交换前后的值，并生成包含结果的随机命名文件。
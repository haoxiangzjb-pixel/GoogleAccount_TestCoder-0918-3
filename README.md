# 过滤偶数并保存到文件

这个JavaScript函数可以过滤数组中的偶数并将其保存到一个随机命名的文件中。

## 功能

- 过滤输入数组中的所有偶数
- 将偶数保存到JSON格式的随机命名文件中
- 支持指定输出目录

## 使用方法

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenFunction');

// 基本用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterEvenNumbersAndSave(numbers);
// 输出: 偶数已过滤并保存到文件: even_numbers_123456.json

// 指定输出目录
const filePath = filterEvenNumbersAndSave(numbers, './output');
```

## 函数参数

- `array`: 输入的数字数组
- `outputDir` (可选): 输出目录，默认为当前目录 ('./')

## 返回值

- 返回生成的文件路径字符串

## 示例

输入: `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]`
输出文件内容: `[2, 4, 6, 8, 10]`

## 文件格式

生成的文件是JSON格式，包含过滤后的偶数数组。
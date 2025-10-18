# 偶数过滤器

这个JavaScript模块提供了一个函数，用于过滤数组中的偶数并将其保存到随机命名的文件中。

## 功能

- 过滤数组中的偶数
- 将偶数保存到JSON格式的文件中
- 文件名是随机生成的，格式为 `even_numbers_[随机数字].json`
- 支持同步和异步两种操作方式

## 文件说明

- `filter_even_function.js`: 包含主要功能的模块文件
- `example_usage.js`: 使用示例
- `filter_even_numbers.js`: 原始实现（包含示例）

## 使用方法

### 引入模块

```javascript
const { filterEvenNumbersAndSave, filterEvenNumbersAndSaveSync } = require('./filter_even_function');
```

### 异步使用

```javascript
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const fileName = await filterEvenNumbersAndSave(numbers);
console.log(`文件已保存为: ${fileName}`);
```

### 同步使用

```javascript
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const fileName = filterEvenNumbersAndSaveSync(numbers);
console.log(`文件已保存为: ${fileName}`);
```

### 指定保存目录

```javascript
// 默认保存在当前目录
const fileName = filterEvenNumbersAndSaveSync(numbers, './');

// 也可以指定其他目录
const fileName = filterEvenNumbersAndSaveSync(numbers, '/path/to/directory');
```

## 函数说明

- `filterEvenNumbersAndSave(arr, directory)`: 异步函数，过滤偶数并保存到文件
  - `arr`: 输入的数字数组
  - `directory`: 保存文件的目录（可选，默认为当前目录）
  - 返回: Promise，解析为生成的文件名

- `filterEvenNumbersAndSaveSync(arr, directory)`: 同步函数，过滤偶数并保存到文件
  - `arr`: 输入的数字数组
  - `directory`: 保存文件的目录（可选，默认为当前目录）
  - 返回: 生成的文件名

## 示例

输入数组: `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]`
输出文件内容:
```json
[
  2,
  4,
  6,
  8,
  10
]
```

生成的文件名类似: `even_numbers_123456.json`
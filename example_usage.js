// 示例：如何使用过滤偶数的函数

// 引入函数
const { filterEvenNumbersAndSave, filterEvenNumbersAndSaveSync } = require('./filter_even_function');

// 示例1：使用异步函数
async function exampleAsync() {
  console.log('=== 异步函数示例 ===');
  const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
  try {
    const fileName = await filterEvenNumbersAndSave(numbers, './');
    console.log(`异步函数完成，文件已保存为: ${fileName}\n`);
  } catch (error) {
    console.error('异步函数出错:', error);
  }
}

// 示例2：使用同步函数
function exampleSync() {
  console.log('=== 同步函数示例 ===');
  const numbers = [11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 100, 101, 102];
  const fileName = filterEvenNumbersAndSaveSync(numbers, './');
  console.log(`同步函数完成，文件已保存为: ${fileName}\n`);
}

// 运行示例
exampleAsync();
exampleSync();

// 也可以直接调用函数而不使用示例包装
console.log('=== 直接调用示例 ===');
const directResult = filterEvenNumbersAndSaveSync([1, 3, 5, 7, 8, 10, 12, 15, 16, 20], './');
console.log(`直接调用完成，文件已保存为: ${directResult}`);
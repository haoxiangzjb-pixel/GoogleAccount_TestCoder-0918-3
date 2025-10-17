const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// 示例1: 使用默认输出目录
console.log('--- 示例 1: 使用默认输出目录 ---');
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const savedFile1 = filterEvenNumbersAndSave(numbers1);
console.log(`保存的文件: ${savedFile1}\n`);

// 示例2: 指定输出目录
console.log('--- 示例 2: 指定输出目录 ---');
const numbers2 = [11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22];
const savedFile2 = filterEvenNumbersAndSave(numbers2, './output');
console.log(`保存的文件: ${savedFile2}\n`);

// 示例3: 包含负数的数组
console.log('--- 示例 3: 包含负数的数组 ---');
const numbers3 = [-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5];
const savedFile3 = filterEvenNumbersAndSave(numbers3);
console.log(`保存的文件: ${savedFile3}\n`);

// 示例4: 空数组
console.log('--- 示例 4: 空数组 ---');
const numbers4 = [];
const savedFile4 = filterEvenNumbersAndSave(numbers4);
console.log(`保存的文件: ${savedFile4}\n`);

// 示例5: 只有奇数的数组
console.log('--- 示例 5: 只有奇数的数组 ---');
const numbers5 = [1, 3, 5, 7, 9];
const savedFile5 = filterEvenNumbersAndSave(numbers5);
console.log(`保存的文件: ${savedFile5}\n`);
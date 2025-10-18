const fs = require('fs');
const path = require('path');

/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} [directory='/workspace'] - 保存文件的目录，默认为当前工作目录
 * @returns {string} - 生成的文件名
 */
function filterEvenNumbersAndSave(arr, directory = '/workspace') {
  // 过滤偶数
  const evenNumbers = arr.filter(num => num % 2 === 0);
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = path.join(directory, randomFileName);
  
  // 将偶数数组转换为JSON字符串
  const dataToSave = JSON.stringify(evenNumbers, null, 2);
  
  // 写入文件
  fs.writeFileSync(filePath, dataToSave);
  
  console.log(`偶数已过滤并保存到文件: ${filePath}`);
  console.log(`原数组: [${arr.join(', ')}]`);
  console.log(`偶数数组: [${evenNumbers.join(', ')}]`);
  
  return randomFileName;
}

// 示例使用
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFileName = filterEvenNumbersAndSave(sampleArray);

module.exports = { filterEvenNumbersAndSave };
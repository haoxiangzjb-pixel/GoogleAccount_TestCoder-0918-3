// JavaScript函数，用于过滤数组中的偶数，并保存到随机命名的文件中

const fs = require('fs');
const path = require('path');

// 过滤偶数的函数
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// 生成随机文件名
function generateRandomFileName(extension = '.txt') {
    const randomString = Math.random().toString(36).substring(2, 10);
    return `filtered_data_${randomString}${extension}`;
}

// 将偶数数组保存到随机命名的文件中
function saveEvenNumbersToFile(arr, fileExtension = '.json') {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFileName = generateRandomFileName(fileExtension);
    const filePath = path.join(__dirname, randomFileName);
    
    // 将数组转换为JSON格式并保存到文件
    const dataToSave = JSON.stringify(evenNumbers, null, 2);
    
    fs.writeFileSync(filePath, dataToSave);
    
    console.log(`偶数已过滤并保存到文件: ${randomFileName}`);
    console.log(`过滤前数组: [${arr.join(', ')}]`);
    console.log(`过滤后偶数: [${evenNumbers.join(', ')}]`);
    
    return filePath;
}

// 示例使用
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFilePath = saveEvenNumbersToFile(sampleArray);

module.exports = {
    filterEvenNumbers,
    saveEvenNumbersToFile,
    generateRandomFileName
};
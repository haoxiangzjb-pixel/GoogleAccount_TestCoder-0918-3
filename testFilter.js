// Test script for the filterEvenNumbers function

const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

// Example array with mixed numbers
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];

console.log("Original array:", testArray);

// Call the function to filter even numbers and save to file
const savedFilePath = filterEvenNumbersAndSave(testArray);

console.log("File saved at:", savedFilePath);

// Test with another array
const anotherArray = [17, 22, 33, 44, 55, 66, 77, 88, 99, 100];
console.log("\nSecond test array:", anotherArray);
const secondSavedPath = filterEvenNumbersAndSave(anotherArray);
console.log("Second file saved at:", secondSavedPath);
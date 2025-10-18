// Test script for the filterEvenNumbers function

// Import the function from the other file
const fs = require('fs');
const path = require('path');

// Read and execute the filter function file
const filterFunctionCode = fs.readFileSync(path.join(__dirname, 'filterEvenNumbers.js'), 'utf8');
eval(filterFunctionCode);

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const fileName = filterEvenNumbersAndSave(numbers);

console.log(`Function completed. File created: ${fileName}`);
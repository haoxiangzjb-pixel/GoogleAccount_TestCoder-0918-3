const fs = require('fs');
const { filterEvenNumbers } = require('./filter_even.js');

// Function to save even numbers to a randomly named file
function saveEvenNumbersToFile(arr, prefix = 'even_numbers') {
  const evenNumbers = filterEvenNumbers(arr);
  const randomSuffix = Math.floor(Math.random() * 10000);
  const fileName = `${prefix}_${randomSuffix}.json`;
  fs.writeFileSync(fileName, JSON.stringify(evenNumbers, null, 2));
  console.log(`Filtered even numbers saved to: ${fileName}`);
  return fileName;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
saveEvenNumbersToFile(numbers);

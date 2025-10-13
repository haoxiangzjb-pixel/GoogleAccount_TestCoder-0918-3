const { filterEvenNumbers } = require('./filter_even');
const { v4: uuidv4 } = require('uuid');

// Function to save filtered even numbers to a file with a random name
function saveFilteredNumbersToFile(inputArray, prefix = 'output') {
  const evenNumbers = filterEvenNumbers(inputArray);
  const randomFileName = `${prefix}_${uuidv4()}.json`;
  const fs = require('fs');

  fs.writeFileSync(randomFileName, JSON.stringify(evenNumbers, null, 2));
  console.log(`Filtered even numbers saved to: ${randomFileName}`);
  return randomFileName;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
saveFilteredNumbersToFile(numbers, 'even_numbers');

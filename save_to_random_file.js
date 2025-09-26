const { v4: uuidv4 } = require('uuid');
const fs = require('fs');
const { filterEvenNumbers } = require('./filter_even');

// Function to save data to a file with a random name
function saveToRandomFile(data) {
  const randomFileName = `/workspace/random_output_${uuidv4()}.json`;
  const dataToWrite = JSON.stringify(data, null, 2);
  fs.writeFileSync(randomFileName, dataToWrite);
  console.log(`Data saved to ${randomFileName}`);
  return randomFileName;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const evenNumbers = filterEvenNumbers(numbers);
const fileName = saveToRandomFile(evenNumbers);
